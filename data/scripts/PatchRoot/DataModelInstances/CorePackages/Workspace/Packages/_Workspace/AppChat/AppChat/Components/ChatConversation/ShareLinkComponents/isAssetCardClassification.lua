-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:32:14Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")

local ShareLinkClassification = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkClassification)

local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatMomentAssetCard = require(AppChat.Flags.FFlagAppChatMomentAssetCard)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)

local function isAssetCardClassification(arg1)
    return not (arg1 == nil)
        and (if FFlagAppChatPlusReferralAssetCard and arg1.type == ShareLinkClassification.PlusReferral then true elseif FFlagAppChatMomentAssetCard and arg1.type == ShareLinkClassification.Moment then true else FFlagAppChatGenericShareLinkCard
            and (arg1.type == ShareLinkClassification.Unhandled or arg1.type == ShareLinkClassification.Invalid))
end

return isAssetCardClassification
