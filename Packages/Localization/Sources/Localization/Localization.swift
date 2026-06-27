import Foundation

public enum L10n {
    public static func tr(_ key: String, locale: AppLanguage) -> String {
        let bundle = resolveBundle(locale: locale)
        return bundle?.localizedString(forKey: key, value: key, table: nil) ?? key
    }

    private static func resolveBundle(locale: AppLanguage) -> Bundle? {
        let lproj = locale == .chinese ? "zh-Hans" : "en"

        if let bundled = Bundle.main.resourceURL?
            .appendingPathComponent("Localization_Resources.bundle")
            .appendingPathComponent("\(lproj).lproj"),
           let bundle = Bundle(path: bundled.path) {
            return bundle
        }

        if let path = Bundle.main.path(forResource: lproj, ofType: "lproj") {
            return Bundle(path: path)
        }

        return Bundle.main
    }
}
