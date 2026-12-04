-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:32:04Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InterstitialAdPlayerParent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local FocusNavigationUtils = require(InterstitialAdPlayerParent.FocusNavigationUtils)
local Foundation = require(InterstitialAdPlayerParent.Foundation)
local Localization = require(InterstitialAdPlayerParent.Localization)
local React = require(InterstitialAdPlayerParent.React)
local Responsive = require(InterstitialAdPlayerParent.Responsive)

local Button = Foundation.Button
local Dialog = Foundation.Dialog
local FoundationText = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local InputSize = Foundation.Enums.InputSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization

local function WhyThisAdDialog(tbl1)
    local var1 = useLocalization({ Title = "CoreScripts.Ads.Label.WhyThisAd", LearnMore = "InGame.CommonUI.Badge.Popup.LearnMoreLink" })

    local ref = useFocusRoot({ surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp, isAutoFocusRoot = true })

    local bool1 = Responsive.usePreferredInput() == Responsive.Input.Directional
    local bool2 = tbl1.learnMoreUrl ~= ""
    local var3 = if tbl1.payerName ~= "" then tbl1.payerName else tbl1.advertiserName
    local str1 = if var3 == "" then "You are seeing this ad based on non-personalized factors that may include device info, location, and age to serve you appropriate content. To change your Ad Preferences, visit the \"Privacy & Content Maturity\" page under account settings." else `You are seeing this ad based on non-personalized factors that may include device info, location, and age to serve you appropriate content. To change your Ad Preferences, visit the "Privacy & Content Maturity" page under account settings. This sponsorship was paid for by {var3}.`

    local createElement = React.createElement
    local root = Dialog.Root
    local tbl2 = {
        ref = ref,
        size = DialogSize.Small,
        disablePortal = false,
        hasBackdrop = true,
        onClose = if bool1 then nil else tbl1.onClose
    }
    local tbl3 = {
        Title = React.createElement(Dialog.Title, { text = var1.Title }),
        Content = 0
    }
    local createElement2 = React.createElement
    local content = Dialog.Content
    local var4 = nil
    local tbl4 = { Column = 0 }
    local createElement3 = React.createElement
    local var5 = View
    local tbl5 = { tag = "col gap-large size-full-0 auto-y" }
    local tbl6 = {
        Body = React.createElement(Dialog.Text, { LayoutOrder = 1, Text = str1 }),
        LearnMore = 0
    }
    local element

    if bool2 then
        element = React.createElement(View, {
            LayoutOrder = 2,
            tag = "col gap-medium size-full-0 auto-y"
        }, {
            Button = React.createElement(Button, {
                LayoutOrder = 1,
                text = var1.LearnMore,
                icon = "arrow-up-right-from-square",
                variant = ButtonVariant.Utility,
                size = InputSize.Medium,
                onActivated = function()
                    tbl1.onLearnMore(tbl1.learnMoreUrl)
                end
            }),
            LeaveWarning = React.createElement(FoundationText, {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
                Text = "This may disconnect you from current experience and prevent you from rejoining the same server with your friends later."
            })
        })
    else
        element = nil
    end

    tbl6.LearnMore = element
    tbl4.Column = createElement3(var5, tbl5, tbl6)
    tbl3.Content = createElement2(content, var4, tbl4)
    return createElement(root, tbl2, tbl3)
end

return WhyThisAdDialog
