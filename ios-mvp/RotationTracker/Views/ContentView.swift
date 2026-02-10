import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = RotationTrackerViewModel()
    @State private var selectedDevice: DeviceType = .injection

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.profiles.isEmpty {
                    ProfileSetupView(viewModel: viewModel)
                } else {
                    VStack(spacing: 16) {
                        ProfilePickerView(viewModel: viewModel)

                        Picker("Device", selection: $selectedDevice) {
                            ForEach(DeviceType.allCases) { device in
                                Text(device.displayName).tag(device)
                            }
                        }
                        .pickerStyle(.segmented)

                        BodyChartView(viewModel: viewModel, deviceType: selectedDevice)

                        HistoryView(viewModel: viewModel, deviceType: selectedDevice)
                    }
                    .padding()
                }
            }
            .navigationTitle("Rotation Tracker")
        }
    }
}

#Preview {
    ContentView()
}
