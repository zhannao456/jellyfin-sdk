//
// jellyfin-sdk-swift is subject to the terms of the Mozilla Public
// License, v2.0. If a copy of the MPL was not distributed with this
// file, you can obtain one at https://mozilla.org/MPL/2.0/.
//
// Copyright (c) 2026 Jellyfin & Jellyfin Contributors
//

import Foundation

/// Response structure for the ServerDomains API endpoint.
public struct ServerDomainsResponse: Codable, Hashable, Sendable {
    /// Array of server domains (available on success).
    public var data: [ServerDomain]?
    /// Indicates if the request was successful.
    public var ok: Bool?
    /// Error message (available on failure).
    public var error: String?

    public init(
        data: [ServerDomain]? = nil,
        ok: Bool? = nil,
        error: String? = nil
    ) {
        self.data = data
        self.ok = ok
        self.error = error
    }

    public init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: StringCodingKey.self)
        self.data = try values.decodeIfPresent([ServerDomain].self, forKey: "data")
        self.ok = try values.decodeIfPresent(Bool.self, forKey: "ok")
        self.error = try values.decodeIfPresent(String.self, forKey: "error")
    }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: StringCodingKey.self)
        try values.encodeIfPresent(data, forKey: "data")
        try values.encodeIfPresent(ok, forKey: "ok")
        try values.encodeIfPresent(error, forKey: "error")
    }
}
