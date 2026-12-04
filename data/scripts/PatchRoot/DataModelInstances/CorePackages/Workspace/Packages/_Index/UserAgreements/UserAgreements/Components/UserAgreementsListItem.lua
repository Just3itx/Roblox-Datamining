-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:51:36Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local scriptParentParentParent = scriptParentParent.Parent
local dependencies = require(scriptParentParent.dependencies)

local TextService = game:GetService("TextService")

local Roact = dependencies.Roact
local RoactRodux = dependencies.RoactRodux
local UIBlox = dependencies.UIBlox
local Foundation = dependencies.Foundation
local FoundationText = Foundation.Text
local Icon = Foundation.Icon
local Enums = Foundation.Enums
local t = dependencies.t

local RobloxAppEnums = dependencies.RobloxAppEnums
local AppPage = RobloxAppEnums.AppPage
local RoactServices = dependencies.RoactServices.RoactServices
local AppLinking = dependencies.RoactServiceTags.AppLinking
local NavigateDown = dependencies.NavigationRodux.Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = dependencies.SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(scriptParentParentParent.RobloxAppNavigation).NavigationCommands else nil
local NotificationType = RobloxAppEnums.NotificationType
local withStyle = UIBlox.Core.Style.withStyle
local ArgCheck = dependencies.ArgCheck
local DEPRECATED_ImageSetLabel = require(script.Parent.DEPRECATED_ImageSetLabel)

local withLocalization = dependencies.Localization.withLocalization

local FFlagEnableModularizedUserAgreementsList = dependencies.SharedFlags.FFlagEnableModularizedUserAgreementsList
local GetFFlagVngTOSRevisedEnabled = dependencies.SharedFlags.GetFFlagVngTOSRevisedEnabled
local FFlagKISAUserAgreementsRedesign = dependencies.SharedFlags.FFlagKISAUserAgreementsRedesign
local bool1 = game:DefineFastFlag("TrimLongTitleForTOSEnabled", false)

local RoactAppPolicy = dependencies.UniversalAppPolicy.RoactAppPolicy

local FitFrame = dependencies.FitFrame
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel

local bool2 = game:DefineFastFlag("FixLocalizationOfStudioTermsForVNGSKU", false)

local bool3 = game:DefineFastFlag("FixLocalizationOfMissingAgreementTitles", false)

local var1 = bool2
    and {
        TermsOfService = "CommonUI.UserAgreements.Popup.Agreement.TermsOfService",
        PrivacyPolicy = "CommonUI.UserAgreements.Popup.Agreement.PrivacyPolicy",
        StudioTermsForVNGSKU = "CommonUI.UserAgreements.Popup.Agreement.StudioTermsForVNGSKU"
    }
    or {
        TermsOfService = "CommonUI.UserAgreements.Popup.Agreement.TermsOfService",
        PrivacyPolicy = "CommonUI.UserAgreements.Popup.Agreement.PrivacyPolicy"
    }

if bool3 then
    var1.PersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.PersonalInformationPolicy"
    var1.ThirdPartyPersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.ThirdPartyPersonalInformationPolicy"
    var1.TransferPersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.TransferPersonalInformationPolicy"
    var1.OptionalPersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.OptionalPersonalInformationPolicy"
end

local var2 = Roact.PureComponent:extend("UserAgreementsListItem")

