//
// jellyfin-sdk-swift is subject to the terms of the Mozilla Public
// License, v2.0. If a copy of the MPL was not distributed with this
// file, you can obtain one at https://mozilla.org/MPL/2.0/.
//
// Copyright (c) 2026 Jellyfin & Jellyfin Contributors
//

import Foundation

public struct QueryFiltersLegacy: Codable, Hashable {
    public var genres: [String]?
    public var officialRatings: [String]?
    public var tags: [String]?
    public var years: [Int]?

    public init(genres: [String]? = nil, officialRatings: [String]? = nil, tags: [String]? = nil, years: [Int]? = nil) {
        self.genres = genres
        self.officialRatings = officialRatings
        self.tags = tags
        self.years = years
    }

    public init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: StringCodingKey.self)

        // Try to decode Plex format first
        if let mediaContainer = try? values.nestedContainer(keyedBy: StringCodingKey.self, forKey: "MediaContainer"),
           let directories = try? mediaContainer.decodeIfPresent([PlexDirectory].self, forKey: "Directory")
        {
            // Initialize arrays
            var genresList: [String] = []
            var tagsList: [String] = []
            var yearsList: [Int] = []
            var ratingsList: [String] = []

            // Categorize items based on type
            for directory in directories {
                if let title = directory.title, let type = directory.type {
                    switch type.lowercased() {
                    case "genre":
                        genresList.append(title)
                    case "tag":
                        tagsList.append(title)
                    case "year":
                        if let year = Int(title) {
                            yearsList.append(year)
                        }
                    case "rating":
                        ratingsList.append(title)
                    default:
                        break
                    }
                }
            }

            // Assign non-empty arrays
            self.genres = genresList.isEmpty ? nil : genresList
            self.tags = tagsList.isEmpty ? nil : tagsList
            self.years = yearsList.isEmpty ? nil : yearsList
            self.officialRatings = ratingsList.isEmpty ? nil : ratingsList

        } else {
            // Decode as Jellyfin format
            self.genres = try values.decodeIfPresent([String].self, forKey: "Genres") ?? []
            self.tags = try values.decodeIfPresent([String].self, forKey: "Tags") ?? []
            self.years = try values.decodeIfPresent([Int].self, forKey: "Years") ?? []
            self.officialRatings = try values.decodeIfPresent([String].self, forKey: "OfficialRatings") ?? []
        }
    }

    public func encode(to encoder: Encoder) throws {
        var values = encoder.container(keyedBy: StringCodingKey.self)
        try values.encodeIfPresent(genres, forKey: "Genres")
        try values.encodeIfPresent(officialRatings, forKey: "OfficialRatings")
        try values.encodeIfPresent(tags, forKey: "Tags")
        try values.encodeIfPresent(years, forKey: "Years")
    }
}
