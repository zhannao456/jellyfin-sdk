//
// jellyfin-sdk-swift is subject to the terms of the Mozilla Public
// License, v2.0. If a copy of the MPL was not distributed with this
// file, you can obtain one at https://mozilla.org/MPL/2.0/.
//
// Copyright (c) 2026 Jellyfin & Jellyfin Contributors
//

import Foundation

public struct PlexMediaContainer: Codable, Hashable {
    // MediaContainer level properties
    public var size: Int?
    public var totalSize: Int?
    public var offset: Int?
    public var allowSync: Bool?
    public var art: String?
    public var content: String?
    public var identifier: String?
    public var librarySectionID: Int?
    public var librarySectionTitle: String?
    public var librarySectionUUID: String?
    public var mediaTagPrefix: String?
    public var mediaTagVersion: Int?
    public var thumb: String?
    public var title1: String?
    public var title2: String?
    public var viewGroup: String?
    public var metadata: [BaseItemDto]?
    public var directory: [PlexDirectory]?
    public var hub: [PlexHub]?

    public init(
        size: Int? = nil,
        totalSize: Int? = nil,
        offset: Int? = nil,
        allowSync: Bool? = nil,
        art: String? = nil,
        content: String? = nil,
        identifier: String? = nil,
        librarySectionID: Int? = nil,
        librarySectionTitle: String? = nil,
        librarySectionUUID: String? = nil,
        mediaTagPrefix: String? = nil,
        mediaTagVersion: Int? = nil,
        thumb: String? = nil,
        title1: String? = nil,
        title2: String? = nil,
        viewGroup: String? = nil,
        metadata: [BaseItemDto]? = nil,
        directory: [PlexDirectory]? = nil,
        hub: [PlexHub]? = nil
    ) {
        self.size = size
        self.totalSize = totalSize
        self.offset = offset
        self.allowSync = allowSync
        self.art = art
        self.content = content
        self.identifier = identifier
        self.librarySectionID = librarySectionID
        self.librarySectionTitle = librarySectionTitle
        self.librarySectionUUID = librarySectionUUID
        self.mediaTagPrefix = mediaTagPrefix
        self.mediaTagVersion = mediaTagVersion
        self.thumb = thumb
        self.title1 = title1
        self.title2 = title2
        self.viewGroup = viewGroup
        self.metadata = metadata
        self.directory = directory
        self.hub = hub
    }

    public init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: StringCodingKey.self)
        self.size = try values.decodeIfPresent(Int.self, forKey: "size")
        self.totalSize = try values.decodeIfPresent(Int.self, forKey: "totalSize")
        self.offset = try values.decodeIfPresent(Int.self, forKey: "offset")
        self.allowSync = try values.decodeIfPresent(Bool.self, forKey: "allowSync")
        self.art = try values.decodeIfPresent(String.self, forKey: "art")
        self.content = try values.decodeIfPresent(String.self, forKey: "content")
        self.identifier = try values.decodeIfPresent(String.self, forKey: "identifier")
        self.librarySectionID = try values.decodeIfPresent(Int.self, forKey: "librarySectionID")
        self.librarySectionTitle = try values.decodeIfPresent(String.self, forKey: "librarySectionTitle")
        self.librarySectionUUID = try values.decodeIfPresent(String.self, forKey: "librarySectionUUID")
        self.mediaTagPrefix = try values.decodeIfPresent(String.self, forKey: "mediaTagPrefix")
        self.mediaTagVersion = try values.decodeIfPresent(Int.self, forKey: "mediaTagVersion")
        self.thumb = try values.decodeIfPresent(String.self, forKey: "thumb")
        self.title1 = try values.decodeIfPresent(String.self, forKey: "title1")
        self.title2 = try values.decodeIfPresent(String.self, forKey: "title2")
        self.viewGroup = try values.decodeIfPresent(String.self, forKey: "viewGroup")
        self.metadata = try values.decodeIfPresent([BaseItemDto].self, forKey: "Metadata")
        self.directory = try values.decodeIfPresent([PlexDirectory].self, forKey: "Directory")
        self.hub = try values.decodeIfPresent([PlexHub].self, forKey: "Hub")
    }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: StringCodingKey.self)
        try values.encodeIfPresent(size, forKey: "size")
        try values.encodeIfPresent(totalSize, forKey: "totalSize")
        try values.encodeIfPresent(offset, forKey: "offset")
        try values.encodeIfPresent(allowSync, forKey: "allowSync")
        try values.encodeIfPresent(art, forKey: "art")
        try values.encodeIfPresent(content, forKey: "content")
        try values.encodeIfPresent(identifier, forKey: "identifier")
        try values.encodeIfPresent(librarySectionID, forKey: "librarySectionID")
        try values.encodeIfPresent(librarySectionTitle, forKey: "librarySectionTitle")
        try values.encodeIfPresent(librarySectionUUID, forKey: "librarySectionUUID")
        try values.encodeIfPresent(mediaTagPrefix, forKey: "mediaTagPrefix")
        try values.encodeIfPresent(mediaTagVersion, forKey: "mediaTagVersion")
        try values.encodeIfPresent(thumb, forKey: "thumb")
        try values.encodeIfPresent(title1, forKey: "title1")
        try values.encodeIfPresent(title2, forKey: "title2")
        try values.encodeIfPresent(viewGroup, forKey: "viewGroup")
        try values.encodeIfPresent(metadata, forKey: "Metadata")
        try values.encodeIfPresent(directory, forKey: "Directory")
        try values.encodeIfPresent(hub, forKey: "Hub")
    }
}

