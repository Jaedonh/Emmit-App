import Foundation
import SwiftUI

@MainActor
final class RotationTrackerViewModel: ObservableObject {
    @Published var profiles: [UserProfile] = []
    @Published var logs: [SiteLog] = []
    @Published var selectedProfileID: UUID?

    private let storage: Storage
    private let daySeconds: TimeInterval = 24 * 60 * 60

    init(storage: Storage = Storage()) {
        self.storage = storage
        hydrate()

        if selectedProfileID == nil {
            selectedProfileID = profiles.first?.id
        }
    }

    var selectedProfile: UserProfile? {
        profiles.first { $0.id == selectedProfileID }
    }

    func addProfile(name: String, role: ProfileRole, patientName: String?) {
        let profile = UserProfile(name: name, role: role, patientName: patientName)
        profiles.append(profile)
        if selectedProfileID == nil {
            selectedProfileID = profile.id
        }
        persist()
    }

    func logSite(deviceType: DeviceType, region: BodyRegion, note: String, issues: [SiteIssue]) {
        guard let profileID = selectedProfileID else { return }

        let entry = SiteLog(profileID: profileID, deviceType: deviceType, region: region, note: note, issues: issues)
        logs.insert(entry, at: 0)
        persist()
    }

    func history(for deviceType: DeviceType) -> [SiteLog] {
        guard let profileID = selectedProfileID else { return [] }
        return logs
            .filter { $0.profileID == profileID && $0.deviceType == deviceType }
            .sorted { $0.timestamp > $1.timestamp }
    }

    func daysSinceLastUse(deviceType: DeviceType, region: BodyRegion) -> Int? {
        guard let profileID = selectedProfileID,
              let last = logs.first(where: { $0.profileID == profileID && $0.deviceType == deviceType && $0.region == region })
        else { return nil }

        return Int(Date().timeIntervalSince(last.timestamp) / daySeconds)
    }

    func rotationRisk(deviceType: DeviceType, region: BodyRegion) -> RotationRisk {
        guard let days = daysSinceLastUse(deviceType: deviceType, region: region) else {
            return .safe
        }

        switch days {
        case 0...1: return .high
        case 2...3: return .medium
        default: return .safe
        }
    }

    private func hydrate() {
        let state = storage.loadState()
        profiles = state.profiles
        logs = state.logs.sorted { $0.timestamp > $1.timestamp }
    }

    private func persist() {
        let state = AppState(profiles: profiles, logs: logs)
        storage.saveState(state)
    }
}

enum RotationRisk {
    case safe
    case medium
    case high
}
