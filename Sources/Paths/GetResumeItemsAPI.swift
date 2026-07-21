//
// jellyfin-sdk-swift is subject to the terms of the Mozilla Public
// License, v2.0. If a copy of the MPL was not distributed with this
// file, you can obtain one at https://mozilla.org/MPL/2.0/.
//
// Copyright (c) 2026 Jellyfin & Jellyfin Contributors
//

import Foundation
import Get
import URLQueryEncoder

public extension Paths {
    /// Gets items based on a query.
    static func getResumeItems(userID: String, parameters: GetResumeItemsParameters? = nil) -> Request<JellyfinAPI.BaseItemDtoQueryResult> {
        if parameters?.isPlex == true {
            return Request(
                path: "/hubs/continueWatching",
                method: "GET",
                query: parameters?.asQuery,
                id: "GetResumeItems"
            )
        }
        return Request(path: "/Users/\(userID)/Items/Resume", method: "GET", query: parameters?.asQuery, id: "GetResumeItems")
    }

    struct GetResumeItemsParameters {
        public var startIndex: Int?
        public var limit: Int?
        public var searchTerm: String?
        public var parentID: String?
        public var fields: [JellyfinAPI.ItemFields]?
        public var mediaTypes: [String]?
        public var enableUserData: Bool?
        public var imageTypeLimit: Int?
        public var enableImageTypes: [JellyfinAPI.ImageType]?
        public var excludeItemTypes: [JellyfinAPI.BaseItemKind]?
        public var includeItemTypes: [JellyfinAPI.BaseItemKind]?
        public var enableTotalRecordCount: Bool?
        public var enableImages: Bool?
        public var excludeActiveSessions: Bool?
        public var isPlex: Bool = false
        public var includeLibraryPlaylists: Int?
        public var includeStations: Int?
        public var includeRecentChannels: Int?
        public var includeMeta: Int?
        public var includeExternalMetadata: Int?
        public var excludeFields: String?

        public init(
            startIndex: Int? = nil,
            limit: Int? = nil,
            searchTerm: String? = nil,
            parentID: String? = nil,
            fields: [JellyfinAPI.ItemFields]? = nil,
            mediaTypes: [String]? = nil,
            enableUserData: Bool? = nil,
            imageTypeLimit: Int? = nil,
            enableImageTypes: [JellyfinAPI.ImageType]? = nil,
            excludeItemTypes: [JellyfinAPI.BaseItemKind]? = nil,
            includeItemTypes: [JellyfinAPI.BaseItemKind]? = nil,
            enableTotalRecordCount: Bool? = nil,
            enableImages: Bool? = nil,
            excludeActiveSessions: Bool? = nil,
            isPlex: Bool = false,
            includeLibraryPlaylists: Int? = nil,
            includeStations: Int? = nil,
            includeRecentChannels: Int? = nil,
            includeMeta: Int? = nil,
            includeExternalMetadata: Int? = nil,
            excludeFields: String? = nil
        ) {
            self.isPlex = isPlex
            self.startIndex = startIndex
            self.limit = limit
            self.searchTerm = searchTerm
            self.parentID = parentID
            self.fields = fields
            self.mediaTypes = mediaTypes
            self.enableUserData = enableUserData
            self.imageTypeLimit = imageTypeLimit
            self.enableImageTypes = enableImageTypes
            self.excludeItemTypes = excludeItemTypes
            self.includeItemTypes = includeItemTypes
            self.enableTotalRecordCount = enableTotalRecordCount
            self.enableImages = enableImages
            // plex
            self.excludeActiveSessions = excludeActiveSessions
            self.includeLibraryPlaylists = includeLibraryPlaylists
            self.includeStations = includeStations
            self.includeRecentChannels = includeRecentChannels
            self.includeMeta = includeMeta
            self.includeExternalMetadata = includeExternalMetadata
            self.excludeFields = excludeFields
        }

        public var asQuery: [(String, String?)] {
            let encoder = URLQueryEncoder()
            if isPlex {
                encoder.encode(limit, forKey: "count")
                encoder.encode(excludeActiveSessions, forKey: "excludeActiveSessions")
                encoder.encode(includeLibraryPlaylists, forKey: "includeLibraryPlaylists")
                encoder.encode(includeStations, forKey: "includeStations")
                encoder.encode(includeRecentChannels, forKey: "includeRecentChannels")
                encoder.encode(includeMeta, forKey: "includeMeta")
                encoder.encode(includeExternalMetadata, forKey: "includeExternalMetadata")
                encoder.encode(excludeFields, forKey: "excludeFields")
                return encoder.items

            } else {
                var queryItems: [(String, String?)] = []
                encoder.encode(startIndex, forKey: "startIndex")
                encoder.encode(limit, forKey: "limit")
                encoder.encode(searchTerm, forKey: "searchTerm")
                encoder.encode(parentID, forKey: "ParentId")
                if let fields {
                    let fieldsString = fields.map(\.rawValue).joined(separator: ",")
                    queryItems.append(("fields", fieldsString))
                }
                encoder.encode(mediaTypes, forKey: "mediaTypes")
                encoder.encode(enableUserData, forKey: "enableUserData")
                encoder.encode(imageTypeLimit, forKey: "imageTypeLimit")
                encoder.encode(enableImageTypes, forKey: "enableImageTypes")
                encoder.encode(excludeItemTypes, forKey: "excludeItemTypes")
                encoder.encode(includeItemTypes, forKey: "includeItemTypes")
                encoder.encode(enableTotalRecordCount, forKey: "enableTotalRecordCount")
                encoder.encode(enableImages, forKey: "enableImages")
                encoder.encode(excludeActiveSessions, forKey: "excludeActiveSessions")

                queryItems.append(contentsOf: encoder.items)

                return queryItems
            }
        }
    }
}
