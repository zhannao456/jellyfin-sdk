//
// jellyfin-sdk-swift is subject to the terms of the Mozilla Public
// License, v2.0. If a copy of the MPL was not distributed with this
// file, you can obtain one at https://mozilla.org/MPL/2.0/.
//
// Copyright (c) 2026 Jellyfin & Jellyfin Contributors
//

import Foundation

public struct NameGuidPair: Codable, Hashable, Identifiable, Sendable {
    public var id: String?
    public var name: String?

    public init(id: String? = nil, name: String? = nil) {
        self.id = id
        self.name = name
    }

    public init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: StringCodingKey.self)
        if let idString = try? values.decode(String.self, forKey: "Id") {
            self.id = idString
        } else if let idInt = try? values.decode(Int.self, forKey: "Id") {
            self.id = String(idInt)
        } else if let idInt = try? values.decode(Int.self, forKey: "id") {
            self.id = String(idInt)
        } else {
            self.id = nil
        }
        if let nameString = try values.decodeIfPresent(String.self, forKey: "Name") {
            self.name = nameString
        } else {
            // plex support
            self.name = try values.decodeIfPresent(String.self, forKey: "tag")
        }
    }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: StringCodingKey.self)
        try values.encodeIfPresent(id, forKey: "Id")
        try values.encodeIfPresent(name, forKey: "Name")
    }
}
