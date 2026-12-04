-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:01:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local SocialUpsellParent = SocialUpsell.Parent

local Foundation = require(SocialUpsellParent.Foundation)
local React = require(SocialUpsellParent.React)
local Responsive = require(SocialUpsellParent.Responsive)
local AppBlox = require(SocialUpsellParent.AppBlox)
local Display = require(SocialUpsellParent.Display)
local SignalsReact = require(SocialUpsellParent.SignalsReact)
local ReactFocusNavigation = require(SocialUpsellParent.ReactFocusNavigation)
local ReactUtils = require(SocialUpsellParent.ReactUtils)
local useLocalization = require(SocialUpsellParent.Localization).Hooks.useLocalization
local useSelector = require(SocialUpsellParent.RoactUtils).Hooks.RoactRodux.useSelector
local HttpService = game:GetService("HttpService")
local FFlagEnableAEGIS2CommsFAEUpsell = require(SocialUpsellParent.SharedFlags).FFlagEnableAEGIS2CommsFAEUpsell
local FFlagAgeVerificationFocusNav = require(SocialUpsellParent.SharedFlags).FFlagAgeVerificationFocusNav
local FocusNavigationUtils = if FFlagAgeVerificationFocusNav then require(SocialUpsellParent.FocusNavigationUtils) else nil
local InputHandlers = if FFlagAgeVerificationFocusNav then require(SocialUpsellParent.InputHandlers) else nil
local SocialUpsellAnalytics = require(SocialUpsell.Analytics.SocialUpsellAnalytics)
local _UpsellEntrySurfaceType = require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)
local UpsellComponent = require(SocialUpsell.Analytics.Enum.UpsellComponent)
local _SocialUpsellType = require(SocialUpsell.Enum.SocialUpsellType)
local Constants = require(SocialUpsell.Constants)
local SocialLuaAnalytics = require(SocialUpsellParent.SocialLuaAnalytics)
local BannerBadge = AppBlox.BannerBadge
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local FIntMaxDaysToShowCountDownLabel = require(SocialUpsell.Flag.FIntMaxDaysToShowCountDownLabel)
local FIntMinDaysToShowCountdownLabel = require(SocialUpsell.Flag.FIntMinDaysToShowCountdownLabel)
local useSocialUpsellOverlayController = require(SocialUpsell.Hooks.useSocialUpsellOverlayController)
local FocusNavigationEventNameEnum = if FFlagAgeVerificationFocusNav then FocusNavigationUtils.FocusNavigationEventNameEnum else nil
local tbl1

