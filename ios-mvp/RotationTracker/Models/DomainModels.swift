import Foundation

enum ProfileRole: String, Codable, CaseIterable, Identifiable {
    case selfManaged = "self"
    case caregiver

    var id: String { rawValue }
}

enum DeviceType: String, Codable, CaseIterable, Identifiable {
    case injection
    case cgm
    case port
    case pump

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .injection: return "Injection"
        case .cgm: return "CGM"
        case .port: return "Port"
        case .pump: return "Pump"
        }
    }
}

enum BodyRegion: String, Codable, CaseIterable, Identifiable {
    case leftUpperArmFront
    case rightUpperArmFront
    case leftUpperArmBack
    case rightUpperArmBack
    case abdomenUpperLeft
    case abdomenUpperRight
    case abdomenLowerLeft
    case abdomenLowerRight
    case leftThighFront
    case rightThighFront
    case leftThighOuter
    case rightThighOuter
    case leftUpperButtock
    case rightUpperButtock

    var id: String { rawValue }

    var label: String {
        switch self {
        case .leftUpperArmFront: return "L Arm (Front)"
        case .rightUpperArmFront: return "R Arm (Front)"
        case .leftUpperArmBack: return "L Arm (Back)"
        case .rightUpperArmBack: return "R Arm (Back)"
        case .abdomenUpperLeft: return "Abdomen UL"
        case .abdomenUpperRight: return "Abdomen UR"
        case .abdomenLowerLeft: return "Abdomen LL"
        case .abdomenLowerRight: return "Abdomen LR"
        case .leftThighFront: return "L Thigh (Front)"
        case .rightThighFront: return "R Thigh (Front)"
        case .leftThighOuter: return "L Thigh (Outer)"
        case .rightThighOuter: return "R Thigh (Outer)"
        case .leftUpperButtock: return "L Upper Buttock"
        case .rightUpperButtock: return "R Upper Buttock"
        }
    }
}

enum SiteIssue: String, Codable, CaseIterable, Identifiable {
    case pain
    case inaccurateReading
    case movementIrritation
    case adhesionFailure
    case bruising

    var id: String { rawValue }

    var label: String {
        switch self {
        case .pain: return "Pain"
        case .inaccurateReading: return "Inaccurate Reading"
        case .movementIrritation: return "Movement Irritation"
        case .adhesionFailure: return "Adhesion Failure"
        case .bruising: return "Bruising"
        }
    }
}

struct UserProfile: Codable, Identifiable, Hashable {
    let id: UUID
    var name: String
    var role: ProfileRole
    var patientName: String?

    init(id: UUID = UUID(), name: String, role: ProfileRole, patientName: String? = nil) {
        self.id = id
        self.name = name
        self.role = role
        self.patientName = patientName
    }
}

struct SiteLog: Codable, Identifiable, Hashable {
    let id: UUID
    let profileID: UUID
    let deviceType: DeviceType
    let region: BodyRegion
    let timestamp: Date
    let note: String
    let issues: [SiteIssue]

    init(
        id: UUID = UUID(),
        profileID: UUID,
        deviceType: DeviceType,
        region: BodyRegion,
        timestamp: Date = .now,
        note: String,
        issues: [SiteIssue]
    ) {
        self.id = id
        self.profileID = profileID
        self.deviceType = deviceType
        self.region = region
        self.timestamp = timestamp
        self.note = note
        self.issues = issues
    }
}

struct AppState: Codable {
    var profiles: [UserProfile]
    var logs: [SiteLog]

    static let empty = AppState(profiles: [], logs: [])
}