/// Represents Plex directory
public struct PlexDirectory: Codable, Hashable {
    public var allowSync: Bool?
    public var art: String?
    public var composite: String?
    public var filters: Bool?
    public var refreshing: Bool?
    public var thumb: String?
    public var key: String?
    public var type: String?
    public var title: String?
    public var agent: String?
    public var scanner: String?
    public var language: String?
    public var uuid: String?
    public var updatedAt: Int?
    public var createdAt: Int?
    public var scannedAt: Int?
    public var content: Bool?
    public var directory: Bool?
    public var contentChangedAt: Int?
    public var hidden: Int?
    public var location: [PlexLocation]?
    /// plex filter
    public var fastKey: String?

    public init(
        allowSync: Bool? = nil,
        art: String? = nil,
        composite: String? = nil,
        filters: Bool? = nil,
        refreshing: Bool? = nil,
        thumb: String? = nil,
        key: String? = nil,
        type: String? = nil,
        title: String? = nil,
        agent: String? = nil,
        scanner: String? = nil,
        language: String? = nil,
        uuid: String? = nil,
        updatedAt: Int? = nil,
        createdAt: Int? = nil,
        scannedAt: Int? = nil,
        content: Bool? = nil,
        directory: Bool? = nil,
        contentChangedAt: Int? = nil,
        hidden: Int? = nil,
        location: [PlexLocation]? = nil,
        fastKey: String? = nil
    ) {
        self.allowSync = allowSync
        self.art = art
        self.composite = composite
        self.filters = filters
        self.refreshing = refreshing
        self.thumb = thumb
        self.key = key
        self.type = type
        self.title = title
        self.agent = agent
        self.scanner = scanner
        self.language = language
        self.uuid = uuid
        self.updatedAt = updatedAt
        self.createdAt = createdAt
        self.scannedAt = scannedAt
        self.content = content
        self.directory = directory
        self.contentChangedAt = contentChangedAt
        self.hidden = hidden
        self.location = location
        self.fastKey = fastKey
    }

