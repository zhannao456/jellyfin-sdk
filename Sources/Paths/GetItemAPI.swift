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
    /// Gets an item from a user's library.
    static func getItem(userID: String, itemID: String) -> Request<JellyfinAPI.BaseItemDto> {
        Request(path: "/Users/\(userID)/Items/\(itemID)", method: "GET", id: "GetItem")
    }

    static func getPlexItem(itemID: String, parameters: GetItemParameters? = nil) -> Request<JellyfinAPI.BaseItemDtoQueryResult> {
        Request(path: "/library/metadata/\(itemID)", method: "GET", query: parameters?.asQuery, id: "GetItem")
    }

    struct GetItemParameters {
        public var isPlex: Bool = false
        public var includeConcerts: String?
        public var includeExtras: String?
        public var includeOnDeck: String?
        public var includePopularLeaves: String?
        public var includePreferences: String?
        public var includeReviews: String?
        public var includeChapters: String?
        public var includeMarkers: String?
        public var includeStations: String?
        public var includeExternalMedia: String?
        public var asyncAugmentMetadata: String?
        public var asyncCheckFiles: String?
        public var asyncRefreshAnalysis: String?
        public var asyncRefreshLocalMediaAgent: String?

        public init(
            isPlex: Bool = false,
            includeConcerts: String? = nil,
            includeExtras: String? = nil,
            includeOnDeck: String? = nil,
            includePopularLeaves: String? = nil,
            includePreferences: String? = nil,
            includeReviews: String? = nil,
            includeChapters: String? = nil,
            includeMarkers: String? = nil,
            includeStations: String? = nil,
            includeExternalMedia: String? = nil,
            asyncAugmentMetadata: String? = nil,
            asyncCheckFiles: String? = nil,
            asyncRefreshAnalysis: String? = nil,
            asyncRefreshLocalMediaAgent: String? = nil
        ) {
            self.isPlex = isPlex
            self.includeConcerts = includeConcerts
            self.includeExtras = includeExtras
            self.includeOnDeck = includeOnDeck
            self.includePopularLeaves = includePopularLeaves
            self.includePreferences = includePreferences
            self.includeReviews = includeReviews
            self.includeChapters = includeChapters
            self.includeMarkers = includeMarkers
            self.includeStations = includeStations
            self.includeExternalMedia = includeExternalMedia
            self.asyncAugmentMetadata = asyncAugmentMetadata
            self.asyncCheckFiles = asyncCheckFiles
            self.asyncRefreshAnalysis = asyncRefreshAnalysis
            self.asyncRefreshLocalMediaAgent = asyncRefreshLocalMediaAgent
        }

        public var asQuery: [(String, String?)] {
            let encoder = URLQueryEncoder()
            encoder.encode(includeConcerts, forKey: "IncludeConcerts")
            encoder.encode(includeExtras, forKey: "IncludeExtras")
            encoder.encode(includeOnDeck, forKey: "IncludeOnDeck")
            encoder.encode(includePopularLeaves, forKey: "IncludePopularLeaves")
            encoder.encode(includePreferences, forKey: "IncludePreferences")
            encoder.encode(includeReviews, forKey: "IncludeReviews")
            encoder.encode(includeChapters, forKey: "IncludeChapters")
            encoder.encode(includeMarkers, forKey: "IncludeMarkers")
            encoder.encode(includeStations, forKey: "IncludeStations")
            encoder.encode(includeExternalMedia, forKey: "IncludeExternalMedia")
            encoder.encode(asyncAugmentMetadata, forKey: "AsyncAugmentMetadata")
            encoder.encode(asyncCheckFiles, forKey: "AsyncCheckFiles")
            encoder.encode(asyncRefreshAnalysis, forKey: "AsyncRefreshAnalysis")
            encoder.encode(asyncRefreshLocalMediaAgent, forKey: "AsyncRefreshLocalMediaAgent")

            return encoder.items
        }
    }
}
