-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:42:01Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local Http = require(AppChatParent.Http)
local HttpClient = require(AppChatParent.HttpClient)
local _ShareLinksNetworking = require(AppChatParent.ShareLinksNetworking)
local ShareLinkV2Enums = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkV2Enums)

local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)

local url = Http.Url.APIS_URL .. "deeplinks/v2/resolve"

local function decodeResolvedShareLink(arg1)
    if FFlagAppChatGenericShareLinkCard
        and type(arg1) == "table"
        and arg1.targetId == nil
        and arg1.status ~= ShareLinkV2Enums.Status.Valid
    then
        arg1.targetId = ""
    end

    if type(arg1) ~= "table"
        or type(arg1.linkType) ~= "string"
        or type(arg1.targetId) ~= "string"
        or type(arg1.status) ~= "string"
    then
        error("Malformed deeplinks/v2/resolve response")
    end

    if FFlagAppChatPlusReferralAssetCard or FFlagAppChatGenericShareLinkCard then
        if arg1.customData ~= nil and type(arg1.customData) ~= "string" then
            error("Malformed deeplinks/v2/resolve response")
        end
        arg1.customData = arg1.customData or ""
        return arg1
    end

    if type(arg1.customData) ~= "string" then
        error("Malformed deeplinks/v2/resolve response")
    end

    return arg1
end

local function fetchResolvedShareLink(linkId: string, network)
    return HttpClient.fetch({
        method = "POST",
        url = url,
        body = { linkId = linkId },
        analyticsKey = "app-chat.resolve-share-link-v2",
        network = network,
        decode = decodeResolvedShareLink
    })
end

return fetchResolvedShareLink
