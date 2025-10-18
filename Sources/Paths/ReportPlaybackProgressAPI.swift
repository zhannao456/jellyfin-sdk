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
    /// Reports playback progress within a session.
    static func reportPlaybackProgress(
        _ body: JellyfinAPI.PlaybackProgressInfo? = nil,

        parameters: PlaybackProgressQuery? = nil
    ) -> Request<Void> {
        Request(path: "/Sessions/Playing/Progress", method: "POST", query: parameters?.asQuery, body: body, id: "ReportPlaybackProgress")
    }

    struct PlaybackProgressQuery {
        public var reqformat: String?

        public init(
            reqformat: String? = nil

        ) {
            self.reqformat = reqformat
        }

        public var asQuery: [(String, String?)] {
            let encoder = URLQueryEncoder()
            encoder.encode(reqformat, forKey: "reqformat")

            return encoder.items
        }
    }
}
