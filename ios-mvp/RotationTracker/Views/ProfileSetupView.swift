import SwiftUI

struct ProfileSetupView: View {
    @ObservedObject var viewModel: RotationTrackerViewModel
    @State private var name = ""
    @State private var role: ProfileRole = .selfManaged
    @State private var patientName = ""

    var body: some View {
        Form {
            Section("Create profile") {
                TextField("Your name", text: $name)

                Picker("Role", selection: $role) {
                    Text("I manage myself").tag(ProfileRole.selfManaged)
                    Text("I manage for someone else").tag(ProfileRole.caregiver)
                }

                if role == .caregiver {
                    TextField("Child/Patient name", text: $patientName)
                }

                Button("Save Profile") {
                    viewModel.addProfile(
                        name: name.trimmingCharacters(in: .whitespacesAndNewlines),
                        role: role,
                        patientName: patientName.trimmingCharacters(in: .whitespacesAndNewlines).nilIfEmpty
                    )
                }
                .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
    }
}

private extension String {
    var nilIfEmpty: String? {
        isEmpty ? nil : self
    }
}