    public init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: StringCodingKey.self)
        self.allowSync = try values.decodeIfPresent(Bool.self, forKey: "allowSync")
        self.art = try values.decodeIfPresent(String.self, forKey: "art")
        self.composite = try values.decodeIfPresent(String.self, forKey: "composite")
        self.filters = try values.decodeIfPresent(Bool.self, forKey: "filters")
        self.refreshing = try values.decodeIfPresent(Bool.self, forKey: "refreshing")
        self.thumb = try values.decodeIfPresent(String.self, forKey: "thumb")
        self.key = try values.decodeIfPresent(String.self, forKey: "key")
        self.type = try values.decodeIfPresent(String.self, forKey: "type")
        self.title = try values.decodeIfPresent(String.self, forKey: "title")
        self.agent = try values.decodeIfPresent(String.self, forKey: "agent")
        self.scanner = try values.decodeIfPresent(String.self, forKey: "scanner")
        self.language = try values.decodeIfPresent(String.self, forKey: "language")
        self.uuid = try values.decodeIfPresent(String.self, forKey: "uuid")
        self.updatedAt = try values.decodeIfPresent(Int.self, forKey: "updatedAt")
        self.createdAt = try values.decodeIfPresent(Int.self, forKey: "createdAt")
        self.scannedAt = try values.decodeIfPresent(Int.self, forKey: "scannedAt")
        self.content = try values.decodeIfPresent(Bool.self, forKey: "content")
        self.directory = try values.decodeIfPresent(Bool.self, forKey: "directory")
        self.contentChangedAt = try values.decodeIfPresent(Int.self, forKey: "contentChangedAt")
        self.hidden = try values.decodeIfPresent(Int.self, forKey: "hidden")
        self.location = try values.decodeIfPresent([PlexLocation].self, forKey: "Location")
        self.fastKey = try values.decodeIfPresent(String.self, forKey: "fastKey")
    }
}

/// Represents Plex location
public struct PlexLocation: Codable, Hashable {
    public var id: Int?
    public var path: String?

    public init(
        id: Int? = nil,
        path: String? = nil
    ) {
        self.id = id
        self.path = path
    }
}

/// Represents Plex media metadata
public struct PlexMediaMeta: Codable, Hashable {
    public var librarySectionID: Int?
    public var librarySectionKey: String?
    public var librarySectionTitle: String?
    public var librarySectionUUID: String?
    public var ratingKey: String?
    public var parentRatingKey: String?
    public var grandparentRatingKey: String?
    public var key: String?
    public var parentKey: String?
    public var guid: String?
    public var type: String?
    public var title: String?
    public var parentTitle: String?
    public var viewOffset: Int?
    public var duration: Int?
    public var viewCount: Int?
    public var lastViewedAt: Int?
    public var index: Int?
    public var parentIndex: Int?

    public var indexTitle: String?
    public var grandparentTitle: String?
    public var summary: String?
    public var thumb: String?
    public var art: String?
    public var addedAt: Int?
    public var updatedAt: Int?
    public var media: [PlexMediaSourceInfo]?
    public var images: [PlexImage]?
    public var ultraBlurColors: PlexUltraBlurColors?

    public var genreItems: [NameGuidPair]?
    public var country: [NameGuidPair]?
    public var directors: [BaseItemPerson]?
    public var writers: [BaseItemPerson]?
    public var roles: [BaseItemPerson]?
    // New MediaContainer properties
    public var totalSize: Int?
    public var offset: Int?
    public var content: String?
    public var title1: String?
    public var title2: String?
    public var viewGroup: String?

    public var rating: [PlexRating]?

