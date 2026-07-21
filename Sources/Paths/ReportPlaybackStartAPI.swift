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
    /// Reports playback has started within a session.
    static func reportPlaybackStart(
        _ body: JellyfinAPI.PlaybackStartInfo? = nil,
        parameters: ProgressQuery? = nil
    ) -> Request<Void> {
        Request(path: "/Sessions/Playing", method: "POST", query: parameters?.asQuery, body: body, id: "ReportPlaybackStart")
    }

    static func reportPlexProgress(
        parameters: ProgressQuery? = nil
    ) -> Request<Void> {
        Request(
            path: "/:/timeline",
            method: "GET",
            query: parameters?.asQuery,
            id: "reportPlexProgress"
        )
    }

    struct ProgressQuery {
        public var key: String?
        public var reqformat: String?
        public var ratingKey: String?
        public var state: String?
        public var time: Int?
        public var duration: Int?
        public var identifier: String = "com.plexapp.plugins.library"

        public init(
            key: String? = nil,
            reqformat: String? = nil,
            ratingKey: String? = nil,
            state: String? = nil,
            time: Int? = nil,
            duration: Int? = nil,
            identifier: String = "com.plexapp.plugins.library"
        ) {
            self.key = key
            self.reqformat = reqformat
            self.ratingKey = ratingKey
            self.state = state
            self.time = time
            self.duration = duration
            self.reqformat = reqformat
            self.identifier = identifier
        }

        public var asQuery: [(String, String?)] {
            let encoder = URLQueryEncoder()
            encoder.encode(reqformat, forKey: "reqformat")
            encoder.encode(key, forKey: "key")
            encoder.encode(ratingKey, forKey: "ratingKey")
            encoder.encode(state, forKey: "state")
            encoder.encode(time, forKey: "time")
            encoder.encode(duration, forKey: "duration")
            encoder.encode(identifier, forKey: "identifier")
            return encoder.items
        }
    }
}
