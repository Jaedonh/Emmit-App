import SwiftUI

struct HistoryView: View {
    @ObservedObject var viewModel: RotationTrackerViewModel
    let deviceType: DeviceType

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Recent \(deviceType.displayName) logs")
                .font(.headline)

            if viewModel.history(for: deviceType).isEmpty {
                Text("No logs yet for this device.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            } else {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 8) {
                        ForEach(viewModel.history(for: deviceType)) { entry in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(entry.region.label)
                                    .font(.subheadline)
                                    .fontWeight(.semibold)

                                Text(entry.timestamp, style: .date)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)

                                if !entry.note.isEmpty {
                                    Text(entry.note)
                                        .font(.caption)
                                }

                                if !entry.issues.isEmpty {
                                    Text(entry.issues.map(\.label).joined(separator: ", "))
                                        .font(.caption2)
                                        .foregroundStyle(.red)
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(10)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    }
                }
                .frame(maxHeight: 220)
            }
        }
    }
}
