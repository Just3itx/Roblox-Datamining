-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:30Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydration = script:FindFirstAncestor("DataHydration")
local DataHydrationParent = DataHydration.Parent

local _Signals = require(DataHydrationParent.Signals)

local _GamePassVoteStoreTypes = require(script.Parent.GamePassVoteStoreTypes)
local VotesUtils = require(DataHydration.Game.Votes.VotesUtils)

return {
    calculateDerivedField = function(str1: string, arg1, _)
        if arg1 == nil then
            return nil
        elseif str1 == "total_up_votes" then
            return arg1.totalUpVotes
        elseif str1 == "total_down_votes" then
            return arg1.totalDownVotes
        elseif str1 == "user_vote" then
            return arg1.userVote
        elseif str1 == "rating_text" then
            return VotesUtils.getRatingDisplayText({
                upVotes = arg1.totalUpVotes,
                downVotes = arg1.totalDownVotes,
                rating = VotesUtils.calculateRating(arg1.totalUpVotes, arg1.totalDownVotes)
            })
        end
        return nil
    end
}
