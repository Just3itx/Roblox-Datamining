-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:52:11Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local LocalizationService = game:GetService("LocalizationService")

local CreatorCredit = require(BuildExperienceParent.DataHydration.CreatorCredit)
local NumberLocalization = require(BuildExperienceParent.Localization).NumberLocalization
local React = require(BuildExperienceParent.React)
local SignalsReact = require(BuildExperienceParent.SignalsReact)

local _CreatorCreditBalanceChipView = require(script.Parent.CreatorCreditBalanceChipView)
local useOpenBuyRobuxWebView = require(script.Parent.Parent.useOpenBuyRobuxWebView)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local GetBuildCreatorCreditRefreshStore = require(BuildExperience.Stores.GetBuildCreatorCreditRefreshStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function formatBalance(robuxBalance: number) -- Luacid: Inlined by compiler; 1 call site recovered
    return NumberLocalization.localize(string.format("%.0f", math.floor(robuxBalance)), LocalizationService.RobloxLocaleId)
end

local function useCreatorCreditBalanceChipViewModel()
    local creatorCreditStore = CreatorCredit.getCreatorCreditStore(false)
    local var1 = React.useMemo(function()
        return creatorCreditStore.getQuotaSummary()
    end, { creatorCreditStore })
    local var2 = SignalsReact.useSignalState(var1.data)
    local var3 = React.useCallback(function()
        if FFlagBuildExperienceModelPicker then
            GetBuildCreatorCreditRefreshStore(false).refresh()
            return
        end
        creatorCreditStore.refreshQuotaSummary():catch(function() end)
    end, { creatorCreditStore })
    local var4 = useOpenBuyRobuxWebView(var3)

    local var5 = if FFlagBuildExperienceAdsAndRobuxTelemetry then React.useCallback(function()
        sendBuildExperienceEvent(
            "BUY_ROBUX_CLICK",
            {},
            {
                context = "creator_credit_balance_chip",
                isInExperience = if game.GameId == 0 then "false" else "true"
            }
        )
        var4()
    end, { var4 }) else nil

    local tbl1 = {
        balanceText = if var2 == nil then nil else formatBalance(var2.robuxBalance),
        onActivated = 0
    }

    if not FFlagBuildExperienceAdsAndRobuxTelemetry or var5 == nil then
        var5 = var4
    end

    tbl1.onActivated = var5
    return tbl1
end

return useCreatorCreditBalanceChipViewModel
