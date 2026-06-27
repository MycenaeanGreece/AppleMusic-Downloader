import Foundation

@MainActor
public final class AppSettingsStore: ObservableObject {
    @Published public var language: AppLanguage = .chinese
    @Published public var cookiePath: String = ""
    @Published public var outputPath: String = ""
    @Published public var config: DownloadConfig = .init()

    public init() {}

    public func resetToDefaults() {
        language = .chinese
        cookiePath = ""
        outputPath = ""
        config = .init()
    }
}