if FFlagAgeVerificationFocusNav then
    tbl1 = {}
    tbl1[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
    tbl1[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
else
    tbl1 = nil
end

local minHeightFor = Responsive.BreakpointConfig.getMinHeightFor(Responsive.Keys.Medium)

local BadgeVariant = Foundation.Enums.BadgeVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local IconName = Foundation.Enums.IconName
local FoundationText = Foundation.Text
local View = Foundation.View
local Image = Foundation.Image
local useScaledValue = Foundation.Hooks.useScaledValue

local tbl2 = { isInExperience = true }

local function func1(deadlineUtcTimestamp: number?, arg1)
    if not deadlineUtcTimestamp or deadlineUtcTimestamp == 0 then
        return nil
    end

    local num1 = math.floor((deadlineUtcTimestamp - os.time()) / 86400)

    if num1 < FIntMinDaysToShowCountdownLabel or FIntMaxDaysToShowCountDownLabel < num1 then
        return nil
    elseif num1 < 1 then
        return arg1.dayLeft
    end
    return arg1.daysLeft:gsub("{(.-)}", { daysLeft = tostring(num1) })
end

local getViewportSize = if FFlagEnableAEGIS2CommsFAEUpsell then Display.GetDisplayStore(false).getViewportSize else nil

return function(arg1)
    local var1 = arg1 or tbl2
    local var2 = useSocialUpsellOverlayController(var1.isInExperience)
    local var3 = React.useRef(nil)
    local vector2 = Vector2.new(useScaledValue(320), useScaledValue(180))
    local ref, var5 = ReactFocusNavigation.useDefaultFocusBehavior()
    local var6 = React.useRef(nil)
    local var7 = ReactUtils.useComposedRef(var5, var6)

    React.useEffect(function()
        if not var6.current then
            return
        end

        local var8 = var6.current:FindFirstChildWhichIsA("ScrollingFrame", true)
        if var8 then
            var8.Selectable = false
        end
    end, {})

    local var8 = React.useMemo(function()
        return var1.impressionId or HttpService:GenerateGUID(false)
    end, {
        var1.impressionId,
        var1.upsellEntrySurface,
        var1.upsellPurpose,
        var1.upsellEntryComponent
    })

    local upsellStage = React.useMemo(function()
        return SocialUpsellAnalytics.evaluateUpsellStage(var1.upsellEntrySurface, UpsellComponent.Modal, var1.upsellEntryComponent)
    end, { var1.upsellEntrySurface, var1.upsellEntryComponent })

    local var10 = useLocalization({ daysLeft = "Feature.FAE.Label.DaysLeft", dayLeft = "Feature.FAE.Label.DayLeft" })

    local var11 = React.useMemo(function()
        if var1.countDownBadge then
            return func1(var1.countDownBadge.deadlineUtcTimestamp, var10)
        end
        return nil
    end, { var1.countDownBadge, var10 })

    local text = React.useMemo(function()
        if var1.countDownBadge then
            if var1.countDownBadge.text then
                return var1.countDownBadge.text
            end

            return var11
        end

        return nil
    end, { var11, var1.countDownBadge })

    local var13 = if FFlagEnableAEGIS2CommsFAEUpsell then SignalsReact.useSignalState(getViewportSize) else useSelector(function(arg2)
        return arg2.ScreenSize
    end)

    local y = var13.Y
    local bool1 = minHeightFor <= y

    React.useEffect(function()
        if not var8 or var3.current == var8 then
            return
        end

        SocialUpsellAnalytics.logUpsellEvent(EventTypes.SocialUpsellShown, {
            upsellPurpose = var1.upsellPurpose,
            upsellEntrySurface = var1.upsellEntrySurface,
            upsellStage = upsellStage,
            upsellImpressionId = var8,
            upsellComponent = UpsellComponent.Modal,
            upsellEntryComponent = var1.upsellEntryComponent
        })

        var3.current = var8
    end, {
        var1.upsellEntrySurface,
        var1.upsellPurpose,
        var8,
        upsellStage,
        var1.upsellEntryComponent
    })

    local var14 = React.useCallback(function(btn: string)
        SocialUpsellAnalytics.logUpsellEvent(EventTypes.SocialUpsellButtonClick, {
            upsellPurpose = var1.upsellPurpose,
            upsellEntrySurface = var1.upsellEntrySurface,
            upsellStage = upsellStage,
            upsellImpressionId = var8,
            upsellComponent = UpsellComponent.Modal,
            btn = btn,
            upsellEntryComponent = var1.upsellEntryComponent
        })
    end, {
        var1.upsellEntrySurface,
        var1.upsellPurpose,
        var8,
        upsellStage,
        var1.upsellEntryComponent
    })

    local onActivated = React.useCallback(function()
        var14(Constants.UPSELL_OVERLAY_BUTTON_ACTION.Primary)
        var1.primaryAction.onActivated()
    end, { var1.primaryAction, var14 })

    local onClose = React.useCallback(function()
        var14(Constants.UPSELL_OVERLAY_BUTTON_ACTION.Dismiss)
        var2.closeSocialOverlay()
        if var1.onClose then
            var1.onClose()
        end
    end, { var14, var1.onClose, var2.closeSocialOverlay })

    if FFlagAgeVerificationFocusNav then
        local var17 = React.useMemo(function()
            return InputHandlers.onRelease(function(arg2)
                onClose()
                arg2:cancel()
            end)
        end, { onClose })
        local var18 = ReactFocusNavigation.useEventMap(tbl1)
        local var19 = ReactFocusNavigation.useEventHandler(FocusNavigationEventNameEnum.NavigateBack, var17, nil, var18)

        var5 = ReactUtils.useComposedRef(var5, var19)
    end

    local actions = React.useMemo(function()
        local result = {}
        table.insert(
            result,
            {
                text = var1.primaryAction.text,
                variant = ButtonVariant.Emphasis,
                onActivated = onActivated,
                ref = ref
            }
        )

        return result
    end, { onActivated, var1.primaryAction, ref })

    local createElement = React.createElement
    local root = Dialog.Root
    local tbl3 = {
        size = DialogSize.Medium,
        hasBackdrop = true,
        closeOnClickOutside = true,
        onClose = onClose,
        ref = 0
    }

    if FFlagAgeVerificationFocusNav then
        var7 = var6
    end

    tbl3.ref = var7
    local tbl4 = { DialogContent = 0, DialogActions = 0 }
    local createElement2 = React.createElement
    local content = Dialog.Content
    local tbl5 = {}
    local tbl6 = { Content = 0 }
    local createElement3 = React.createElement
    local var18 = View
    local tbl7 = { tag = "col auto-y size-full-0 gap-medium padding-top-xlarge", LayoutOrder = 1 }

    local tbl8 = {
        Image = if var1.imageId and bool1 then React.createElement(Image, {
            tag = "size-full-full self-center content-emphasis",
            Image = var1.imageId,
            aspectRatio = 16 / 9,
            sizeConstraint = { MaxSize = vector2 }
        }) else nil,
        Badge = if text then React.createElement(BannerBadge, {
            LayoutOrder = 1,
            icon = {
                variant = Foundation.Enums.IconVariant.Filled,
                position = Foundation.Enums.IconPosition.Left,
                name = IconName.Clock
            },
            text = text,
            variant = BadgeVariant.Neutral
        }) else nil,
        TextContainer = React.createElement(
            View,
            {
                tag = "col gap-medium size-full-0 auto-y padding-right-xxlarge padding-bottom-xsmall",
                LayoutOrder = 2
            },
            {
                Title = if var1.title then React.createElement(View, {
                    tag = "size-full-0 auto-y",
                    LayoutOrder = 2
                }, {
                    TitleText = React.createElement(
                        FoundationText,
                        {
                            Text = var1.title,
                            tag = "size-full-0 auto-y content-emphasis text-wrap text-align-x-left text-heading-medium"
                        }
                    )
                }) else nil,
                BodyText = if var1.bodyText then React.createElement(
                    FoundationText,
                    {
                        tag = "size-full-0 auto-y text-wrap text-align-x-left text-body-medium",
                        Text = var1.bodyText,
                        LayoutOrder = 3
                    }
                ) else nil
            }
        )
    }
    tbl6.Content = createElement3(var18, tbl7, tbl8)
    tbl4.DialogContent = createElement2(content, tbl5, tbl6)

    tbl4.DialogActions = React.createElement(Dialog.Actions, { LayoutOrder = if text then 3 else 4, actions = actions })
    local dialog = createElement(root, tbl3, tbl4)

    if not FFlagAgeVerificationFocusNav then
        return dialog
    end

    return React.createElement(
        "Frame",
        {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            ref = var5
        },
        { Dialog = dialog }
    )
end