    public init(
        librarySectionID: Int? = nil,
        librarySectionKey: String? = nil,
        librarySectionTitle: String? = nil,
        librarySectionUUID: String? = nil,
        ratingKey: String? = nil,
        parentRatingKey: String? = nil,
        grandparentRatingKey: String? = nil,
        key: String? = nil,
        parentKey: String? = nil,
        guid: String? = nil,
        type: String? = nil,
        title: String? = nil,
        parentTitle: String? = nil,
        grandparentTitle: String? = nil,
        summary: String? = nil,
        thumb: String? = nil,
        art: String? = nil,
        duration: Int? = nil,
        addedAt: Int? = nil,
        updatedAt: Int? = nil,
        media: [PlexMediaSourceInfo]? = nil,
        images: [PlexImage]? = nil,
        ultraBlurColors: PlexUltraBlurColors? = nil,
        rating: [PlexRating]? = nil,
        genreItems: [NameGuidPair]? = nil,
        country: [NameGuidPair]? = nil,
        directors: [BaseItemPerson]? = nil,
        writers: [BaseItemPerson]? = nil,
        roles: [BaseItemPerson]? = nil,
        // New parameters
        totalSize: Int? = nil,
        offset: Int? = nil,
        content: String? = nil,
        title1: String? = nil,
        title2: String? = nil,
        viewGroup: String? = nil,
        userRating: Float? = nil
    ) {
        self.librarySectionID = librarySectionID
        self.librarySectionKey = librarySectionKey
        self.librarySectionTitle = librarySectionTitle
        self.librarySectionUUID = librarySectionUUID
        self.ratingKey = ratingKey
        self.parentRatingKey = parentRatingKey
        self.grandparentRatingKey = grandparentRatingKey
        self.key = key
        self.parentKey = parentKey
        self.guid = guid
        self.type = type
        self.title = title
        self.summary = summary
        self.thumb = thumb
        self.art = art
        self.duration = duration
        self.addedAt = addedAt
        self.updatedAt = updatedAt
        self.media = media
        self.images = images
        self.ultraBlurColors = ultraBlurColors
        self.genreItems = genreItems
        self.country = country
        self.directors = directors
        self.writers = writers
        self.roles = roles
        self.rating = rating

        self.totalSize = totalSize
        self.offset = offset
        self.content = content
        self.title1 = title1
        self.title2 = title2
        self.viewGroup = viewGroup
    }

