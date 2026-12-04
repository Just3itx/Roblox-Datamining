-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:31:32Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxSubscriptionPurchaseAppParent = RobloxSubscriptionPurchaseApp.Parent

local Foundation = require(RobloxSubscriptionPurchaseAppParent.Foundation)
local React = require(RobloxSubscriptionPurchaseAppParent.React)
local SignalsReact = require(RobloxSubscriptionPurchaseAppParent.SignalsReact)
local FoundationCloudAssets = require(RobloxSubscriptionPurchaseAppParent.FoundationCloudAssets)
local View = Foundation.View
local Sheet = Foundation.Sheet
local Button = Foundation.Button
local Loading = Foundation.Loading
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local FillBehavior = Foundation.Enums.FillBehavior
local ButtonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens
local _types = require(RobloxSubscriptionPurchaseApp.types)
local FeatureRow = require(script.Parent.FeatureRow)
local PlusHeroContent = require(script.Parent.PlusHeroContent)
local LegalDisclosure = require(script.Parent.LegalDisclosure)
local usePlaceholderLocalization = require(RobloxSubscriptionPurchaseApp.Hooks.usePlaceholderLocalization)
local useCampaignStringsLoading = require(RobloxSubscriptionPurchaseApp.Hooks.useCampaignStringsLoading)
local CampaignLocalizations = require(RobloxSubscriptionPurchaseApp.Store.CampaignLocalizations)
local transitionToError = require(RobloxSubscriptionPurchaseApp.Actions.transitionToError)
local ErrorReason = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local logRobloxSubscriptionUpsellCounter = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local RobloxSubscriptionUpsellTelemetry = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local FFlagClaimSheetWaitForCampaignStrings = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetWaitForCampaignStrings)
local FIntClaimSheetCopyWaitSeconds = require(RobloxSubscriptionPurchaseApp.Flags.FIntClaimSheetCopyWaitSeconds)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagOnboardingSheetLayout = require(RobloxSubscriptionPurchaseAppParent.SharedFlags).FFlagOnboardingSheetLayout

if FFlagTTOnboardingSheet then
    FoundationCloudAssets.preloadAsset("pictograms/gift")
    FoundationCloudAssets.preloadAsset("pictograms/plus")
end

local tbl1 = {
    title = "Feature.RobloxSubscription.Heading.TTGrant",
    description = "Feature.RobloxSubscription.Description.TTGrant",
    ctaText = "Feature.RobloxSubscription.Action.TTClaim",
    benefitCustomize = "Feature.RobloxSubscription.Label.TTBenefitCustomize",
    benefitDiscount = "Feature.RobloxSubscription.Label.TTBenefitDiscount",
    benefitPrivateServer = "Feature.RobloxSubscription.Label.TTBenefitPrivateServer",
    benefitRobux = "Feature.RobloxSubscription.Label.TTBenefitRobux"
}

local function getCampaignCopy(tbl2, bool1: boolean)
    local campaignCopy = ({})
    for value, value2 in tbl1 do
        local var1 = tbl2[value2]
        campaignCopy[value] = if bool1 or type(var1) ~= "string" then "" else var1
    end
    return campaignCopy
end

local function getRequiredCampaignStrings(purchaseUiOptions)
    local tbl2 = {
        title = purchaseUiOptions.title,
        description = purchaseUiOptions.description,
        ctaText = purchaseUiOptions.ctaText
    }
    local requiredCampaignStrings = ({})
    for value, value2 in tbl1 do
        if tbl2[value] == nil then
            requiredCampaignStrings[value] = value2
        end
    end
    return requiredCampaignStrings
end

local tbl2 = {
    {
        iconName = IconName.PaintBrush,
        stringName = "benefitCustomize"
    },
    {
        iconName = IconName.Tag,
        stringName = "benefitDiscount"
    },
    {
        iconName = IconName.Controller,
        stringName = "benefitPrivateServer"
    },
    {
        iconName = IconName.Robux,
        stringName = "benefitRobux"
    }
}

