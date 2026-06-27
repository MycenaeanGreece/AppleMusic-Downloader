import Foundation

public enum AppLanguage: String, CaseIterable, Sendable, Codable {
    case english = "en"
    case chinese = "zh-Hans"

    public var localeIdentifier: String {
        switch self {
        case .english: return "en"
        case .chinese: return "zh-Hans"
        }
    }
}
