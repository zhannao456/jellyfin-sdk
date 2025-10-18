//
// jellyfin-sdk-swift is subject to the terms of the Mozilla Public
// License, v2.0. If a copy of the MPL was not distributed with this
// file, you can obtain one at https://mozilla.org/MPL/2.0/.
//
// Copyright (c) 2025 Jellyfin & Jellyfin Contributors
//

import Foundation

/// Represents Plex media source information
public struct PlexMediaSourceInfo: Codable, Hashable {
    public var id: Int?
    public var duration: Int?
    public var bitrate: Int?
    public var width: Int?
    public var height: Int?
    public var aspectRatio: Double?
    public var videoCodec: String?
    public var videoResolution: String?
    public var container: String?
    public var videoFrameRate: String?
    public var optimizedForStreaming: Int?
    public var has64bitOffsets: Bool?
    public var videoProfile: String?
    public var parts: [PlexMediaPart]?

    public init(
        id: Int? = nil,
        duration: Int? = nil,
        bitrate: Int? = nil,
        width: Int? = nil,
        height: Int? = nil,
        aspectRatio: Double? = nil,
        videoCodec: String? = nil,
        videoResolution: String? = nil,
        container: String? = nil,
        videoFrameRate: String? = nil,
        optimizedForStreaming: Int? = nil,
        has64bitOffsets: Bool? = nil,
        videoProfile: String? = nil,
        parts: [PlexMediaPart]? = nil
    ) {
        self.id = id
        self.duration = duration
        self.bitrate = bitrate
        self.width = width
        self.height = height
        self.aspectRatio = aspectRatio
        self.videoCodec = videoCodec
        self.videoResolution = videoResolution
        self.container = container
        self.videoFrameRate = videoFrameRate
        self.optimizedForStreaming = optimizedForStreaming
        self.has64bitOffsets = has64bitOffsets
        self.videoProfile = videoProfile
        self.parts = parts
    }

    public init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: StringCodingKey.self)
        self.id = try values.decodeIfPresent(Int.self, forKey: "id")
        self.duration = try values.decodeIfPresent(Int.self, forKey: "duration")
        self.bitrate = try values.decodeIfPresent(Int.self, forKey: "bitrate")
        self.width = try values.decodeIfPresent(Int.self, forKey: "width")
        self.height = try values.decodeIfPresent(Int.self, forKey: "height")
        self.aspectRatio = try values.decodeIfPresent(Double.self, forKey: "aspectRatio")
        self.videoCodec = try values.decodeIfPresent(String.self, forKey: "videoCodec")
        self.videoResolution = try values.decodeIfPresent(String.self, forKey: "videoResolution")
        self.container = try values.decodeIfPresent(String.self, forKey: "container")
        self.videoFrameRate = try values.decodeIfPresent(String.self, forKey: "videoFrameRate")
        self.optimizedForStreaming = try values.decodeIfPresent(Int.self, forKey: "optimizedForStreaming")
        self.has64bitOffsets = try values.decodeIfPresent(Bool.self, forKey: "has64bitOffsets")
        self.videoProfile = try values.decodeIfPresent(String.self, forKey: "videoProfile")
        self.parts = try values.decodeIfPresent([PlexMediaPart].self, forKey: "Part")
    }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: StringCodingKey.self)
        try values.encodeIfPresent(id, forKey: "id")
        try values.encodeIfPresent(duration, forKey: "duration")
        try values.encodeIfPresent(bitrate, forKey: "bitrate")
        try values.encodeIfPresent(width, forKey: "width")
        try values.encodeIfPresent(height, forKey: "height")
        try values.encodeIfPresent(aspectRatio, forKey: "aspectRatio")
        try values.encodeIfPresent(videoCodec, forKey: "videoCodec")
        try values.encodeIfPresent(videoResolution, forKey: "videoResolution")
        try values.encodeIfPresent(container, forKey: "container")
        try values.encodeIfPresent(videoFrameRate, forKey: "videoFrameRate")
        try values.encodeIfPresent(optimizedForStreaming, forKey: "optimizedForStreaming")
        try values.encodeIfPresent(has64bitOffsets, forKey: "has64bitOffsets")
        try values.encodeIfPresent(videoProfile, forKey: "videoProfile")
        try values.encodeIfPresent(parts, forKey: "Part")
    }
}

