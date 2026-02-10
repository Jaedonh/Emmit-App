import SwiftUI

struct ProfilePickerView: View {
    @ObservedObject var viewModel: RotationTrackerViewModel

    var body: some View {
        Picker("Profile", selection: Binding(
            get: { viewModel.selectedProfileID },
            set: { viewModel.selectedProfileID = $0 }
        )) {
            ForEach(viewModel.profiles) { profile in
                Text(profileLabel(profile)).tag(Optional(profile.id))
            }
        }
        .pickerStyle(.menu)
    }

    private func profileLabel(_ profile: UserProfile) -> String {
        switch profile.role {
        case .selfManaged:
            return profile.name
        case .caregiver:
            let patient = profile.patientName ?? "Patient"
            return "\(profile.name) → \(patient)"
        }
    }
}
