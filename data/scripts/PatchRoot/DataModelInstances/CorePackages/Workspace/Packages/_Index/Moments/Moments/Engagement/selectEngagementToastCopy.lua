-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:01:32Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MomentsParent = script:FindFirstAncestor("Moments").Parent

local _MomentsTypes = require(MomentsParent.MomentsTypes)

local function selectDigestCopy(arg1, func1: (...any) -> (...any))
    local counts = arg1.counts
    if arg1.category == "commenter" then
        return {
            titleKey = "Feature.Moments.Title.EngagementLikedCommentsDigest",
            textKey = "Feature.Moments.Description.EngagementLikedCommentsDigest",
            args = {
                likedComments = func1(counts.likedComments or 0)
            }
        }
    elseif arg1.category ~= "creator" then
        return nil
    else
        local comments = counts.comments or 0
        local milestone = counts.milestone or 0
        local bool1 = milestone > 1
        local args = {
            comments = func1(comments),
            milestone = func1(milestone)
        }

        if (counts.moments or 1) <= 1 then
            local str1 = "Feature.Moments.Description.EngagementMomentDigest"
            if comments == 1 then
                str1 = if bool1 then "Feature.Moments.Description.EngagementOneCommentDigest" else "Feature.Moments.Description.EngagementOneCommentFirstReactionDigest"
            elseif not bool1 then
                str1 = "Feature.Moments.Description.EngagementMomentFirstReactionDigest"
            end

            return {
                titleKey = "Feature.Moments.Title.EngagementMomentDigest",
                textKey = str1,
                args = args
            }
        end
        local str1 = "Feature.Moments.Description.EngagementMomentsDigest"

        if comments == 0 or comments == 1 and not bool1 then
            str1 = "Feature.Moments.Description.EngagementMomentsReactionsDigest"
        elseif comments == 1 then
            str1 = "Feature.Moments.Description.EngagementOneCommentDigest"
        elseif not bool1 then
            str1 = "Feature.Moments.Description.EngagementMomentsCommentsDigest"
        end

        return {
            titleKey = "Feature.Moments.Title.EngagementMomentsDigest",
            textKey = str1,
            args = args
        }
    end
end

local function selectEngagementToastCopy(arg1, name: string?, func1: (...any) -> (...any))
    if arg1.kind == "comments" then
        if name == nil then
            return nil
        end
        local commenters = arg1.counts.commenters or 1

        if commenters <= 1 then
            return {
                titleKey = "Feature.Moments.Title.EngagementNewComment",
                textKey = "Feature.Moments.Description.EngagementNewComment",
                args = { name = name }
            }
        end

        if commenters == 2 then
            return {
                titleKey = "Feature.Moments.Title.EngagementNewComments",
                textKey = "Feature.Moments.Description.EngagementNewCommentsOneOther",
                args = { name = name }
            }
        end

        return {
            titleKey = "Feature.Moments.Title.EngagementNewComments",
            textKey = "Feature.Moments.Description.EngagementNewComments",
            args = {
                name = name,
                count = func1(commenters - 1)
            }
        }
    elseif arg1.kind == "reactionMilestone" then
        local milestone = arg1.counts.milestone or 1
        return if milestone <= 1 then {
            titleKey = "Feature.Moments.Title.EngagementFirstReaction",
            textKey = "Feature.Moments.Description.EngagementFirstReaction",
            args = {}
        } else {
            titleKey = "Feature.Moments.Title.EngagementReactionMilestone",
            textKey = "Feature.Moments.Description.EngagementReactionMilestone",
            args = {
                count = func1(milestone)
            }
        }
    elseif arg1.kind == "likes" then
        return {
            titleKey = "Feature.Moments.Title.EngagementFirstLike",
            textKey = "Feature.Moments.Description.EngagementFirstLike",
            args = {}
        }
    elseif arg1.kind == "rollup" then
        return (selectDigestCopy(arg1, func1))
    else
        return nil
    end
end
return selectEngagementToastCopy
