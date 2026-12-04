-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:32:17Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local HttpService = game:GetService("HttpService")

local MomentsTypes = require(AppChatParent.MomentsTypes)
local _ShareLinksNetworking = require(AppChatParent.ShareLinksNetworking)
local ShareLinkClassification = require(script.Parent.ShareLinkClassification)
local ShareLinkV2Enums = require(script.Parent.ShareLinkV2Enums)

local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local FFlagAppChatGenericShareLinkPreview = require(AppChat.Flags.FFlagAppChatGenericShareLinkPreview)
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local function getTargetIdType(customData: string) -- Luacid: Inlined by compiler; 1 call site recovered
    if customData == "" then
        return nil
    end

    local success, result = pcall(HttpService.JSONDecode, HttpService, customData)
    return if success and type(result) == "table" and result.targetIdType == ShareLinkTargetIdType.FeedItemId then ShareLinkTargetIdType.FeedItemId else nil
end

local function readNonEmptyString(arg1): string? -- Luacid: Inlined by compiler; 2 call sites recovered
    return if type(arg1) == "string" and arg1 ~= "" then arg1 else nil
end

local function readAssetId(assetId): number? -- Luacid: Inlined by compiler; 1 call site recovered
    return if type(assetId) == "number" and not (assetId <= 0) and math.floor(assetId) == assetId then assetId else nil
end

local function readLinkPreview(linkPreview)
    if type(linkPreview) ~= "table" then
        return nil
    end

    local title = readNonEmptyString(linkPreview.title)
    local description = readNonEmptyString(linkPreview.description)
    return if title == nil and description == nil then nil else {
        title = title,
        description = description,
        assetId = readAssetId(linkPreview.assetId)
    }
end

local function classifyShareLinkV2(arg1)
    if arg1.status ~= ShareLinkV2Enums.Status.Valid then
        return {
            type = ShareLinkClassification.Invalid,
            linkType = if FFlagAppChatGenericShareLinkCard then arg1.linkType else nil,
            status = if FFlagAppChatGenericShareLinkCard then arg1.status else nil
        }
    end
    if arg1.linkType == ShareLinkV2Enums.LinkType.Moments then
        return {
            type = ShareLinkClassification.Moment,
            momentId = arg1.targetId,
            targetIdType = getTargetIdType(arg1.customData)
        }
    end
    if FFlagAppChatPlusReferralAssetCard and arg1.linkType == ShareLinkV2Enums.LinkType.Referral then
        return {
            type = ShareLinkClassification.PlusReferral,
            referrerId = arg1.targetId
        }
    end
    return {
        type = ShareLinkClassification.Unhandled,
        linkType = if FFlagAppChatGenericShareLinkCard then arg1.linkType else nil,
        preview = if FFlagAppChatGenericShareLinkPreview then readLinkPreview(arg1.linkPreview) else nil
    }
end

return classifyShareLinkV2
