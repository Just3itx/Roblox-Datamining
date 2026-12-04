-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:31:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InterstitialAdPlayerParent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local Foundation = require(InterstitialAdPlayerParent.Foundation)
local Localization = require(InterstitialAdPlayerParent.Localization)
local React = require(InterstitialAdPlayerParent.React)
local ReactOtter = require(InterstitialAdPlayerParent.ReactOtter)

local Icon = Foundation.Icon
local Image = Foundation.Image
local FoundationText = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization

local module = {}

local tbl1 = {
    [2] = "Feature.Catalog.Action.Buy",
    [3] = "Feature.Catalog.Label.Get",
    [4] = "Feature.Subscription.Action.Subscribe",
    [5] = "CoreScripts.Ads.Action.Watch"
}

function module.ClickOutButton(tbl2)
    local var1 = useTokens()
    local ctaButtonType = tbl2.ctaButtonType
    local var2 = useLocalization({
        Label = if ctaButtonType == nil or tbl1[ctaButtonType] == nil then "CommonUI.Messages.Action.View" else tbl1[ctaButtonType]
    })

    local var3, var4 = React.useState(false)
    local logo = tbl2.logo
    return React.createElement(View, {
        LayoutOrder = 1,
        testId = "interstitial-ad-player--click-out",
        tag = "row align-y-center gap-small size-0-800 auto-x padding-x-small radius-medium bg-over-media-0",
        onActivated = tbl2.onActivated
    }, {
        Logo = if logo == nil or logo == "" or var3 then nil else React.createElement(Image, {
            LayoutOrder = 0,
            tag = "size-400 radius-small clip",
            Image = logo,
            onLoaded = function(assetFetchStatus)
                if assetFetchStatus ~= Enum.AssetFetchStatus.Success then
                    var4(true)
                end
            end
        }),
        Label = React.createElement(
            FoundationText,
            {
                LayoutOrder = 1,
                tag = "auto-xy text-label-small content-emphasis",
                Text = var2.Label
            }
        ),
        Chevron = React.createElement(
            Icon,
            {
                LayoutOrder = 2,
                name = "chevron-large-right",
                size = IconSize.Small,
                style = var1.Color.Content.Emphasis
            }
        )
    })
end

function module.SkipButton(tbl2)
    return React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = "row align-y-center size-0-800 auto-x padding-x-medium radius-medium bg-over-media-0",
            GroupTransparency = if tbl2.isDisabled then 0.5 else 0,
            onActivated = if tbl2.isDisabled then nil else tbl2.onActivated
        },
        {
            Label = React.createElement(FoundationText, { tag = "auto-xy text-label-small content-emphasis", Text = tbl2.text })
        }
    )
end

function module.JoiningServer()
    local var1 = useTokens()
    local var2 = useLocalization({ JoiningServer = "InGame.ConnectionError.Joining" })
    return React.createElement(View, {
        tag = "row align-x-center padding-top-xlarge",
        Size = UDim2.new(1, 0, 0, 80),
        backgroundStyle = var1.Color.Surface.Surface_0
    }, {
        Scrim = React.createElement("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0.2, 1) }),
        Label = React.createElement(FoundationText, { tag = "auto-xy text-label-small content-emphasis", Text = var2.JoiningServer })
    })
end

function module.BackButton(tbl2)
    local var1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "row align-x-center align-y-center size-1000 radius-circle bg-over-media-0",
            onActivated = tbl2.onActivated
        },
        {
            Chevron = React.createElement(Icon, { name = "chevron-large-left", size = IconSize.Large, style = var1.Color.Content.Emphasis })
        }
    )
end

function module.Fade(tbl2)
    local reducedMotion = usePreferences().reducedMotion
    local var1, var2 = ReactOtter.useAnimatedBinding(if tbl2.visible then 1 else 0)
    React.useEffect(function()
        local num1 = if tbl2.visible then 1 else 0
        local var3 = if reducedMotion then ReactOtter.instant(num1) else ReactOtter.ease(num1, tbl2.ease)
        var2(var3)
    end, { tbl2.visible, tbl2.ease, reducedMotion })
    return React.createElement(View, {
        tag = tbl2.tag,
        ZIndex = 2,
        GroupTransparency = var1:map(function(num1: number): number
            return 1 - num1
        end),
        Visible = var1:map(function(num1: number): boolean
            return num1 > 0
        end)
    }, tbl2.children)
end

return module
