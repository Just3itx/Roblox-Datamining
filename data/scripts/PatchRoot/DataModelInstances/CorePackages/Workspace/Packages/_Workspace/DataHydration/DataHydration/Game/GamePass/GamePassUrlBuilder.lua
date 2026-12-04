-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:26Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydrationParent = script:FindFirstAncestor("DataHydration").Parent

local Http = require(DataHydrationParent.Http)
local UrlBuilder = require(DataHydrationParent.UrlBuilder).UrlBuilder

local Url = Http.Url

local urlBuilder = UrlBuilder.new(
    {
        base = Url.APIS_URL,
        path = "game-passes/v1/universes/{universeId}/game-passes",
        query = "pageSize=50&passView=Full"
    }
)

local urlBuilder2 = UrlBuilder.new({ base = Url.APIS_URL, path = "game-passes/v1/game-passes/{gamePassId}" })

return {
    buildGamePassesUrl = urlBuilder,
    buildRevokeOwnershipUrl = function(gamePassId: string)
        return urlBuilder2({ gamePassId = gamePassId }) .. ":revokeOwnership"
    end,
    REVOKE_OWNERSHIP_ENDPOINT = "game-passes/v1/game-passes/...:revokeOwnership"
}
