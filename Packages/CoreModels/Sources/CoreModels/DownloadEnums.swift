import Foundation

public enum DownloadMode: String, CaseIterable, Sendable, Codable {
    case ytdlp = "ytdlp"
    case nm3u8dlre = "nm3u8dlre"
}

public enum RemuxMode: String, CaseIterable, Sendable, Codable {
    case ffmpeg = "ffmpeg"
    case mp4box = "mp4box"
}

public enum SongCodec: String, CaseIterable, Sendable, Codable {
    case aacLegacy = "aac-legacy"
    case aacHeLegacy = "aac-he-legacy"
    case aac = "aac"
    case alac = "alac"
    case atmos = "atmos"
    case ask = "ask"

    public var isLegacy: Bool {
        self == .aacLegacy || self == .aacHeLegacy
    }
}

public enum MusicVideoCodec: String, CaseIterable, Sendable, Codable {
    case h264 = "h264"
    case h265 = "h265"
    case ask = "ask"
}

public enum CoverFormat: String, CaseIterable, Sendable, Codable {
    case jpg = "jpg"
    case png = "png"
    case raw = "raw"
}

public enum PostQuality: String, CaseIterable, Sendable, Codable {
    case best = "best"
    case ask = "ask"
}

public enum SyncedLyricsFormat: String, CaseIterable, Sendable, Codable {
    case lrc = "lrc"
    case srt = "srt"
    case ttml = "ttml"
}

public enum AudioConvertFormat: String, CaseIterable, Sendable, Codable {
    case keep = "keep"
    case m4a = "m4a"
    case mp3 = "mp3"
    case flac = "flac"
    case wav = "wav"
    case ogg = "ogg"
    case opus = "opus"
}

public enum VideoConvertFormat: String, CaseIterable, Sendable, Codable {
    case keep = "keep"
    case mp4 = "mp4"
    case mkv = "mkv"
}
