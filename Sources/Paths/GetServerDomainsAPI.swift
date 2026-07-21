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
    /// Gets server domains information.
    static var getServerDomains: Request<JellyfinAPI.ServerDomainsResponse> {
        Request(path: "System/Ext/ServerDomains", method: "GET", id: "GetServerDomains")
    }
}