    public init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: StringCodingKey.self)
        self.librarySectionID = try values.decodeIfPresent(Int.self, forKey: "librarySectionID")
        self.librarySectionKey = try values.decodeIfPresent(String.self, forKey: "librarySectionKey")
        self.librarySectionTitle = try values.decodeIfPresent(String.self, forKey: "librarySectionTitle")
        self.librarySectionUUID = try values.decodeIfPresent(String.self, forKey: "librarySectionUUID")
        self.ratingKey = try values.decodeIfPresent(String.self, forKey: "ratingKey")
        self.parentRatingKey = try values.decodeIfPresent(String.self, forKey: "parentRatingKey")
        self.grandparentRatingKey = try values.decodeIfPresent(String.self, forKey: "grandparentRatingKey")
        self.key = try values.decodeIfPresent(String.self, forKey: "key")
        self.parentKey = try values.decodeIfPresent(String.self, forKey: "parentKey")
        self.guid = try values.decodeIfPresent(String.self, forKey: "guid")
        self.type = try values.decodeIfPresent(String.self, forKey: "type")
        self.title = try values.decodeIfPresent(String.self, forKey: "title")
        self.parentTitle = try values.decodeIfPresent(String.self, forKey: "parentTitle")
        self.grandparentTitle = try values.decodeIfPresent(String.self, forKey: "grandparentTitle")
        self.summary = try values.decodeIfPresent(String.self, forKey: "summary")
        self.thumb = try values.decodeIfPresent(String.self, forKey: "thumb")
        self.art = try values.decodeIfPresent(String.self, forKey: "art")
        self.duration = try values.decodeIfPresent(Int.self, forKey: "duration")
        self.addedAt = try values.decodeIfPresent(Int.self, forKey: "addedAt")
        self.updatedAt = try values.decodeIfPresent(Int.self, forKey: "updatedAt")
        self.media = try values.decodeIfPresent([PlexMediaSourceInfo].self, forKey: "Media")
        self.images = try values.decodeIfPresent([PlexImage].self, forKey: "Image")
        self.ultraBlurColors = try values.decodeIfPresent(PlexUltraBlurColors.self, forKey: "UltraBlurColors")
        self.genreItems = try values.decodeIfPresent([NameGuidPair].self, forKey: "Genre")
        self.country = try values.decodeIfPresent([NameGuidPair].self, forKey: "Country")
        self.directors = try values.decodeIfPresent([BaseItemPerson].self, forKey: "Director") ?? []
        self.writers = try values.decodeIfPresent([BaseItemPerson].self, forKey: "Writer") ?? []
        self.roles = try values.decodeIfPresent([BaseItemPerson].self, forKey: "Role") ?? []
        self.viewOffset = try values.decodeIfPresent(Int.self, forKey: "viewOffset")
        self.duration = try values.decodeIfPresent(Int.self, forKey: "duration")
        self.viewCount = try values.decodeIfPresent(Int.self, forKey: "viewCount")
        self.lastViewedAt = try values.decodeIfPresent(Int.self, forKey: "lastViewedAt")
        self.index = try values.decodeIfPresent(Int.self, forKey: "index")
        self.parentIndex = try values.decodeIfPresent(Int.self, forKey: "parentIndex")
        self.indexTitle = try values.decodeIfPresent(String.self, forKey: "indexTitle")

        // Decode new MediaContainer properties
        self.totalSize = try values.decodeIfPresent(Int.self, forKey: "totalSize")
        self.offset = try values.decodeIfPresent(Int.self, forKey: "offset")
        self.content = try values.decodeIfPresent(String.self, forKey: "content")
        self.title1 = try values.decodeIfPresent(String.self, forKey: "title1")
        self.title2 = try values.decodeIfPresent(String.self, forKey: "title2")
        self.viewGroup = try values.decodeIfPresent(String.self, forKey: "viewGroup")
        self.rating = try values.decodeIfPresent([PlexRating].self, forKey: "Rating")
    }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: StringCodingKey.self)

        // Encode base properties
        try values.encodeIfPresent(librarySectionID, forKey: "librarySectionID")
        try values.encodeIfPresent(librarySectionKey, forKey: "librarySectionKey")
        try values.encodeIfPresent(librarySectionTitle, forKey: "librarySectionTitle")
        try values.encodeIfPresent(librarySectionUUID, forKey: "librarySectionUUID")
        try values.encodeIfPresent(ratingKey, forKey: "ratingKey")
        try values.encodeIfPresent(parentRatingKey, forKey: "parentRatingKey")
        try values.encodeIfPresent(grandparentRatingKey, forKey: "grandparentRatingKey")
        try values.encodeIfPresent(key, forKey: "key")
        try values.encodeIfPresent(parentKey, forKey: "parentKey")
        try values.encodeIfPresent(guid, forKey: "guid")
        try values.encodeIfPresent(type, forKey: "type")
        try values.encodeIfPresent(title, forKey: "title")
        try values.encodeIfPresent(parentTitle, forKey: "parentTitle")
        try values.encodeIfPresent(grandparentTitle, forKey: "grandparentTitle")
        try values.encodeIfPresent(summary, forKey: "summary")
        try values.encodeIfPresent(thumb, forKey: "thumb")
        try values.encodeIfPresent(art, forKey: "art")
        try values.encodeIfPresent(duration, forKey: "duration")
        try values.encodeIfPresent(addedAt, forKey: "addedAt")
        try values.encodeIfPresent(updatedAt, forKey: "updatedAt")
        try values.encodeIfPresent(media, forKey: "Media")
        try values.encodeIfPresent(images, forKey: "Image")
        try values.encodeIfPresent(genreItems, forKey: "Genre")
        try values.encodeIfPresent(country, forKey: "Country")
        try values.encodeIfPresent(directors, forKey: "Director")
        try values.encodeIfPresent(writers, forKey: "Writer")
        try values.encodeIfPresent(viewOffset, forKey: "viewOffset")
        try values.encodeIfPresent(duration, forKey: "duration")
        try values.encodeIfPresent(viewCount, forKey: "viewCount")
        try values.encodeIfPresent(lastViewedAt, forKey: "lastViewedAt")
        try values.encodeIfPresent(index, forKey: "index")
        try values.encodeIfPresent(parentIndex, forKey: "parentIndex")
        try values.encodeIfPresent(indexTitle, forKey: "indexTitle")

        try values.encodeIfPresent(roles, forKey: "Role")
        try values.encodeIfPresent(rating, forKey: "Rating")

        // Encode MediaContainer properties
        try values.encodeIfPresent(totalSize, forKey: "totalSize")
        try values.encodeIfPresent(offset, forKey: "offset")
        try values.encodeIfPresent(content, forKey: "content")
        try values.encodeIfPresent(title1, forKey: "title1")
        try values.encodeIfPresent(title2, forKey: "title2")
        try values.encodeIfPresent(viewGroup, forKey: "viewGroup")
    }
}

