import Foundation

public struct DownloadJob: Sendable, Identifiable {
    public let id: String
    public let url: String
    public let status: DownloadJobStatus

    public init(id: String = UUID().uuidString, url: String, status: DownloadJobStatus = .pending) {
        self.id = id
        self.url = url
        self.status = status
    }
}

public enum DownloadJobStatus: String, Sendable {
    case pending
    case running
    case completed
    case failed
}
