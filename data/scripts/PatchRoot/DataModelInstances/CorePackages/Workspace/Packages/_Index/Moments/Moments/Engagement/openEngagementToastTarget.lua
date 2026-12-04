-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:01:30Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local AppPage = require(MomentsParent.RobloxAppEnums).AppPage
local MomentsTypes = require(MomentsParent.MomentsTypes)
local RobloxAppEvents = require(MomentsParent.RobloxAppEvents)

local GetDeepLinkStore = require(Moments.Stores.GetDeepLinkStore)

local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local function openEngagementToastTarget(arg1)
    local bool1 = (arg1.kind == "comments" or arg1.kind == "likes" or arg1.kind == "rollup" and arg1.category == "commenter")
        and arg1.commentId ~= nil
    GetDeepLinkStore().setDeepLinkedMoment(
        arg1.feedItemId,
        ShareLinkTargetIdType.FeedItemId,
        bool1 and {
            commentId = arg1.commentId
        } or nil
    )
    RobloxAppEvents.ReloadPage:fire(AppPage.Moments)
end

return openEngagementToastTarget
