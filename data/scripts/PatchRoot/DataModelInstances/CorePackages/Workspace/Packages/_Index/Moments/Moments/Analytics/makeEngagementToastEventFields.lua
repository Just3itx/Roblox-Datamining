-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:42:08Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MomentsParent = script:FindFirstAncestor("Moments").Parent

local _MomentsCommon = require(MomentsParent.MomentsCommon)
local _MomentsTypes = require(MomentsParent.MomentsTypes)

local function getDigestVariant(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    if arg1.kind ~= "rollup" then
        return nil
    end

    if arg1.category == "commenter" then
        return "commenterLikedComments"
    elseif arg1.category == "creator" then
        if (arg1.counts.moments or 1) <= 1 then
            return "creatorMoment"
        end

        return "creatorMoments"
    end

    return nil
end

local function makeEngagementToastEventFields(arg1, trigger)
    local var1 = arg1.counts.commenters or #arg1.actorUserIds
    local digestVariant = getDigestVariant(arg1)
    local tbl1 = {
        kind = arg1.kind,
        feedItemId = if arg1.feedItemId == "" then nil else arg1.feedItemId,
        commentId = arg1.commentId,
        actorCount = tostring(var1),
        trigger = 0,
        digestVariant = 0
    }

    if trigger == nil then
        trigger = nil
    end

    tbl1.trigger = trigger
    if digestVariant == nil then
        digestVariant = nil
    end

    tbl1.digestVariant = digestVariant
    return tbl1
end

return makeEngagementToastEventFields
