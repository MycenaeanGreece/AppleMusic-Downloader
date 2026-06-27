import Foundation

public struct ToolPaths: Sendable, Codable {
    public var ffmpeg: String = ""
    public var mp4decrypt: String = ""
    public var mp4box: String = ""
    public var nm3u8dlre: String = ""
}

public struct DownloadConfig: Sendable, Codable {
    public var downloadMode: DownloadMode = .ytdlp
    public var remuxMode: RemuxMode = .ffmpeg
    public var codecSong: SongCodec = .aac
    public var codecMusicVideo: MusicVideoCodec = .h264
    public var coverFormat: CoverFormat = .jpg
    public var coverSize: Int = 1200
    public var truncate: Int? = nil
    public var syncedLyricsFormat: SyncedLyricsFormat = .lrc
    public var toolPaths: ToolPaths = .init()
    public var tempPath: String = "./temp"
    public var wvdPath: String = ""
    public var templateFolderAlbum: String = "{album_artist}/{album}"
    public var templateFolderCompilation: String = "Compilations/{album}"
    public var templateFileSingleDisc: String = "{track:02d} {title}"
    public var templateFileMultiDisc: String = "{disc}-{track:02d} {title}"
    public var qualityPost: PostQuality = .best
    public var overwrite: Bool = false
    public var disableMusicVideoSkip: Bool = false
    public var savePlaylist: Bool = false
    public var syncedLyricsOnly: Bool = false
    public var noSyncedLyrics: Bool = false
    public var readUrlsAsTxt: Bool = false
    public var noExceptions: Bool = false
    public var audioFormat: AudioConvertFormat = .keep
    public var videoFormat: VideoConvertFormat = .keep
}
