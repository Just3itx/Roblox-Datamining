-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:41:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local LocalizationService = game:GetService("LocalizationService")

local CreatorCredit = require(BuildExperienceParent.DataHydration.CreatorCredit)
local CreatorAgentChat = require(BuildExperienceParent.DataHydration.CreatorAgentChat)
local DataHydration = require(BuildExperienceParent.DataHydration)
local FocusNavigationUtils = require(BuildExperienceParent.FocusNavigationUtils)
local Foundation = require(BuildExperienceParent.Foundation)
local InputHandlers = require(BuildExperienceParent.InputHandlers)
local NumberLocalization = require(BuildExperienceParent.Localization).NumberLocalization
local React = require(BuildExperienceParent.React)
local ReactFocusNavigation = require(BuildExperienceParent.ReactFocusNavigation)
local Responsive = require(BuildExperienceParent.Responsive)
local Signals = require(BuildExperienceParent.Signals)
local SignalsReact = require(BuildExperienceParent.SignalsReact)
local useLocalization = require(BuildExperienceParent.Localization).Hooks.useLocalization
local useOpenWebView = require(BuildExperienceParent.WebViewUtils).useOpenWebView

local FFlagEnablePaidAds = require(BuildExperience.Flags.FFlagEnablePaidAds)
local FFlagBuildAdsManagerUniverseUrl = require(BuildExperience.Flags.FFlagBuildAdsManagerUniverseUrl)
local FFlagBuildAdsFundedNotCreatedError = require(BuildExperienceParent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local getAdsManagerUrl = require(script.Parent.Parent.getAdsManagerUrl)
local adCampaignEligibilityUtils = require(script.Parent.Parent.adCampaignEligibilityUtils)
local adCampaignScheduleUtils = require(script.Parent.Parent.adCampaignScheduleUtils)
local CreateAdCampaignSheetConfig = require(script.Parent.CreateAdCampaignSheetConfig)
local _CreateAdCampaignSheetView = require(script.Parent.CreateAdCampaignSheetView)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useOpenBuyRobuxWebView = require(BuildExperience.Components.CreatorCreditSheet.useOpenBuyRobuxWebView)
local useOpenWebViewWithResumeRefresh = require(BuildExperience.utils.useOpenWebViewWithResumeRefresh)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local DataStatus = DataHydration.DataStatus
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local IconName = Foundation.Enums.IconName
local campaignEndMs = adCampaignScheduleUtils.campaignEndMs
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local useFocusRoot = FocusNavigationUtils.useFocusRoot

local signal = Signals.createSignal({ status = "succeeded" })

local tbl1 = {
    isDismissed = false,
    isRetryPending = false,
    isSheetHiddenAfterRetry = false,
    markRetrying = function() end,
    markDismissed = function() end
}

local eventMap = {
    [Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
    [Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function formatNumber(num1: number) -- Luacid: Inlined by compiler; 4 call sites recovered
    return NumberLocalization.localize(string.format("%.0f", math.floor(num1)), LocalizationService.RobloxLocaleId)
end

local function requireCampaignValue(num1: number?, str1: string): number? -- Luacid: unused: defined but never referenced
    if num1 == nil then
        error(`{str1} is required for the two-option ad campaign sheet`)
    end
    return num1
end

local function requireCampaignOffers(campaignOffers) -- Luacid: Inlined by compiler; 1 call site recovered
    if campaignOffers == nil or campaignOffers.feedback == nil and campaignOffers.plays == nil then
        error("campaignOffers is required for the two-option ad campaign sheet")
    end
    return campaignOffers
end

local function getCampaignOffer(bool1: boolean, str1: string?) -- Luacid: Inlined by compiler; 4 call sites recovered
    return if str1 == "feedback" then bool1.feedback elseif str1 == "plays" then bool1.plays else nil
end

local function toCampaignOption(arg1, title: string, runDates: string, description: string, priceText: string)
    local bool1 = arg1.fundingType == "free"
    local tbl3 = {
        value = arg1.campaignOption,
        title = title,
        runDates = runDates,
        description = description,
        priceText = 0,
        originalPriceText = 0
    }

    if not bool1 then
        priceText = formatNumber(arg1.priceRobux)
    end

    tbl3.priceText = priceText
    tbl3.originalPriceText = if bool1 then formatNumber(arg1.priceRobux) else nil
    return tbl3
end

local function useTwoOptionsControls(bool1: boolean, callback: (...any) -> (...any), callback2: (...any) -> (...any), bool2: boolean, bool3: boolean, bool4: boolean, callback3: (...any) -> (...any), arg1, str1: string, num1: number?, bool5: boolean, bool6: boolean, bool7: boolean, bool8: boolean, universeId: number?)
    local var1 = Responsive.usePreferredInput()
    local adCampaignCheckFunds = CreatorAgentChat.getCreatorAgentChatStore(false).adCampaignCheckFunds
    local defaultOffer = adCampaignEligibilityUtils.getDefaultOffer(bool2)
    local campaignOption = if arg1 ~= nil then arg1.campaignOption else defaultOffer.campaignOption
    local var2, var3 = React.useState(campaignOption)
    local var4 = React.useRef(nil)

    local var5, var6 = React.useState(nil)

    local var7 = SignalsReact.useSignalState(if var5 ~= nil then var5.state else signal)
    local var8 = React.useCallback(function(arg2)
        if arg2 == nil or arg2.fundingType ~= "paid" then
            var6(nil)
            return
        end
        var6(adCampaignCheckFunds({ campaignOption = arg2.campaignOption }))
    end, { adCampaignCheckFunds })
    React.useEffect(function()
        if var5 ~= nil then
            return function()
                var5.dispose()
            end
        end
    end, { var5 or false })

    React.useEffect(function()
        if not bool1 then
            if not bool4 then
                var3(campaignOption)
            end
            var6(nil)
            return
        end
        var3(function(arg2)
            if bool3 or bool4 then
                local bool9 = bool2

                if (if arg2 == "feedback" then getCampaignOffer(bool9, "feedback") elseif arg2 == "plays" then getCampaignOffer(bool9, "plays") else nil) ~= nil then
                    return arg2
                end
            end

            return campaignOption
        end)
    end, {
        bool1,
        bool3,
        bool4,
        campaignOption,
        bool2
    })

    local campaignOffer = if var2 == "feedback" then getCampaignOffer(bool2, "feedback") elseif var2 == "plays" then getCampaignOffer(bool2, "plays") else nil
    local isErrorForSelectedOption = bool4 and (var4.current == nil or var4.current == var2)
    React.useEffect(function()
        if bool1 and not (isErrorForSelectedOption or bool3) then
            var8(campaignOffer)
        end
    end, {
        bool1,
        bool3,
        isErrorForSelectedOption,
        campaignOffer,
        var8
    })
    local eventHandlers = React.useMemo(function()
        return {
            [FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(arg2)
                    callback()
                    arg2:cancel()
                end)
            }
        }
    end, { callback })
    local var10 = FFlagBuildAdsFundedNotCreatedError

    if var10 then
        if bool1 then
            if bool5 then
                bool6 = isErrorForSelectedOption or bool6
            end
        else
            bool6 = bool1
        end
    else
        bool6 = var10
    end

    local isSheetHidden = FFlagBuildAdsFundedNotCreatedError and (bool6 or bool7)
    local var12 = useFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        isAutoFocusRoot = true,
        isFocusable = bool1 and not isSheetHidden,
        shouldRestoreFocus = false,
        eventMap = eventMap,
        eventHandlers = eventHandlers
    })
    local defaultOptionRef, sheetRootRef = useDefaultFocusBehavior(var12)
    local onOptionChanged = React.useCallback(function(str2: string)
        if FFlagBuildAdsFundedNotCreatedError and bool8 then
            return
        end
        var3(str2)
    end, { bool8 })
    local result = var7.result
    local bool10 = not (campaignOffer == nil) and campaignOffer.fundingType == "paid"
    local isFundingCheckPending = not bool3 and not isErrorForSelectedOption and bool10 and (var5 == nil or var7.status == "pending")
    local bool12 = not bool3 and not isErrorForSelectedOption and bool10 and var7.status == "failed"
    local canFund = bool10 and var7.status == "succeeded" and result ~= nil and result.canFund
    local bool13 = not (bool3 or isErrorForSelectedOption)

    if bool13 then
        if bool10 then
            if var7.status == "succeeded" and result ~= nil then
                bool13 = not result.canFund
            else
                bool13 = false
            end
        else
            bool13 = bool10
        end
    end

    local var16 = React.useCallback(function()
        callback3()
        if bool1 and bool10 then
            var8(campaignOffer)
        end
    end, {
        bool1,
        bool10,
        campaignOffer,
        var8,
        callback3
    })

    local var17 = useOpenBuyRobuxWebView(var16)
    local var18

    if FFlagBuildAdsManagerUniverseUrl then
        local adsManagerUrl = getAdsManagerUrl.getAdsManagerUrl(num1)
        var18 = useOpenWebViewWithResumeRefresh(adsManagerUrl, str1, var16)
    else
        var18 = useOpenWebViewWithResumeRefresh(getAdsManagerUrl.getDefaultAdsManagerUrl(), str1, var16)
    end

    local var19 = if FFlagBuildExperienceAdsAndRobuxTelemetry then React.useCallback(function(arg2, context: string)
        local tbl3 = { context = context }
        if var2 ~= nil then
            tbl3.campaignOption = var2
        end
        sendBuildExperienceEvent(arg2, { universeId = universeId }, tbl3)
    end, { var2, universeId }) else nil

    local var20 = if FFlagBuildExperienceAdsAndRobuxTelemetry then React.useCallback(function()
        if var19 ~= nil then
            var19("BUY_ROBUX_CLICK", "ad_campaign_balance")
        end
        var17()
    end, { var19, var17 }) else nil

    local var21 = if FFlagBuildExperienceAdsAndRobuxTelemetry then React.useCallback(function()
        if var19 ~= nil then
            var19("ADS_MANAGER_OPEN_CLICK", "ad_credits_callout")
        end
        var18()
    end, { var19, var18 }) else nil

    local useCallback = React.useCallback
    local function func1()
        if bool13 then
            if FFlagBuildExperienceAdsAndRobuxTelemetry and var19 ~= nil then
                var19("BUY_ROBUX_CLICK", "ad_campaign_primary")
            end
            var17()
            return
        end

        if bool12 then
            var8(campaignOffer)
            return
        end

        if bool10 and not isErrorForSelectedOption and not canFund or campaignOffer == nil then
            return
        end

        var4.current = campaignOffer.campaignOption
        callback2({ paymentType = campaignOffer.fundingType, campaignOption = campaignOffer.campaignOption })
    end

    local var22 = if FFlagBuildExperienceAdsAndRobuxTelemetry then var19 else nil
    local onCreate = useCallback(
        func1,
        {
            callback2,
            campaignOffer,
            bool13,
            var17,
            bool10,
            isErrorForSelectedOption,
            canFund,
            bool12,
            var8,
            var22
        }
    )

    local tbl3 = {
        sheetRootRef = sheetRootRef,
        defaultOptionRef = defaultOptionRef,
        selectedOption = var2,
        showCloseButton = var1 ~= Responsive.Input.Directional,
        isFundingCheckPending = isFundingCheckPending,
        isPrimaryActionDisabled = campaignOffer == nil or not isErrorForSelectedOption and bool10 and not canFund and not (bool13 or bool12),
        shouldBuyRobux = bool13,
        showAdCreditsCallout = not bool3 and canFund and result.fundingSource == "ad_credit",
        isErrorForSelectedOption = isErrorForSelectedOption,
        isFundedErrorDialogOpen = bool6,
        isSheetHidden = isSheetHidden,
        onOptionChanged = onOptionChanged,
        onOpenBuyRobux = 0,
        onOpenAdsManager = 0,
        onCreate = 0
    }

    if not FFlagBuildExperienceAdsAndRobuxTelemetry or var20 == nil then
        var20 = var17
    end

    tbl3.onOpenBuyRobux = var20

    if not FFlagBuildExperienceAdsAndRobuxTelemetry or var21 == nil then
        var21 = var18
    end

    tbl3.onOpenAdsManager = var21

    tbl3.onCreate = onCreate
    return tbl3
end

local function useFundedErrorDialogFlow(wasOpen: boolean, wasCreatePending: boolean, bool1: boolean)
    local var1, var2 = React.useState({
        wasCreatePending = wasCreatePending,
        wasOpen = wasOpen,
        isDismissed = false,
        isRetrying = false,
        isHiddenAfterRetry = false
    })

    local tbl3 = var1

    if var1.wasCreatePending ~= wasCreatePending or var1.wasOpen ~= wasOpen then
        local var3 = var1.wasCreatePending and not wasCreatePending
        tbl3 = {
            wasCreatePending = wasCreatePending,
            wasOpen = wasOpen,
            isDismissed = var1.isDismissed and not var3,
            isRetrying = var1.isRetrying and not var3,
            isHiddenAfterRetry = wasOpen and (var1.isHiddenAfterRetry or var3 and var1.isRetrying and not bool1)
        }
        var2(tbl3)
    end
    return {
        isDismissed = tbl3.isDismissed,
        isRetryPending = wasCreatePending and tbl3.isRetrying,
        isSheetHiddenAfterRetry = tbl3.isHiddenAfterRetry and not wasCreatePending and not bool1,
        markRetrying = function()
            local var3 = table.clone(tbl3)
            var3.isRetrying = true
            var2(var3)
        end,
        markDismissed = function()
            local var3 = table.clone(tbl3)
            var3.isDismissed = true
            var3.isRetrying = false
            var2(var3)
        end
    }
end

local function useCloseWhileSheetShown(current: boolean, callback: (...any) -> (...any))
    local var1 = React.useRef(current)

    var1.current = current
    return React.useCallback(function()
        if var1.current then
            return
        end
        callback()
    end, { callback })
end

local function useCreateAdCampaignSheetViewModel(tbl3)
    local creatorCreditStore = CreatorCredit.getCreatorCreditStore(false)
    local var1 = React.useMemo(function()
        return creatorCreditStore.getQuotaSummary()
    end, { creatorCreditStore })
    local var2 = SignalsReact.useSignalState(var1.data)
    local var3 = SignalsReact.useSignalState(var1.status)

    local var4 = useOpenWebView()
    local var5 = FFlagEnablePaidAds
    local var6 = if var5 then requireCampaignOffers(tbl3.campaignOffers) else nil
    local feedback = if var6 == nil then nil else var6.feedback
    local plays = if var6 == nil then nil else var6.plays
    local durationDays = if var5 and feedback ~= nil then feedback.durationDays else tbl3.campaignDurationDays or CreateAdCampaignSheetConfig.DEFAULT_CAMPAIGN_DURATION_DAYS
    local var8 = if var5 and feedback ~= nil then feedback.priceRobux else tbl3.estimatedPriceRobux or CreateAdCampaignSheetConfig.DEFAULT_ESTIMATED_PRICE_ROBUX
    local runStartTimeMs

    if var5 then
        runStartTimeMs = tbl3.runStartTimeMs

        if runStartTimeMs == nil then
            error("runStartTimeMs is required for the two-option ad campaign sheet")
        end
    else
        runStartTimeMs = tbl3.runStartTimeMs or CreateAdCampaignSheetConfig.DEFAULT_RUN_START_TIME_MS
    end

    local var9 = if var5 then campaignEndMs(runStartTimeMs, durationDays) elseif tbl3.runEndTimeMs ~= nil then tbl3.runEndTimeMs else CreateAdCampaignSheetConfig.DEFAULT_RUN_END_TIME_MS
    local var10 = if tbl3.useLocalRunDates == true then LocalizationStrings.formatAdCampaignSheetLocalDate else LocalizationStrings.formatAdCampaignSheetDate
    local startDate = var10(runStartTimeMs)
    local endDate = var10(var9)
    local title = if var5 then LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_TITLE else LocalizationStrings.AD_CAMPAIGN_SHEET_TITLE
    local moderationNotice = if var5 then LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_MODERATION_NOTICE else LocalizationStrings.AD_CAMPAIGN_SHEET_MODERATION_NOTICE
    local tbl4 = {
        title = title,
        description = {
            LocalizationStrings.AD_CAMPAIGN_SHEET_DESCRIPTION,
            durationDays = durationDays
        },
        campaignTitle = {
            LocalizationStrings.AD_CAMPAIGN_SHEET_CAMPAIGN_TITLE,
            durationDays = durationDays
        },
        runDates = {
            LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
            startDate = startDate,
            endDate = endDate
        },
        free = LocalizationStrings.AD_CAMPAIGN_SHEET_FREE,
        earnedRobuxDisclaimer = LocalizationStrings.AD_CAMPAIGN_SHEET_EARNED_ROBUX_DISCLAIMER,
        includedTitle = LocalizationStrings.AD_CAMPAIGN_SHEET_INCLUDED_TITLE,
        maximizePlays = LocalizationStrings.AD_CAMPAIGN_SHEET_MAXIMIZE_PLAYS,
        targetPlayers = LocalizationStrings.AD_CAMPAIGN_SHEET_TARGET_PLAYERS,
        performanceReport = LocalizationStrings.AD_CAMPAIGN_SHEET_PERFORMANCE_REPORT,
        legal = {
            LocalizationStrings.AD_CAMPAIGN_SHEET_LEGAL,
            advertisingTermsStart = CreateAdCampaignSheetConfig.ADVERTISING_TERMS_START_MARKER,
            advertisingTermsEnd = CreateAdCampaignSheetConfig.ADVERTISING_TERMS_END_MARKER,
            advertisingStandardsStart = CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_START_MARKER,
            advertisingStandardsEnd = CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_END_MARKER
        },
        create = LocalizationStrings.AD_CAMPAIGN_SHEET_CREATE,
        moderationNotice = moderationNotice,
        createError = LocalizationStrings.AD_CAMPAIGN_SHEET_CREATE_ERROR
    }
    if var5 then
        tbl4.forbiddenError = LocalizationStrings.AD_CAMPAIGN_SHEET_FORBIDDEN_ERROR
        tbl4.insufficientFundsError = LocalizationStrings.AD_CAMPAIGN_SHEET_INSUFFICIENT_FUNDS_ERROR
        tbl4.internalError = LocalizationStrings.AD_CAMPAIGN_SHEET_INTERNAL_ERROR
        tbl4.missingThumbnailError = LocalizationStrings.AD_CAMPAIGN_SHEET_MISSING_THUMBNAIL_ERROR
        tbl4.introduction = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_INTRODUCTION
        tbl4.startCampaignTitle = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_CAMPAIGN_PICKER_TITLE
        if feedback ~= nil then
            tbl4.feedbackOptionTitle = {
                LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_OPTION_TITLE,
                durationDays = feedback.durationDays
            }
            tbl4.feedbackRunDates = {
                LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
                startDate = startDate,
                endDate = var10(campaignEndMs(runStartTimeMs, feedback.durationDays))
            }
            tbl4.feedbackDescription = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_SHORT_DESCRIPTION
        end
        if plays ~= nil then
            tbl4.playsOptionTitle = {
                LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_OPTION_TITLE,
                durationDays = plays.durationDays
            }
            tbl4.playsRunDates = {
                LocalizationStrings.AD_CAMPAIGN_SHEET_RUN_DATES,
                startDate = startDate,
                endDate = var10(campaignEndMs(runStartTimeMs, plays.durationDays))
            }
            tbl4.playsDescription = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_LONG_DESCRIPTION
        end
        tbl4.buyRobux = LocalizationStrings.CREATOR_CREDIT_BUY_ROBUX_BUTTON
        tbl4.adCreditsTitle = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_AD_CREDITS_TITLE
        tbl4.adCreditsAction = LocalizationStrings.TWO_OPTIONS_AD_CAMPAIGN_SHEET_AD_CREDITS_ACTION
        tbl4.adsManager = LocalizationStrings.ADS_STATS_ADS_MANAGER
        if FFlagBuildAdsFundedNotCreatedError then
            tbl4.fundedNotCreatedTitle = LocalizationStrings.AD_CAMPAIGN_SHEET_FUNDED_NOT_CREATED_TITLE
            tbl4.fundedNotCreatedDescription = LocalizationStrings.AD_CAMPAIGN_SHEET_FUNDED_NOT_CREATED_DESCRIPTION
            tbl4.retry = LocalizationStrings.AD_CAMPAIGN_SHEET_RETRY
        end
    end
    local var15 = useLocalization(tbl4)

    local bool1 = tbl3.waitForCreateResult == true
    local bool2 = bool1 and tbl3.isCreatePending == true
    local hasCreateError = bool1 and tbl3.hasCreateError == true

    local var16 = FFlagBuildAdsFundedNotCreatedError and var5 and tbl3.createErrorKind == "funded_not_created"
    local tbl5 = tbl1
    if FFlagBuildAdsFundedNotCreatedError then
        tbl5 = useFundedErrorDialogFlow(tbl3.isOpen, bool2, hasCreateError)
    end
    local createError = var15.createError
    if var5 and hasCreateError then
        local createErrorKind = tbl3.createErrorKind
        if createErrorKind == "payment_required" then
            createError = var15.insufficientFundsError
        elseif createErrorKind == "ineligible" then
            createError = var15.forbiddenError
        elseif createErrorKind == "missing_thumbnail" then
            createError = var15.missingThumbnailError
        else
            createError = var15.internalError
        end
    end

    if var16 then
        createError = var15.fundedNotCreatedDescription
    end
    local var17 = var16 and not tbl5.isDismissed

    local var18 = var16 and hasCreateError

    local onClose = React.useCallback(function()
        if bool2 then
            return
        end
        tbl3.onClose()
    end, { tbl3.onClose, bool2 })

    local onCreate = React.useCallback(function(arg1)
        tbl3.onCreate(arg1)
        if not bool1 then
            onClose()
        end
    end, { tbl3.onCreate, onClose, bool1 })
    local onAdvertisingTerms = React.useCallback(function(str1: string)
        var4(CreateAdCampaignSheetConfig.ADVERTISING_TERMS_URL, str1)
    end, { var4 })
    local onAdvertisingStandards = React.useCallback(function(str1: string)
        var4(CreateAdCampaignSheetConfig.ADVERTISING_STANDARDS_URL, str1)
    end, { var4 })

    local var23

    if FFlagEnablePaidAds then
        local var24 = React.useCallback(function()
            creatorCreditStore.refreshQuotaSummary():catch(function() end)
        end, { creatorCreditStore })

        local func1 = useTwoOptionsControls
        local isOpen = tbl3.isOpen

        local attemptedOption = tbl3.attemptedOption
        local adsManager = var15.adsManager
        local universeId = if FFlagBuildAdsManagerUniverseUrl then tbl3.universeId else nil
        local isRetryPending = tbl5.isRetryPending
        local isSheetHiddenAfterRetry = tbl5.isSheetHiddenAfterRetry
        local universeId2 = if FFlagBuildExperienceAdsAndRobuxTelemetry then tbl3.universeId else nil
        var23 = func1(
            isOpen,
            onClose,
            onCreate,
            var6,
            bool2,
            hasCreateError,
            var24,
            attemptedOption,
            adsManager,
            universeId,
            var17,
            isRetryPending,
            isSheetHiddenAfterRetry,
            var18,
            universeId2
        )
    else
        var23 = nil
    end

    local var24 = if FFlagBuildAdsFundedNotCreatedError then useCloseWhileSheetShown(not (var23 == nil) and var23.isSheetHidden, onClose) else onClose
    local var25, str1

    if var2 ~= nil then
        var25 = formatNumber(var2.robuxBalance)
        str1 = "ready"
    elseif var3 == DataStatus.Failed then
        var25 = CreateAdCampaignSheetConfig.BALANCE_UNAVAILABLE
        str1 = "failed"
    else
        var25 = CreateAdCampaignSheetConfig.BALANCE_LOADING
        str1 = "loading"
    end

    if not var5 then
        return {
            variant = "freeOptionOnly",
            isOpen = tbl3.isOpen,
            title = var15.title,
            description = var15.description,
            campaignTitle = var15.campaignTitle,
            estimatedPriceText = formatNumber(var8),
            freeText = var15.free,
            earnedRobuxDisclaimer = var15.earnedRobuxDisclaimer,
            includedTitle = var15.includedTitle,
            benefits = {
                {
                    icon = IconName.Calendar,
                    text = var15.runDates
                },
                {
                    icon = IconName.CirclePlay,
                    text = var15.maximizePlays
                },
                {
                    icon = IconName.ThreePeople,
                    text = var15.targetPlayers
                },
                {
                    icon = IconName.ChartScatterPlot,
                    text = var15.performanceReport
                }
            },
            legalText = var15.legal,
            createText = var15.create,
            moderationNotice = var15.moderationNotice,
            balanceState = str1,
            balanceText = var25,
            isCreatePending = bool2,
            hasCreateError = hasCreateError,
            createErrorText = createError,
            onClose = onClose,
            onCreate = onCreate,
            onAdvertisingTerms = onAdvertisingTerms,
            onAdvertisingStandards = onAdvertisingStandards
        }
    end

    local tbl6 = {
        variant = "twoOptions",
        isOpen = tbl3.isOpen and not var23.isSheetHidden,
        sheetRootRef = var23.sheetRootRef,
        title = var15.title,
        description = var15.introduction,
        startCampaignTitle = var15.startCampaignTitle,
        selectedOption = var23.selectedOption,
        defaultOptionRef = var23.defaultOptionRef,
        feedbackOption = if feedback == nil then nil else toCampaignOption(feedback, var15.feedbackOptionTitle, var15.feedbackRunDates, var15.feedbackDescription, var15.free),
        playsOption = if plays == nil then nil else toCampaignOption(plays, var15.playsOptionTitle, var15.playsRunDates, var15.playsDescription, var15.free),
        legalText = var15.legal,
        createText = if var23.shouldBuyRobux then var15.buyRobux else var15.create,
        moderationNotice = var15.moderationNotice,
        isCreatePending = bool2,
        isFundingCheckPending = var23.isFundingCheckPending,
        isCreateDisabled = var23.isPrimaryActionDisabled,
        showAdCreditsCallout = var23.showAdCreditsCallout,
        adCreditsTitle = var15.adCreditsTitle,
        adCreditsAction = var15.adCreditsAction,
        hasCreateError = var23.isErrorForSelectedOption and not var17,
        createErrorText = createError,
        fundedErrorDialog = var23.isFundedErrorDialogOpen
            and {
                title = var15.fundedNotCreatedTitle,
                description = var15.fundedNotCreatedDescription,
                retryText = var15.retry,
                isRetryPending = bool2,
                onRetry = function()
                    tbl5.markRetrying()
                    var23.onCreate()
                end,
                onDismiss = function()
                    if bool2 then
                        return
                    end
                    tbl5.markDismissed()
                    onClose()
                end
            }
            or nil
    }

    if not FFlagBuildAdsFundedNotCreatedError then
        var18 = nil
    end

    tbl6.isOptionLocked = var18
    tbl6.balanceState = str1
    tbl6.balanceText = var25
    tbl6.showCloseButton = var23.showCloseButton
    tbl6.onOptionChanged = var23.onOptionChanged
    tbl6.onOpenBuyRobux = var23.onOpenBuyRobux
    tbl6.onOpenAdsManager = var23.onOpenAdsManager
    tbl6.onClose = var24
    tbl6.onCreate = var23.onCreate
    tbl6.onAdvertisingTerms = onAdvertisingTerms
    tbl6.onAdvertisingStandards = onAdvertisingStandards
    return tbl6
end

return useCreateAdCampaignSheetViewModel
