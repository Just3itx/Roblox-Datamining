-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:12:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GameTileParent = script:FindFirstAncestor("GameTile").Parent
local FetchGamePlayabilityAndProductInfo = require(GameTileParent.GameDetailRodux).FetchGamePlayabilityAndProductInfo
local RetrievalStatus = require(GameTileParent.Http).Enum.RetrievalStatus

local isVideoEligibleForPlayability = require(GameTileParent.VideoUtils).isVideoEligibleForPlayability

local useSelector = require(GameTileParent.RoactUtils).Hooks.RoactRodux.useSelector

local function useIsVideoEligible(arg1, bool1: boolean?)
    local var1 = useSelector(function(arg2)
        return FetchGamePlayabilityAndProductInfo.GetFetchingStatus(arg2, arg1)
    end)

    local var2 = useSelector(function(arg2)
        return arg2.PlayabilityStatus and arg2.PlayabilityStatus[arg1] or nil
    end)

    return isVideoEligibleForPlayability(var1 == RetrievalStatus.Done, var2, bool1)
end

return useIsVideoEligible