/// Represents a Plex media stream
public struct PlexPartMediaStream: Codable, Hashable {
    public var id: Int?
    // 1 = video, 2 = audio, 3 = subtitle
    public var streamType: Int?
    public var selected: Bool?
    public var `default`: Bool?
    public var forced: Bool?
    public var original: Bool?
    public var codec: String?
    public var index: Int?
    public var bitrate: Int?
    public var language: String?
    public var languageTag: String?
    public var languageCode: String?
    public var bitDepth: Int?
    public var chromaLocation: String?
    public var chromaSubsampling: String?
    public var codedHeight: Int?
    public var codedWidth: Int?
    public var colorPrimaries: String?
    public var colorRange: String?
    public var colorSpace: String?
    public var colorTrc: String?
    public var frameRate: Float?
    public var hasScalingMatrix: Bool?
    public var height: Int?
    public var level: Double?
    public var profile: String?
    public var refFrames: Int?
    public var scanType: String?
    public var streamIdentifier: String?
    public var width: Int?
    public var displayTitle: String?
    public var extendedDisplayTitle: String?
    public var title: String?

    // Audio specific fields
    public var channels: Int?
    public var samplingRate: Int?
    public var audioChannelLayout: String?

    // New fields
    public var headerCompression: Bool?
    public var DOVIBLCompatID: Int?
    public var DOVIBLPresent: Bool?
    public var DOVIELPresent: Bool?
    public var DOVILevel: Int?
    public var DOVIPresent: Bool?
    public var DOVIProfile: Int?
    public var DOVIRPUPresent: Bool?
    public var DOVIVersion: String?
    public var canAutoSync: Bool?
    public var hearingImpaired: Bool?
    public var dub: Bool?

    public init(
        id: Int? = nil,
        streamType: Int? = nil,
        selected: Bool? = nil,
        default: Bool? = nil,
        forced: Bool? = nil,
        original: Bool? = nil,
        codec: String? = nil,
        index: Int? = nil,
        bitrate: Int? = nil,
        language: String? = nil,
        languageTag: String? = nil,
        languageCode: String? = nil,
        bitDepth: Int? = nil,
        chromaLocation: String? = nil,
        chromaSubsampling: String? = nil,
        codedHeight: Int? = nil,
        codedWidth: Int? = nil,
        colorPrimaries: String? = nil,
        colorRange: String? = nil,
        colorSpace: String? = nil,
        colorTrc: String? = nil,
        frameRate: Float? = nil,
        hasScalingMatrix: Bool? = nil,
        height: Int? = nil,
        level: Double? = nil,
        profile: String? = nil,
        refFrames: Int? = nil,
        scanType: String? = nil,
        streamIdentifier: String? = nil,
        width: Int? = nil,
        displayTitle: String? = nil,
        extendedDisplayTitle: String? = nil,
        title: String? = nil,
        channels: Int? = nil,
        samplingRate: Int? = nil,
        audioChannelLayout: String? = nil,
        headerCompression: Bool? = nil,
        DOVIBLCompatID: Int? = nil,
        DOVIBLPresent: Bool? = nil,
        DOVIELPresent: Bool? = nil,
        DOVILevel: Int? = nil,
        DOVIPresent: Bool? = nil,
        DOVIProfile: Int? = nil,
        DOVIRPUPresent: Bool? = nil,
        DOVIVersion: String? = nil,
        canAutoSync: Bool? = nil,
        hearingImpaired: Bool? = nil,
        dub: Bool? = nil
    ) {
        self.id = id
        self.streamType = streamType
        self.selected = selected
        self.default = `default`
        self.forced = forced
        self.original = original
        self.codec = codec
        self.index = index
        self.bitrate = bitrate
        self.language = language
        self.languageTag = languageTag
        self.languageCode = languageCode
        self.bitDepth = bitDepth
        self.chromaLocation = chromaLocation
        self.chromaSubsampling = chromaSubsampling
        self.codedHeight = codedHeight
        self.codedWidth = codedWidth
        self.colorPrimaries = colorPrimaries
        self.colorRange = colorRange
        self.colorSpace = colorSpace
        self.colorTrc = colorTrc
        self.frameRate = frameRate
        self.hasScalingMatrix = hasScalingMatrix
        self.height = height
        self.level = level
        self.profile = profile
        self.refFrames = refFrames
        self.scanType = scanType
        self.streamIdentifier = streamIdentifier
        self.width = width
        self.displayTitle = displayTitle
        self.extendedDisplayTitle = extendedDisplayTitle
        self.title = title
        self.channels = channels
        self.samplingRate = samplingRate
        self.audioChannelLayout = audioChannelLayout
        self.headerCompression = headerCompression
        self.DOVIBLCompatID = DOVIBLCompatID
        self.DOVIBLPresent = DOVIBLPresent
        self.DOVIELPresent = DOVIELPresent
        self.DOVILevel = DOVILevel
        self.DOVIPresent = DOVIPresent
        self.DOVIProfile = DOVIProfile
        self.DOVIRPUPresent = DOVIRPUPresent
        self.DOVIVersion = DOVIVersion
        self.canAutoSync = canAutoSync
        self.hearingImpaired = hearingImpaired
        self.dub = dub
    }

