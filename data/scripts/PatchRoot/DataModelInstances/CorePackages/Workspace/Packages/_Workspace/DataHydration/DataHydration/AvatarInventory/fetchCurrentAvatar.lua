-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:31:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydrationParent = script:FindFirstAncestor("DataHydration").Parent

local Http = require(DataHydrationParent.Http)
local HttpClient = require(DataHydrationParent.HttpClient)

local _AvatarInventoryStoreTypes = require(script.Parent.AvatarInventoryStoreTypes)

local function parseCurrentAvatarResponse(arg1)
    if typeof(arg1) ~= "table" then
        error("AvatarInventory: the current avatar response isn't an object")
    end

    return {
        playerAvatarType = arg1.playerAvatarType or "R15",
        bodyColor3s = arg1.bodyColor3s or {},
        scales = arg1.scales or {},
        assets = arg1.assets or {},
        emotes = arg1.emotes or {}
    }
end

local function fetchCurrentAvatar(tbl1)
    local tbl2 = tbl1 or {}
    local var1 = string.gsub(tbl2.baseUrl or Http.Url.AVATAR_URL, "/$", "")
    local var2 = HttpClient.fetch({
        network = tbl2.network,
        method = "GET",
        url = `{var1}/v2/avatar/avatar`,
        analyticsKey = "avatar.avatar.get",
        decode = parseCurrentAvatarResponse
    })
    return HttpClient.asPromise(var2)
end

return fetchCurrentAvatar
