//
// jellyfin-sdk-swift is subject to the terms of the Mozilla Public
// License, v2.0. If a copy of the MPL was not distributed with this
// file, you can obtain one at https://mozilla.org/MPL/2.0/.
//
// Copyright (c) 2025 Jellyfin & Jellyfin Contributors
//

import Foundation
import Get
import URLQueryEncoder

public extension Paths {
    /// Gets latest media.
    static func getLatestMedia(userID: String, parameters: GetLatestMediaParameters? = nil) -> Request<[JellyfinAPI.BaseItemDto]> {
        Request(path: "/Users/\(userID)/Items/Latest", method: "GET", query: parameters?.asQuery, id: "GetLatestMedia")
    }

    static func getPlexLatestMedia(
        userID: String,
        parameters: GetLatestMediaParameters? = nil
    ) -> Request<JellyfinAPI.BaseItemDtoQueryResult> {
        if let parameters, parameters.isPlex {
            return Request(
                path: "/hubs/promoted",
                method: "GET",
                query: parameters.asQuery,
                id: "GetLatestMedia"
            )
        }
        return Request(path: "/library/recentlyAdded", method: "GET", query: [], id: "GetItemsByUserID")
    }

    struct GetLatestMediaParameters {
        public var userID: String?
        public var parentID: String?
        public var fields: [JellyfinAPI.ItemFields]?
        public var includeItemTypes: [JellyfinAPI.BaseItemKind]?
        public var isPlayed: Bool?
        public var enableImages: Bool?
        public var imageTypeLimit: Int?
        public var enableImageTypes: [JellyfinAPI.ImageType]?
        public var enableUserData: Bool?
        public var limit: Int?
        public var startIndex: Int?
        public var isGroupItems: Bool?
        public var isPlex: Bool = false
        public var includeMeta: Int?
        public var excludeContinueWatching: Int?
        public var excludeFields: String
        // ?contentDirectoryID=1&count=20&includeMeta=1&excludeContinueWatching=1&excludeFields=summary

        public init(
            userID: String? = nil,
            parentID: String? = nil,
            fields: [JellyfinAPI.ItemFields]? = nil,
            includeItemTypes: [JellyfinAPI.BaseItemKind]? = nil,
            isPlayed: Bool? = nil,
            enableImages: Bool? = nil,
            imageTypeLimit: Int? = nil,
            enableImageTypes: [JellyfinAPI.ImageType]? = nil,
            enableUserData: Bool? = nil,
            limit: Int? = nil,
            startIndex: Int? = nil,
            isGroupItems: Bool? = nil,
            isPlex: Bool = false,
            includeMeta: Int? = nil,
            excludeContinueWatching: Int? = nil,
            excludeFields: String? = nil

        ) {
            self.userID = userID
            self.parentID = parentID
            self.fields = fields
            self.includeItemTypes = includeItemTypes
            self.isPlayed = isPlayed
            self.enableImages = enableImages
            self.imageTypeLimit = imageTypeLimit
            self.enableImageTypes = enableImageTypes
            self.enableUserData = enableUserData
            self.limit = limit
            self.startIndex = startIndex
            self.isGroupItems = isGroupItems

            // plex
            self.isPlex = isPlex
            self.includeMeta = includeMeta
            self.excludeContinueWatching = excludeContinueWatching
            self.excludeFields = excludeFields ?? ""
        }

        public var asQuery: [(String, String?)] {
            let encoder = URLQueryEncoder()
            if isPlex {
                encoder.encode(limit, forKey: "count")
                encoder.encode(parentID, forKey: "contentDirectoryID")
                encoder.encode(includeMeta, forKey: "includeMeta")
                encoder.encode(excludeContinueWatching, forKey: "excludeContinueWatching")
                encoder.encode(excludeFields, forKey: "excludeFields")
                encoder.encode(startIndex, forKey: "X-Plex-Container-Start")
                encoder.encode(limit, forKey: "X-Plex-Container-Size")
                return encoder.items
            } else {
                encoder.encode(userID, forKey: "userId")
                encoder.encode(parentID, forKey: "parentId")
                encoder.encode(includeItemTypes, forKey: "includeItemTypes")
                encoder.encode(isPlayed, forKey: "isPlayed")
                encoder.encode(enableImages, forKey: "enableImages")
                encoder.encode(imageTypeLimit, forKey: "imageTypeLimit")
                encoder.encode(enableUserData, forKey: "enableUserData")
                encoder.encode(startIndex, forKey: "startIndex")
                encoder.encode(limit, forKey: "limit")
                encoder.encode(isGroupItems, forKey: "groupItems")
                var queryItems: [(String, String?)] = []
                if let fields {
                    let fieldsString = fields.map(\.rawValue).joined(separator: ",")
                    queryItems.append(("fields", fieldsString))
                }
                if let enableImageTypes {
                    let enableImageTypesString = enableImageTypes.map(\.rawValue).joined(separator: ",")
                    queryItems.append(("enableImageTypes", enableImageTypesString))
                }
                queryItems.append(contentsOf: encoder.items)

                return queryItems
            }
        }
    }
}
