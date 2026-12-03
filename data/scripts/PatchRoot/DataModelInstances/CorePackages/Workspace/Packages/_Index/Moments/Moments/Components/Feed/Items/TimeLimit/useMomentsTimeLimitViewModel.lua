-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local Localization = require(MomentsParent.Localization)
local React = require(MomentsParent.React)
local RealtimeDelivery = require(MomentsParent.RealtimeDelivery)
local SignalsReact = require(MomentsParent.SignalsReact)

local GetMomentsUsageStore = require(Moments.Stores.GetMomentsUsageStore)
local logMomentsTimeLimitShown = require(Moments.Analytics.logMomentsTimeLimitShown)
local _MomentsTimeLimitView = require(script.Parent.MomentsTimeLimitView)

local useLocalization = Localization.Hooks.useLocalization

local tbl1 = {
    title = "Feature.Moments.Label.TimeLimitReachedTitle",
    description = "Feature.Moments.Description.TimeLimitReachedBody"
}

local tbl2 = {
    title = "Feature.Moments.Label.MomentsOffTitle",
    description = "Feature.Moments.Description.MomentsOffBody"
}

local function isLimitChange(arg1): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    local settingsChanged = if type(arg1) == "table" then arg1.SettingsChanged else nil
    return type(settingsChanged) == "table" and table.find(settingsChanged, "MomentsUsageLimit") ~= nil
end

local function useMomentsTimeLimitViewModel()
    local momentsUsageStore = GetMomentsUsageStore(false)
    local var1 = SignalsReact.useSignalState(momentsUsageStore.getLimitSeconds)
    local bool1 = var1 == 0
    local var2 = useLocalization(if bool1 then tbl2 else tbl1)

    React.useEffect(function()
        logMomentsTimeLimitShown(var1)
    end, { bool1 })

    RealtimeDelivery.useRealtimeNamespace("UserSettingsChanged", function(arg1)
        if isLimitChange(arg1) then
            momentsUsageStore.checkForMoreTime()
        end
    end, { momentsUsageStore })

    RealtimeDelivery.useRealtimeConnectionStateChanged("UserSettingsChanged", function(_, arg1)
        if arg1 then
            momentsUsageStore.checkForMoreTime()
        end
    end, { momentsUsageStore })

    return {
        title = var2.title,
        description = var2.description
    }
end

return useMomentsTimeLimitViewModel