    public var streamTypeString: MediaStreamType {
        if let streamType {
            switch streamType {
            case 1:
                return .video
            case 2:
                return .audio
            case 3:
                return .subtitle
            default:
                return .data
            }
        }
        return .data
    }
}

/// Represents a Plex media part
public struct PlexMediaPart: Codable, Hashable {
    public var id: Int?
    public var key: String?
    public var duration: Int?
    public var file: String?
    public var size: Int?
    public var container: String?
    public var has64bitOffsets: Bool?
    public var optimizedForStreaming: Bool?
    public var videoProfile: String?
    public var streams: [PlexPartMediaStream]?

    public init(
        id: Int? = nil,
        key: String? = nil,
        duration: Int? = nil,
        file: String? = nil,
        size: Int? = nil,
        container: String? = nil,
        has64bitOffsets: Bool? = nil,
        optimizedForStreaming: Bool? = nil,
        videoProfile: String? = nil,
        streams: [PlexPartMediaStream]? = nil
    ) {
        self.id = id
        self.key = key
        self.duration = duration
        self.file = file
        self.size = size
        self.container = container
        self.has64bitOffsets = has64bitOffsets
        self.optimizedForStreaming = optimizedForStreaming
        self.videoProfile = videoProfile
        self.streams = streams
    }

    public init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: StringCodingKey.self)
        self.id = try values.decodeIfPresent(Int.self, forKey: "id")
        self.key = try values.decodeIfPresent(String.self, forKey: "key")
        self.duration = try values.decodeIfPresent(Int.self, forKey: "duration")
        self.file = try values.decodeIfPresent(String.self, forKey: "file")
        self.size = try values.decodeIfPresent(Int.self, forKey: "size")
        self.container = try values.decodeIfPresent(String.self, forKey: "container")
        self.has64bitOffsets = try values.decodeIfPresent(Bool.self, forKey: "has64bitOffsets")
        self.optimizedForStreaming = try values.decodeIfPresent(Bool.self, forKey: "optimizedForStreaming")
        self.videoProfile = try values.decodeIfPresent(String.self, forKey: "videoProfile")
        self.streams = try values.decodeIfPresent([PlexPartMediaStream].self, forKey: "Stream")
    }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: StringCodingKey.self)
        try values.encodeIfPresent(id, forKey: "id")
        try values.encodeIfPresent(key, forKey: "key")
        try values.encodeIfPresent(duration, forKey: "duration")
        try values.encodeIfPresent(file, forKey: "file")
        try values.encodeIfPresent(size, forKey: "size")
        try values.encodeIfPresent(container, forKey: "container")
        try values.encodeIfPresent(has64bitOffsets, forKey: "has64bitOffsets")
        try values.encodeIfPresent(optimizedForStreaming, forKey: "optimizedForStreaming")
        try values.encodeIfPresent(videoProfile, forKey: "videoProfile")
        try values.encodeIfPresent(streams, forKey: "Stream")
    }
}
