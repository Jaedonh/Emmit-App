import SwiftUI

struct BodyChartView: View {
    @ObservedObject var viewModel: RotationTrackerViewModel
    let deviceType: DeviceType

    @State private var selectedRegion: BodyRegion?
    @State private var noteText = ""
    @State private var selectedIssues: Set<SiteIssue> = []

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Tap a region to log a new \(deviceType.displayName) site")
                .font(.headline)

            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(BodyRegion.allCases) { region in
                    RegionCell(
                        region: region,
                        risk: viewModel.rotationRisk(deviceType: deviceType, region: region),
                        daysSinceLast: viewModel.daysSinceLastUse(deviceType: deviceType, region: region)
                    ) {
                        selectedRegion = region
                    }
                }
            }
        }
        .sheet(item: $selectedRegion) { region in
            SiteLogEntrySheet(
                region: region,
                noteText: $noteText,
                selectedIssues: $selectedIssues,
                onSave: {
                    viewModel.logSite(
                        deviceType: deviceType,
                        region: region,
                        note: noteText,
                        issues: Array(selectedIssues)
                    )
                    noteText = ""
                    selectedIssues.removeAll()
                    selectedRegion = nil
                }
            )
            .presentationDetents([.medium, .large])
        }
    }
}

private struct RegionCell: View {
    let region: BodyRegion
    let risk: RotationRisk
    let daysSinceLast: Int?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 6) {
                Text(region.label)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)

                Text(daysText)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }

    private var backgroundColor: Color {
        switch risk {
        case .safe: return .green.opacity(0.2)
        case .medium: return .yellow.opacity(0.3)
        case .high: return .red.opacity(0.25)
        }
    }

    private var daysText: String {
        if let daysSinceLast {
            return "Last used \(daysSinceLast)d ago"
        }
        return "No record yet"
    }
}

private struct SiteLogEntrySheet: View {
    let region: BodyRegion
    @Binding var noteText: String
    @Binding var selectedIssues: Set<SiteIssue>
    let onSave: () -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section("Region") {
                    Text(region.label)
                }

                Section("Notes") {
                    TextField("Optional note", text: $noteText, axis: .vertical)
                        .lineLimit(3...8)
                }

                Section("Flags") {
                    ForEach(SiteIssue.allCases) { issue in
                        Toggle(
                            issue.label,
                            isOn: Binding(
                                get: { selectedIssues.contains(issue) },
                                set: { isEnabled in
                                    if isEnabled {
                                        selectedIssues.insert(issue)
                                    } else {
                                        selectedIssues.remove(issue)
                                    }
                                }
                            )
                        )
                    }
                }
            }
            .navigationTitle("Log Site")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save", action: onSave)
                }
            }
        }
    }
}