local function useTTSheetSlots(tbl3)
    local tbl4

    if FFlagOnboardingSheetLayout then
        local var1 = useTokens()
        local uDim = UDim.new(0, var1.Padding.Medium - var1.Margin.Small)
        tbl4 = {
            top = UDim.new(0, var1.Padding.Medium - var1.Padding.Small - var1.Margin.Small),
            bottom = uDim,
            left = uDim,
            right = uDim
        }
    else
        tbl4 = nil
    end

    local var1 = SignalsReact.useSignalState(CampaignLocalizations.getCampaignLocalizations)
    local purchaseUiOptions = tbl3.purchaseUIOptions

    local bool1 = false
    local isMissing = false
    local bool2 = false
    local onButtonMounted

    if FFlagClaimSheetWaitForCampaignStrings then
        local var2 = useCampaignStringsLoading(var1, getRequiredCampaignStrings(purchaseUiOptions), FIntClaimSheetCopyWaitSeconds)

        bool1 = var2.isLoading
        isMissing = var2.isMissing

        local var3, var4 = React.useState(false)
        bool2 = var3
        local var5 = var4
        local onButtonMounted2 = tbl3.onButtonMounted
        onButtonMounted = React.useCallback(function(arg1)
            var5(arg1 ~= nil)
            onButtonMounted2(arg1)
        end, { onButtonMounted2 })
    else
        onButtonMounted = nil
    end

    local var2 = if FFlagClaimSheetWaitForCampaignStrings then getCampaignCopy(var1, bool1) else usePlaceholderLocalization(tbl1)
    local featureRobloxSubscriptionDisclosureTtClaimTerms = var1["Feature.RobloxSubscription.Disclosure.TTClaimTerms"]
    local title = purchaseUiOptions.title or var2.title
    local description = purchaseUiOptions.description or var2.description

    local ctaText = purchaseUiOptions.ctaText or var2.ctaText

    local var3 = FFlagClaimSheetWaitForCampaignStrings and ctaText == ""
    if FFlagClaimSheetWaitForCampaignStrings then
        React.useEffect(function()
            if not isMissing or not bool2 then
                return
            end

            logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionTTSheetCopyMissingCounter)

            if var3 then
                transitionToError(ErrorReason.GenericError, "useTTSheetSlots")
            end
        end, { isMissing, bool2, var3 })
    end

    local tbl5 = ({})
    for layoutOrder, value2 in tbl2 do
        if FFlagClaimSheetWaitForCampaignStrings and var2[value2.stringName] == "" then
            continue
        end

        local str1 = `Benefit{layoutOrder}`
        tbl5[str1] = React.createElement(
            FeatureRow,
            {
                layoutOrder = layoutOrder,
                iconName = value2.iconName,
                text = var2[value2.stringName]
            }
        )
    end
    local pictogramsGift = FoundationCloudAssets.Assets["pictograms/gift"]
    local pictogramsPlus = FoundationCloudAssets.Assets["pictograms/plus"]

    local createElement = React.createElement
    local var4 = View
    local tbl6 = {
        LayoutOrder = 1,
        tag = {
            ["row wrap align-x-center gap-small size-full-0 auto-xy"] = FFlagOnboardingSheetLayout,
            ["row wrap align-x-center gap-medium size-full-0 auto-xy"] = not FFlagOnboardingSheetLayout
        }
    }
    local tbl7 = { Claim = 0, LegalDisclosure = 0 }
    local createElement2 = React.createElement
    local var5 = Button
    local tbl8 = {
        LayoutOrder = 1,
        ref = 0,
        text = 0,
        onActivated = 0,
        isLoading = 0,
        isDisabled = 0,
        fillBehavior = 0,
        variant = 0,
        testId = "BlackbirdSheet--tt-claim"
    }
    if not FFlagClaimSheetWaitForCampaignStrings then
        onButtonMounted = tbl3.onButtonMounted
    end

    tbl8.ref = onButtonMounted
    tbl8.text = ctaText
    tbl8.onActivated = tbl3.onActivated
    tbl8.isLoading = tbl3.isLoading or FFlagClaimSheetWaitForCampaignStrings and bool1
    tbl8.isDisabled = if FFlagClaimSheetWaitForCampaignStrings and var3 then not bool1 or nil else nil

    tbl8.fillBehavior = FillBehavior.Fill
    tbl8.variant = ButtonVariant.Emphasis
    tbl7.Claim = createElement2(var5, tbl8)

    tbl7.LegalDisclosure = if featureRobloxSubscriptionDisclosureTtClaimTerms
        and featureRobloxSubscriptionDisclosureTtClaimTerms ~= ""
        and not (FFlagClaimSheetWaitForCampaignStrings and var3) then React.createElement(
        LegalDisclosure,
        {
            layoutOrder = 2,
            ctaText = ctaText,
            textTemplate = featureRobloxSubscriptionDisclosureTtClaimTerms
        }
    ) else nil
    local element = createElement(var4, tbl6, tbl7)

    local tbl9 = {
        Header = if FFlagOnboardingSheetLayout then nil else React.createElement(Sheet.Header, { hasCloseAffordance = true }),
        FullBleed = 0,
        Content = 0,
        Actions = 0
    }
    local element2

    if FFlagOnboardingSheetLayout then
        element2 = React.createElement(Sheet.FullBleed, {
            media = "",
            aspectRatio = 16 / 9
        }, {
            Hero = React.createElement(View, {
                tag = "row align-x-center align-y-center size-full radius-top-large bg-shift-100",
                testId = "BlackbirdSheet--tt-hero"
            }, {
                Pictogram = React.createElement(PlusHeroContent, {
                    layoutOrder = 1,
                    pictogram = pictogramsGift,
                    accentPictogram = pictogramsPlus,
                    twoCardPictogramSize = Vector2.new(320, 180)
                })
            })
        })
    else
        element2 = nil
    end

    tbl9.FullBleed = element2

    local createElement3 = React.createElement
    local content = Sheet.Content
    local tbl10 = {
        isContentFullBleed = if FFlagOnboardingSheetLayout then true else nil
    }
    local tbl11 = { Body = 0 }
    local createElement4 = React.createElement
    local var6 = View
    local tbl12 = {
        tag = {
            ["col gap-medium size-full-0 auto-y padding-x-medium"] = FFlagOnboardingSheetLayout,
            ["col gap-large size-full-0 auto-y"] = not FFlagOnboardingSheetLayout
        }
    }
    local tbl13 = { Hero = 0, CopyLoading = 0, Benefits = 0 }
    local createElement5 = React.createElement
    local var7 = PlusHeroContent
    local tbl14 = {
        layoutOrder = 1,
        pictogram = 0,
        accentPictogram = 0,
        title = 0,
        subtitle = 0,
        omitsMissingTitle = 0
    }
    if FFlagOnboardingSheetLayout then
        pictogramsGift = nil
    end

    tbl14.pictogram = pictogramsGift
    if FFlagOnboardingSheetLayout then
        pictogramsPlus = nil
    end

    tbl14.accentPictogram = pictogramsPlus
    if FFlagClaimSheetWaitForCampaignStrings and title == "" then
        title = nil
    end

    tbl14.title = title
    if FFlagClaimSheetWaitForCampaignStrings and description == "" then
        description = nil
    end

    tbl14.subtitle = description
    tbl14.omitsMissingTitle = if FFlagClaimSheetWaitForCampaignStrings then true else nil
    tbl13.Hero = createElement5(var7, tbl14)

    tbl13.CopyLoading = if FFlagClaimSheetWaitForCampaignStrings and bool1 then React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = "align-x-center size-full-0 auto-y",
            testId = "BlackbirdSheet--tt-copy-loading"
        },
        {
            Spinner = React.createElement(Loading, { size = IconSize.Large })
        }
    ) else nil

    tbl13.Benefits = React.createElement(View, {
        LayoutOrder = 2,
        tag = {
            ["col align-x-left gap-xsmall size-full-0 auto-y"] = FFlagOnboardingSheetLayout,
            ["col align-x-left gap-small size-full-0 auto-y"] = not FFlagOnboardingSheetLayout
        }
    }, tbl5)
    tbl11.Body = createElement4(var6, tbl12, tbl13)
    tbl9.Content = createElement3(content, tbl10, tbl11)

    local createElement6 = React.createElement
    local actions = Sheet.Actions
    local var8 = nil
    local tbl15 = { ActionsContainer = 0 }
    if FFlagOnboardingSheetLayout then
        element = React.createElement(
            View,
            { LayoutOrder = 1, tag = "size-full-0 auto-y", padding = tbl4 },
            { ActionsContainer = element }
        )
    end

    tbl15.ActionsContainer = element
    tbl9.Actions = createElement6(actions, var8, tbl15)
    return tbl9
end

return useTTSheetSlots
