-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:21:41Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local scriptParentParentParent = scriptParentParent.Parent

local _MomentsEligibility = require(scriptParentParent.installReducer.MomentsEligibility)

local FFlagCapturesCarouselMomentsButton = require(scriptParentParent.Flags.FFlagCapturesCarouselMomentsButton)

local GetMomentsCapabilities = require(scriptParentParentParent.MomentsCommon).Stores.GetMomentsCapabilities

local engineFeature = game:GetEngineFeature("CaptureServiceEnableXExperiencePostingApis")

local function isEligibleForMoments(arg1, num1: number?): boolean
    if not engineFeature then
        return false
    end

    if not GetMomentsCapabilities(false).getCanCreateMoments(false) then
        return false
    end

    local num2 = FFlagCapturesCarouselMomentsButton and num1 or game.GameId
    return arg1.byUniverseId[num2] == true
end

return isEligibleForMoments
