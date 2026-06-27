import Foundation

public enum CLIArgumentBuilder {
    public static func build(
        urls: [String],
        cookiesPath: String,
        outputPath: String,
        config: DownloadConfig
    ) -> [String] {
        var args: [String] = []

        args.append(contentsOf: urls)

        args.append(contentsOf: ["--cookies-path", cookiesPath])
        args.append(contentsOf: ["--output-path", outputPath])

        if !config.tempPath.isEmpty {
            args.append(contentsOf: ["--temp-path", config.tempPath])
        }
        if !config.wvdPath.isEmpty {
            args.append(contentsOf: ["--wvd-path", config.wvdPath])
        }
        if !config.toolPaths.ffmpeg.isEmpty {
            args.append(contentsOf: ["--ffmpeg-path", config.toolPaths.ffmpeg])
        }
        if !config.toolPaths.mp4decrypt.isEmpty {
            args.append(contentsOf: ["--mp4decrypt-path", config.toolPaths.mp4decrypt])
        }
        if !config.toolPaths.mp4box.isEmpty {
            args.append(contentsOf: ["--mp4box-path", config.toolPaths.mp4box])
        }
        if !config.toolPaths.nm3u8dlre.isEmpty {
            args.append(contentsOf: ["--nm3u8dlre-path", config.toolPaths.nm3u8dlre])
        }

        args.append(contentsOf: ["--download-mode", config.downloadMode.rawValue])
        args.append(contentsOf: ["--remux-mode", config.remuxMode.rawValue])

        if config.codecSong != .aac {
            args.append(contentsOf: ["--codec-song", config.codecSong.rawValue])
        }
        if config.codecMusicVideo != .h264 {
            args.append(contentsOf: ["--codec-music-video", config.codecMusicVideo.rawValue])
        }

        args.append(contentsOf: ["--cover-format", config.coverFormat.rawValue])
        args.append(contentsOf: ["--cover-size", String(config.coverSize)])

        if let truncate = config.truncate {
            args.append(contentsOf: ["--truncate", String(truncate)])
        }

        args.append(contentsOf: ["--synced-lyrics-format", config.syncedLyricsFormat.rawValue])

        if config.overwrite { args.append("--overwrite") }
        if config.disableMusicVideoSkip { args.append("--disable-music-video-skip") }
        if config.savePlaylist { args.append("--save-playlist") }
        if config.syncedLyricsOnly { args.append("--synced-lyrics-only") }
        if config.noSyncedLyrics { args.append("--no-synced-lyrics") }
        if config.readUrlsAsTxt { args.append("--read-urls-as-txt") }
        if config.noExceptions { args.append("--no-exceptions") }

        return args
    }
}
