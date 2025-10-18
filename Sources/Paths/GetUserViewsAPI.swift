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
    /// Get user views.
    static func getUserViews(userID: String, parameters: GetUserViewsParameters? = nil) -> Request<JellyfinAPI.BaseItemDtoQueryResult> {
        // If isPlex is true, use Plex API endpoint
        if parameters?.isPlex == true {
            return Request(
                path: "/library/sections",
                method: "GET",
                query: [],
                id: "GetUserViews"
            )
        }

        // Otherwise use Jellyfin endpoint
        return Request(
            path: "/Users/\(userID)/Views",
            method: "GET",
            query: parameters?.asQuery,
            id: "GetUserViews"
        )
    }

    struct GetUserViewsParameters {
        public var isIncludeExternalContent: Bool?
        public var presetViews: [String]?
        public var isIncludeHidden: Bool?
        public var isPlex: Bool = false

        public init(
            isIncludeExternalContent: Bool? = nil,
            presetViews: [String]? = nil,
            isIncludeHidden: Bool? = nil,
            isPlex: Bool = false
        ) {
            self.isIncludeExternalContent = isIncludeExternalContent
            self.presetViews = presetViews
            self.isIncludeHidden = isIncludeHidden
            self.isPlex = isPlex
        }

        public var asQuery: [(String, String?)] {
            let encoder = URLQueryEncoder()
            if isPlex == true {
                return []
            }
            encoder.encode(isIncludeExternalContent, forKey: "includeExternalContent")
            encoder.encode(presetViews, forKey: "presetViews")
            encoder.encode(isIncludeHidden, forKey: "includeHidden")
            return encoder.items
        }
    }
}