local function createImageElement(arg1, num1: number, image, right: number, theme, useExternalLinkArrow, useChevronArrow)
    if useChevronArrow then
        return Roact.createElement(Icon, {
            name = Enums.IconName.ChevronLargeRight,
            size = Enums.IconSize.Medium,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -right, 0.5, 0)
        })
    end

    if not FFlagKISAUserAgreementsRedesign then
        return Roact.createElement(arg1, {
            AnchorPoint = Vector2.new(1, 0.5),
            Size = UDim2.new(0, 14 * num1, 0, 14 * num1),
            Position = UDim2.new(1, -right, 0.5, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = image,
            ImageColor3 = if FFlagEnableModularizedUserAgreementsList then theme.UIEmphasis.Color else theme.SecondaryDefault.Color,
            ImageTransparency = if FFlagEnableModularizedUserAgreementsList then 0 else theme.SecondaryDefault.Transparency
        })
    end

    local createElement = Roact.createElement
    local var3 = Icon
    local tbl1 = {
        name = if useExternalLinkArrow then Enums.IconName.ArrowUpRightFromSquare else Enums.IconName.ArrowLargeRight,
        size = if useExternalLinkArrow then Enums.IconSize.Small else Enums.IconSize.Medium,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = 0
    }
    local new = UDim2.new
    local num2 = 1
    local num3 = if useExternalLinkArrow then -math.floor(right * 0.75) else -right
    tbl1.Position = new(num2, num3, 0.5, 0)
    return createElement(var3, tbl1)
end

var2.validateProps = t.strictInterface({
    LayoutOrder = t.integer,
    Size = if GetFFlagVngTOSRevisedEnabled() then nil else t.UDim2,
    agreement = t.strictInterface({
        id = t.string,
        agreementType = t.string,
        clientType = t.string,
        displayUrl = t.string,
        regulationType = t.string,
        agreementBodyText = t.optional(t.string)
    }),
    minHeight = t.optional(t.integer),
    widthOffset = t.optional(t.integer),
    agreementTitleKey = t.optional(t.string),
    margin = t.optional(t.strictInterface({ top = t.integer, right = t.integer, bottom = t.integer, left = t.integer })),
    navigateDown = t.callback,
    agreementTypeExists = t.optional(t.boolean),
    useExternalBrowserForDisclaimerLinks = t.optional(t.boolean),
    linking = t.optional(t.table),
    hideLink = t.optional(t.boolean),
    checkBoxPresent = t.optional(t.boolean),
    useMutedText = t.optional(t.boolean),
    useExternalLinkArrow = t.optional(t.boolean),
    useChevronArrow = t.optional(t.boolean),
    useBoldTitle = t.optional(t.boolean)
})

var2.defaultProps = {
    margin = FitFrame.Rect.square(0),
    agreementTypeExists = false
}

function openExternalBrowser(linking, displayUrl)
    ArgCheck.isNotNil(linking, "linking")
    ArgCheck.isType(displayUrl, "string", "url")

    linking:openURL(displayUrl)
end

function var2.init(arg1)
    local buttonPressed, updateButtonPressed = Roact.createBinding(false)
    arg1.buttonPressed = buttonPressed
    arg1.updateButtonPressed = updateButtonPressed

    function arg1.onButtonInputBegan(_, arg2)
        if arg2.UserInputType ~= Enum.UserInputType.Touch and arg2.UserInputType ~= Enum.UserInputType.MouseButton1 then
            return
        end
        if arg1.buttonPressed:getValue() then
            return
        end
        arg1.updateButtonPressed(true)
    end

    function arg1.onButtonInputEnded()
        if arg1.buttonPressed:getValue() then
            arg1.updateButtonPressed(false)
        end
    end

    function arg1.showLinkText(): boolean
        if FFlagEnableModularizedUserAgreementsList then
            return not (arg1.props.hideLink or arg1.props.agreementTypeExists)
        end

        return not arg1.props.agreementTypeExists
    end
end

function var2.renderWithProviders(arg1, arg2, arg3)
    local layoutOrder = arg1.props.LayoutOrder
    local propsSize = arg1.props.Size
    local minHeight = arg1.props.minHeight or 55
    local widthOffset = arg1.props.widthOffset or 0
    local margin = arg1.props.margin
    local agreement = arg1.props.agreement
    local checkBoxPresent = arg1.props.checkBoxPresent or false
    local useMutedText = arg1.props.useMutedText or false
    local useExternalLinkArrow = arg1.props.useExternalLinkArrow or false
    local useChevronArrow = arg1.props.useChevronArrow or false
    local useBoldTitle = arg1.props.useBoldTitle or false

    local font = arg3.Font
    local theme = arg3.Theme
    local tokens = arg3.Tokens

    local xOffset = -(margin.left + margin.right + 14)
    local textSize = if FFlagEnableModularizedUserAgreementsList and checkBoxPresent then tokens.FontSize.FontSize_350 else font.BaseSize * font.Header2.RelativeSize
    local lineHeight = 20 / textSize
    local var3 = font.BaseSize * font.CaptionHeader.RelativeSize
    local var4 = 14 / var3

    local displayUrl = agreement.displayUrl
    local agreementTitle = arg2.agreementTitle

    local shortTitle = arg2.shortTitle

    if GetFFlagVngTOSRevisedEnabled() and arg1.state.titleTextWidth and arg1.state.titleTextWidth > 100 then
        minHeight = math.max(
            minHeight,
            TextService:GetTextSize(agreementTitle, textSize, font.Body.Font, Vector2.new(arg1.state.titleTextWidth, math.huge)).Y + 20 + margin.top + margin.bottom
        )
    end

    local var6, iconsNavigationPushRight, num1

    if FFlagEnableModularizedUserAgreementsList then
        var6 = ImageSetLabel

        iconsNavigationPushRight = Images["icons/navigation/pushRight"]
        num1 = 3
    else
        var6 = DEPRECATED_ImageSetLabel
        num1 = 1
        iconsNavigationPushRight = "LuaApp/icons/navigation/pushRight_small"
    end

    local createElement = Roact.createElement
    local str1 = "ImageButton"
    local tbl1 = { LayoutOrder = layoutOrder }
    if GetFFlagVngTOSRevisedEnabled() then
        propsSize = UDim2.new(1, widthOffset, 0, minHeight)
    end

    tbl1.Size = propsSize
    tbl1.AutoButtonColor = false
    tbl1.BackgroundColor3 = arg3.Theme.BackgroundOnPress.Color
    tbl1.BackgroundTransparency = arg1.buttonPressed:map(function(arg4)
        return arg4 and arg3.Theme.BackgroundOnPress.Transparency or 1
    end)
    tbl1.BorderSizePixel = 0
    tbl1[Roact.Event.InputBegan] = arg1.onButtonInputBegan
    tbl1[Roact.Event.InputEnded] = arg1.onButtonInputEnded
    tbl1[Roact.Event.Activated] = function()
        if arg1.props.useExternalBrowserForDisclaimerLinks then
            openExternalBrowser(arg1.props.linking, displayUrl)
            return
        end
        local var7 = agreementTitle
        if bool1 and string.len(agreementTitle) > 30 then
            var7 = if shortTitle == nil or shortTitle == "" then "Terms" else shortTitle
        end
        arg1.props.navigateDown({
            name = AppPage.GenericWebPage,
            detail = displayUrl,
            extraProps = {
                title = var7,
                notificationType = NotificationType.OPEN_CUSTOM_WEBVIEW
            }
        })
    end

    local tbl2 = { Padding = 0, TextLayout = 0, RightImage = 0 }
    local createElement2 = Roact.createElement
    local str2 = "UIPadding"
    local tbl3 = {
        PaddingTop = UDim.new(0, margin.top),
        PaddingBottom = UDim.new(0, margin.bottom),
        PaddingLeft = UDim.new(0, margin.left),
        PaddingRight = 0
    }
    local var7

    if FFlagEnableModularizedUserAgreementsList and checkBoxPresent then
        local new = UDim.new
        local num2 = 0
        local var8 = if useExternalLinkArrow then math.floor(margin.right * 2 * 0.75) else margin.right * 2
        var7 = new(num2, var8)
    else
        var7 = UDim.new(0, 0)
    end

    tbl3.PaddingRight = var7
    tbl2.Padding = createElement2(str2, tbl3)

    local createElement3 = Roact.createElement
    local str3 = "Frame"
    local tbl4 = {
        Size = UDim2.new(1, xOffset, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }

    local tbl5 = {
        ListLayout = Roact.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        TitleText = 0,
        LinkText = 0
    }
    local element

    if useBoldTitle then
        element = Roact.createElement(FoundationText, {
            LayoutOrder = 1,
            tag = "auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
            Size = UDim2.new(if checkBoxPresent then 0.9 else 1, 0, 0, 0),
            BackgroundTransparency = 1,
            Text = agreementTitle
        })
    elseif FFlagKISAUserAgreementsRedesign then
        element = Roact.createElement(FoundationText, {
            LayoutOrder = 1,
            tag = {
                ["auto-y text-body-medium text-wrap text-align-x-left content-muted"] = useMutedText,
                ["text-body-medium text-wrap text-align-x-left content-emphasis"] = not useMutedText
            },
            Size = UDim2.new(if checkBoxPresent then 0.9 else 1, 0, 0, 0),
            AutomaticSize = if useMutedText then nil else Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Text = agreementTitle
        })
    elseif GetFFlagVngTOSRevisedEnabled() then
        element = Roact.createElement(StyledTextLabel, {
            layoutOrder = 1,
            size = UDim2.new(1, 0, 0, 0),
            text = agreementTitle,
            fontStyle = font.Body,
            colorStyle = theme.TextMuted,
            textXAlignment = Enum.TextXAlignment.Left,
            textYAlignment = Enum.TextYAlignment.Center,
            textTruncate = Enum.TextTruncate.None,
            automaticSize = Enum.AutomaticSize.Y,
            onAbsoluteSizeChange = function(arg4)
                local absoluteSize = arg4.AbsoluteSize
                if arg1.state.titleTextWidth ~= absoluteSize.X then
                    arg1:setState({ titleTextWidth = absoluteSize.X })
                end
            end
        })
    else
        element = Roact.createElement("TextLabel", {
            LayoutOrder = 1,
            Size = UDim2.new(
                if FFlagEnableModularizedUserAgreementsList and checkBoxPresent then 0.9 else 1,
                0,
                0,
                if FFlagEnableModularizedUserAgreementsList then 40 else 20
            ),
            Position = UDim2.new(0, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = agreementTitle,
            Font = if FFlagEnableModularizedUserAgreementsList then font.Body.Font else font.Header2.Font,
            TextSize = textSize,
            LineHeight = lineHeight,
            TextColor3 = theme.TextMuted.Color,
            TextTransparency = theme.TextMuted.Transparency,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = not not FFlagEnableModularizedUserAgreementsList,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    end

    tbl5.TitleText = element
    local element2

    if arg1.showLinkText() then
        element2 = Roact.createElement("TextLabel", {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 14),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = displayUrl,
            Font = font.Header2.Font,
            TextSize = var3,
            LineHeight = var4,
            TextColor3 = theme.TextEmphasis.Color,
            TextTransparency = 0.5,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd
        })
            or nil
    else
        element2 = nil
    end

    tbl5.LinkText = element2
    tbl2.TextLayout = createElement3(str3, tbl4, tbl5)

    tbl2.RightImage = createImageElement(var6, num1, iconsNavigationPushRight, margin.right, theme, useExternalLinkArrow, useChevronArrow)
    return createElement(str1, tbl1, tbl2)
end

function var2.render(arg1)
    local agreement = arg1.props.agreement
    local agreementTitle = arg1.props.agreementTitleKey or var1[agreement.agreementType] or "CommonUI.UserAgreements.Popup.DefaultAgreementTitle"

    return withLocalization({ agreementTitle = agreementTitle, shortTitle = "CommonUI.UserAgreements.Popup.TitleOnWebview" })(
        function(arg2)
            return withStyle(function(arg3)
                return arg1:renderWithProviders(arg2, arg3)
            end)
        end
    )
end
local var3 = RoactAppPolicy.connect(function(arg1)
    return {
        useExternalBrowserForDisclaimerLinks = arg1.shouldUseExternalBrowserForDisclaimerLinks()
    }
end)(var2)

local var4 = RoactServices.connect({ linking = AppLinking })(var3)

return (RoactRodux.connect(nil, function(callback)
    return {
        navigateDown = function(arg1)
            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(arg1))
                return
            end
            callback(NavigateDown(arg1))
        end
    }
end)(var4))
