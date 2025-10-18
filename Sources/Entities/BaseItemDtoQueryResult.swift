//
// jellyfin-sdk-swift is subject to the terms of the Mozilla Public
// License, v2.0. If a copy of the MPL was not distributed with this
// file, you can obtain one at https://mozilla.org/MPL/2.0/.
//
// Copyright (c) 2025 Jellyfin & Jellyfin Contributors
//

import Foundation

public struct BaseItemDtoQueryResult: Codable, Hashable {
    /// Gets or sets the items.
    public var items: [BaseItemDto]?
    /// Gets or sets the index of the first record in Items.
    public var startIndex: Int?
    /// Gets or sets the total number of records available.
    public var totalRecordCount: Int?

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

    public init(
        items: [BaseItemDto]? = nil,
        startIndex: Int? = nil,
        totalRecordCount: Int? = nil,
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
        viewGroup: String? = nil
    ) {
        self.items = items
        self.startIndex = startIndex
        self.totalRecordCount = totalRecordCount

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
    }

    public init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: StringCodingKey.self)

        if let mediaContainer = try? values.nestedContainer(keyedBy: StringCodingKey.self, forKey: "MediaContainer") {
            var allItems: [BaseItemDto] = []

            // Try to decode Hub array
            if let hubs = try? mediaContainer.decodeIfPresent([PlexHub].self, forKey: "Hub") {
                // Collect all Metadata items from each Hub
                for hub in hubs {
                    if let metadata = hub.metadata {
                        // Convert PlexMediaMeta to BaseItemDto and add to allItems
                        let items = metadata.compactMap { meta -> BaseItemDto? in
                            do {
                                // Convert PlexMediaMeta to JSON data
                                let jsonData = try JSONEncoder().encode(meta)
                                // Decode JSON data back as BaseItemDto
                                return try JSONDecoder().decode(BaseItemDto.self, from: jsonData)
                            } catch {
                                print("Failed to convert PlexMediaMeta to BaseItemDto: \(error)")
                                return nil
                            }
                        }
                        allItems.append(contentsOf: items)
                    }
                }
            }
            // If we found any items through Hubs, use them
            if !allItems.isEmpty {
                self.items = allItems
            }
            // If no Hub items found, try other formats
            else if let directories = try? mediaContainer.decodeIfPresent([BaseItemDto].self, forKey: "Directory") {
                self.items = directories
            } else if let metadata = try? mediaContainer.decodeIfPresent([BaseItemDto].self, forKey: "Metadata") {
                self.items = metadata
            }

            // Decode MediaContainer properties
            self.size = try mediaContainer.decodeIfPresent(Int.self, forKey: "size")
            self.totalSize = try mediaContainer.decodeIfPresent(Int.self, forKey: "totalSize")
            self.offset = try mediaContainer.decodeIfPresent(Int.self, forKey: "offset")
            self.allowSync = try mediaContainer.decodeIfPresent(Bool.self, forKey: "allowSync")
            self.art = try mediaContainer.decodeIfPresent(String.self, forKey: "art")
            self.content = try mediaContainer.decodeIfPresent(String.self, forKey: "content")
            self.identifier = try mediaContainer.decodeIfPresent(String.self, forKey: "identifier")
            self.librarySectionID = try mediaContainer.decodeIfPresent(Int.self, forKey: "librarySectionID")
            self.librarySectionTitle = try mediaContainer.decodeIfPresent(String.self, forKey: "librarySectionTitle")
            self.librarySectionUUID = try mediaContainer.decodeIfPresent(String.self, forKey: "librarySectionUUID")
            self.mediaTagPrefix = try mediaContainer.decodeIfPresent(String.self, forKey: "mediaTagPrefix")
            self.mediaTagVersion = try mediaContainer.decodeIfPresent(Int.self, forKey: "mediaTagVersion")
            self.thumb = try mediaContainer.decodeIfPresent(String.self, forKey: "thumb")
            self.title1 = try mediaContainer.decodeIfPresent(String.self, forKey: "title1")
            self.title2 = try mediaContainer.decodeIfPresent(String.self, forKey: "title2")
            self.viewGroup = try mediaContainer.decodeIfPresent(String.self, forKey: "viewGroup")
        } else {
            // Decode as Jellyfin format
            self.items = try values.decodeIfPresent([BaseItemDto].self, forKey: "Items")
            self.totalRecordCount = try values.decodeIfPresent(Int.self, forKey: "TotalRecordCount")
            self.startIndex = try values.decodeIfPresent(Int.self, forKey: "StartIndex")
        }
    }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: StringCodingKey.self)
        try values.encodeIfPresent(items, forKey: "Items")
        try values.encodeIfPresent(startIndex, forKey: "StartIndex")
        try values.encodeIfPresent(totalRecordCount, forKey: "TotalRecordCount")
    }
}
