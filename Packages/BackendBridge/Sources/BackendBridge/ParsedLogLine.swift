import Foundation

public enum LogSeverity: String, Sendable, CaseIterable {
    case info
    case warning
    case error
}

public struct ParsedLogLine: Identifiable, Sendable {
    public let id: String
    public let raw: String
    public let severity: LogSeverity
    public let detectedFilePath: String?

    public init(raw: String, severity: LogSeverity = .info, detectedFilePath: String? = nil) {
        self.id = UUID().uuidString
        self.raw = raw
        self.severity = severity
        self.detectedFilePath = detectedFilePath
    }
}

public struct DownloadProgress: Sendable {
    public let completed: Int
    public let total: Int

    public init(completed: Int, total: Int) {
        self.completed = completed
        self.total = total
    }
}
