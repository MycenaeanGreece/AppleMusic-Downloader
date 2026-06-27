import Foundation

public enum LogParser {
    public static func parse(_ line: String) -> ParsedLogLine {
        let lower = line.lowercased()
        let severity: LogSeverity
        if lower.contains("error") || lower.contains("fail") || lower.contains("exception") {
            severity = .error
        } else if lower.contains("warn") {
            severity = .warning
        } else {
            severity = .info
        }

        var detectedFilePath: String? = nil
        // Detect file paths in the log line (e.g., "Saved: /path/to/file.m4a")
        let filePattern = /(?:Saved|Downloaded|Output|Writing):\s*(.+\.(?:m4a|m4v|mp4|flac|alac|mp3|opus|ogg|wav))/
        if let match = try? filePattern.firstMatch(in: line) {
            detectedFilePath = String(match.1)
        }

        return ParsedLogLine(raw: line, severity: severity, detectedFilePath: detectedFilePath)
    }

    public static func parseProgress(_ line: String) -> DownloadProgress? {
        // Parse progress patterns like "(1/10)" or "Track 1 of 10"
        let progressPattern = /\((\d+)\s*\/\s*(\d+)\)/
        if let match = try? progressPattern.firstMatch(in: line),
           let completed = Int(match.1),
           let total = Int(match.2) {
            return DownloadProgress(completed: completed, total: total)
        }

        let trackPattern = /Track\s+(\d+)\s+of\s+(\d+)/
        if let match = try? trackPattern.firstMatch(in: line),
           let completed = Int(match.1),
           let total = Int(match.2) {
            return DownloadProgress(completed: completed, total: total)
        }

        return nil
    }
}