/// Represents a Plex image
public struct PlexImage: Codable, Hashable {
    public var alt: String?
    public var type: String?
    public var url: String?

    public init(
        alt: String? = nil,
        type: String? = nil,
        url: String? = nil
    ) {
        self.alt = alt
        self.type = type
        self.url = url
    }
}

/// Represents Plex ultra blur colors
public struct PlexUltraBlurColors: Codable, Hashable {
    public var topLeft: String?
    public var topRight: String?
    public var bottomRight: String?
    public var bottomLeft: String?

    public init(
        topLeft: String? = nil,
        topRight: String? = nil,
        bottomRight: String? = nil,
        bottomLeft: String? = nil
    ) {
        self.topLeft = topLeft
        self.topRight = topRight
        self.bottomRight = bottomRight
        self.bottomLeft = bottomLeft
    }
}

/// Represents Plex Hub
public struct PlexHub: Codable, Hashable {
    public var hubKey: String?
    public var key: String?
    public var title: String?
    public var type: String?
    public var hubIdentifier: String?
    public var context: String?
    public var size: Int?
    public var more: Bool?
    public var style: String?
    public var promoted: Bool?
    public var metadata: [PlexMediaMeta]?

    public init(
        hubKey: String? = nil,
        key: String? = nil,
        title: String? = nil,
        type: String? = nil,
        hubIdentifier: String? = nil,
        context: String? = nil,
        size: Int? = nil,
        more: Bool? = nil,
        style: String? = nil,
        promoted: Bool? = nil,
        metadata: [PlexMediaMeta]? = nil
    ) {
        self.hubKey = hubKey
        self.key = key
        self.title = title
        self.type = type
        self.hubIdentifier = hubIdentifier
        self.context = context
        self.size = size
        self.more = more
        self.style = style
        self.promoted = promoted
        self.metadata = metadata
    }

    public init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: StringCodingKey.self)
        self.hubKey = try values.decodeIfPresent(String.self, forKey: "hubKey")
        self.key = try values.decodeIfPresent(String.self, forKey: "key")
        self.title = try values.decodeIfPresent(String.self, forKey: "title")
        self.type = try values.decodeIfPresent(String.self, forKey: "type")
        self.hubIdentifier = try values.decodeIfPresent(String.self, forKey: "hubIdentifier")
        self.context = try values.decodeIfPresent(String.self, forKey: "context")
        self.size = try values.decodeIfPresent(Int.self, forKey: "size")
        self.more = try values.decodeIfPresent(Bool.self, forKey: "more")
        self.style = try values.decodeIfPresent(String.self, forKey: "style")
        self.promoted = try values.decodeIfPresent(Bool.self, forKey: "promoted")
        self.metadata = try values.decodeIfPresent([PlexMediaMeta].self, forKey: "Metadata")
    }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: StringCodingKey.self)
        try values.encodeIfPresent(hubKey, forKey: "hubKey")
        try values.encodeIfPresent(key, forKey: "key")
        try values.encodeIfPresent(title, forKey: "title")
        try values.encodeIfPresent(type, forKey: "type")
        try values.encodeIfPresent(hubIdentifier, forKey: "hubIdentifier")
        try values.encodeIfPresent(context, forKey: "context")
        try values.encodeIfPresent(size, forKey: "size")
        try values.encodeIfPresent(more, forKey: "more")
        try values.encodeIfPresent(style, forKey: "style")
        try values.encodeIfPresent(promoted, forKey: "promoted")
        try values.encodeIfPresent(metadata, forKey: "Metadata")
    }
}

public struct PlexRating: Codable, Hashable {
    public var image: String?
    public var value: Float?
    public var type: String?
}
