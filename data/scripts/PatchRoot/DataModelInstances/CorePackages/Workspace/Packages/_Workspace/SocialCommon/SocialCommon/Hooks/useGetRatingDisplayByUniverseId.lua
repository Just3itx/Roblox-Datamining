-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:01:32Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialCommonParent = script:FindFirstAncestor("SocialCommon").Parent

local React = require(SocialCommonParent.React)
local Signals = require(SocialCommonParent.Signals)
local SignalsReact = require(SocialCommonParent.SignalsReact)
local _DataHydrationTypes = require(SocialCommonParent.DataHydration.DataHydrationTypes)
local ExperienceGuidelines = require(SocialCommonParent.DataHydration.ExperienceGuidelines)

local FFlagExperienceGuidelinesRatingDisplayStore = require(SocialCommonParent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)

local tbl1 = {
    data = Signals.createSignal(nil),
    status = Signals.createSignal("Ready")
}

local function useGetRatingDisplayByUniverseId(arg1)
    local var1 = if arg1 == nil then nil else tonumber(arg1)

    local var2 = React.useMemo(function()
        if not FFlagExperienceGuidelinesRatingDisplayStore or var1 == nil then
            return tbl1
        end
        return ExperienceGuidelines.getExperienceGuidelinesStore().getAndFetchRatingDisplay(var1)
    end, { var1 })

    local var3 = SignalsReact.useSignalState(var2.data)
    local var4 = SignalsReact.useSignalState(var2.status)

    return if var3 then var3.displayRating else nil, var4
end

return useGetRatingDisplayByUniverseId
