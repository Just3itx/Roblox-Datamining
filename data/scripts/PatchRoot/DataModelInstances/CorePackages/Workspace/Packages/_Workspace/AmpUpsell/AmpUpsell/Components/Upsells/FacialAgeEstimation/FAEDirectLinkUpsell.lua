-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:22:04Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AmpUpsellParent = script:FindFirstAncestor("AmpUpsell").Parent

local React = require(AmpUpsellParent.React)

local AppLinking = require(AmpUpsellParent.RoactServiceTags).AppLinking
local useRoactService = require(AmpUpsellParent.RobloxAppHooks).useRoactService
local useScreenSize = require(AmpUpsellParent.RobloxAppHooks).useScreenSize
local useLocalization = require(AmpUpsellParent.Localization).Hooks.useLocalization

local UIBlox = require(AmpUpsellParent.UIBlox)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images

local Foundation = require(AmpUpsellParent.Foundation)
local FoundationText = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

local authButtonClick = require(AmpUpsellParent.AuthAnalytics).Events.authButtonClick

local FFlagAgeVerificationFocusNav = require(AmpUpsellParent.SharedFlags).FFlagAgeVerificationFocusNav

local useDefaultFocusBehavior = require(AmpUpsellParent.ReactFocusNavigation).useDefaultFocusBehavior
local FocusNavigationUtils = if FFlagAgeVerificationFocusNav then require(AmpUpsellParent.FocusNavigationUtils) else nil
local InputHandlers = if FFlagAgeVerificationFocusNav then require(AmpUpsellParent.InputHandlers) else nil
local FocusNavigableSurfaceIdentifierEnum = if FFlagAgeVerificationFocusNav then FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum else nil
local FocusNavigationEventNameEnum = if FFlagAgeVerificationFocusNav then FocusNavigationUtils.FocusNavigationEventNameEnum else nil
local useFocusRoot = if FFlagAgeVerificationFocusNav then FocusNavigationUtils.useFocusRoot else nil
local tbl1

if FFlagAgeVerificationFocusNav then
    tbl1 = {}
    tbl1[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
    tbl1[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
else
    tbl1 = nil
end

local function FAEDirectLinkUpsell(tbl2)
    local webLink = tbl2.webLink
    local onCancel = tbl2.onCancel
    local sessionId = tbl2.sessionId
    local entryPointEventCtx = tbl2.entryPointEventCtx

    local screenSize = useScreenSize()
    local var2 = useTokens()
    local var3 = useRoactService(AppLinking)

    local var4 = useLocalization({
        title = "Amp.FAEUpsell.Modal.ExternalLink.Title",
        bodyText = "Amp.FAEUpsell.Modal.ExternalLink.Text",
        startBtn = "Amp.FAEUpsell.Modal.ExternalLink.ButtonStart",
        cancelBtn = "Amp.FAEUpsell.Modal.ExternalLink.ButtonCancel"
    })

    local onActivated = React.useCallback(function()
        authButtonClick(entryPointEventCtx, "startFaeNonNative", sessionId)
        var3:openURL(webLink)
    end, {
        var3,
        webLink,
        sessionId,
        entryPointEventCtx
    })
    local var6 = React.useCallback(function()
        authButtonClick(entryPointEventCtx, "cancelFaeNonNative", sessionId)
        onCancel()
    end, { onCancel, sessionId, entryPointEventCtx })

    local var7, var8

    if FFlagAgeVerificationFocusNav then
        local eventHandlers = React.useMemo(function()
            return {
                [FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(arg1)
                        var6()
                        arg1:cancel()
                    end)
                }
            }
        end, { var6 })

        local var10 = useFocusRoot({
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            shouldRestoreFocus = false,
            eventMap = tbl1,
            eventHandlers = eventHandlers
        })
        var7, var8 = useDefaultFocusBehavior(var10)
    else
        var7 = nil
        var8 = nil
    end

    local createElement = React.createElement
    local var9 = PartialPageModal
    local tbl3 = {
        title = var4.title,
        screenSize = screenSize,
        onCloseClicked = var6,
        buttonStackProps = 0
    }
    local buttonStackProps = {
        forcedFillDirection = Enum.FillDirection.Vertical,
        disableGamepadRefs = if FFlagAgeVerificationFocusNav then true else nil,
        buttons = 0
    }
    local tbl5 = {
        buttonType = ButtonType.Secondary,
        props = {
            onActivated = var6,
            text = var4.cancelBtn
        }
    }
    local tbl6 = {
        buttonType = ButtonType.PrimaryContextual,
        props = 0
    }
    local props = {
        icon = Images["icons/navigation/externallink_medium"],
        onActivated = onActivated,
        text = var4.startBtn,
        buttonRef = 0
    }

    if not FFlagAgeVerificationFocusNav then
        var7 = nil
    end

    props.buttonRef = var7
    tbl6.props = props
    buttonStackProps.buttons = { tbl5, tbl6 }
    tbl3.buttonStackProps = buttonStackProps
    local modal = createElement(var9, tbl3, {
        ViewFrame = React.createElement(
            "Frame",
            {
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0)
            },
            {
                UIListLayout = React.createElement("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center
                }),
                OuterPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, var2.Padding.XXLarge),
                        PaddingBottom = UDim.new(0, var2.Padding.XXLarge)
                    }
                ),
                BodyText = React.createElement(
                    FoundationText,
                    {
                        tag = "auto-y grow size-full-0 text-align-x-left text-wrap",
                        Text = var4.bodyText,
                        LayoutOrder = 1
                    }
                )
            }
        )
    })
    if not FFlagAgeVerificationFocusNav then
        return modal
    end

    return React.createElement("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        SelectionGroup = true,
        SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
        SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
        SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
        ref = var8
    }, { Modal = modal })
end

return FAEDirectLinkUpsell
