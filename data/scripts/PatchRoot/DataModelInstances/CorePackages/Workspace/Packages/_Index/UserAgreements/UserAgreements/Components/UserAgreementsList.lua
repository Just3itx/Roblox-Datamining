-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:51:34Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local dependencies = require(scriptParentParent.dependencies)
local UserAgreementUtils = require(scriptParentParent.UserAgreementUtils)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local Foundation = dependencies.Foundation
local Checkbox = Foundation.Checkbox
local FoundationText = Foundation.Text
local Icon = Foundation.Icon
local Enums = Foundation.Enums
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local withLocalization = dependencies.Localization.withLocalization
local withStyle = UIBlox.Core.Style.withStyle

local t = dependencies.t
local FitFrame = dependencies.FitFrame
local UserAgreementsListItem = require(script.Parent.UserAgreementsListItem)
local FFlagEnableModularizedUserAgreementsList = dependencies.SharedFlags.FFlagEnableModularizedUserAgreementsList
local GetFFlagVngTOSRevisedEnabled = dependencies.SharedFlags.GetFFlagVngTOSRevisedEnabled
local bool1 = game:DefineFastFlag("AgreementItemsOrderFixEnabled", false)

local var1 = Roact.PureComponent:extend("UserAgreementsList")

var1.validateProps = t.strictInterface({
    LayoutOrder = t.optional(t.integer),
    agreements = t.array(
        t.strictInterface({
            id = t.string,
            agreementType = t.string,
            clientType = t.string,
            displayUrl = t.string,
            regulationType = t.string,
            agreementBodyText = t.optional(t.string)
        })
    ),
    checkBoxStates = t.optional(t.map(t.string, t.boolean)),
    setCheckBoxStates = t.optional(t.callback),
    separateRequiredOptional = t.optional(t.boolean),
    margin = t.optional(t.strictInterface({ top = t.integer, right = t.integer, bottom = t.integer, left = t.integer })),
    verticalSpaceOffset = t.optional(t.integer),
    isAgreeAllChecked = t.optional(t.boolean),
    useScrollableFrame = t.optional(t.boolean),
    disableInnerScrolling = t.optional(t.boolean),
    useMutedCheckboxText = t.optional(t.boolean),
    useExternalLinkArrowForAgreementRows = t.optional(t.boolean),
    agreementTitleKeys = t.optional(t.map(t.string, t.string)),
    agreementTypeOrder = t.optional(t.map(t.string, t.integer)),
    listItemHeight = t.optional(t.integer),
    horizontalPadding = t.optional(t.integer),
    checkboxLabelGap = t.optional(t.integer),
    useLabelMediumSectionTitles = t.optional(t.boolean),
    useContrastUncheckedCheckbox = t.optional(t.boolean),
    useChevronArrow = t.optional(t.boolean),
    useBoldTitle = t.optional(t.boolean),
    requiredSectionEndRef = t.optional(t.union(t.table, t.callback))
})

var1.defaultProps = {
    margin = FitFrame.Rect.square(0)
}

function shouldCreateRowsForAgreementType(arg1, arg2): boolean
    local agreementType = arg1.agreementType
    local var2 = string.find(agreementType:lower(), "optional")

    return not not (tostring(arg2) == tostring("REQUIRED") and not var2 or tostring(arg2) == tostring("OPTIONAL") and var2)
end

function updateTable(arg1, id, arg2)
    local var2 = table.clone(arg1)
    var2[id] = arg2
    return var2
end

function sortAgreementsByType(agreements, agreementTypeOrder)
    local tbl1 = ({})
    for i, agreement in ipairs(agreements) do
        tbl1[agreement] = i
    end

    local var2 = table.clone(agreements)
    table.sort(var2, function(arg1, arg2): boolean
        local var3 = agreementTypeOrder[arg1.agreementType] or math.huge
        local var4 = agreementTypeOrder[arg2.agreementType] or math.huge

        if var3 == var4 then
            return tbl1[arg1] < tbl1[arg2]
        end

        return var3 < var4
    end)

    return var2
end

local function createContrastStrokeCheckbox(arg1, arg2, arg3)
    local color3 = arg1.Color.Stroke.Default.Color3
    local background = arg1.Color.ActionSubEmphasis.Background
    local createElement = Roact.createElement
    local str1 = "ImageButton"
    local tbl1 = {
        Size = UDim2.fromOffset(arg1.Size.Size_600, arg1.Size.Size_600),
        BackgroundColor3 = if arg2 then background.Color3 else Color3.new(1, 1, 1),
        BackgroundTransparency = if arg2 then background.Transparency else 1,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        [Roact.Event.Activated] = arg3
    }
    local tbl2 = {
        UICorner = Roact.createElement("UICorner", { CornerRadius = UDim.new(0, arg1.Radius.Small) }),
        UIStroke = 0,
        Check = 0
    }
    local createElement2 = Roact.createElement
    local str2 = "UIStroke"
    local tbl3 = { Color = 0, Transparency = 0, Thickness = 1 }
    if arg2 then
        color3 = background.Color3
    end

    tbl3.Color = color3
    tbl3.Transparency = if arg2 then background.Transparency else 0.6
    tbl2.UIStroke = createElement2(str2, tbl3)

    tbl2.Check = if arg2 then Roact.createElement(Icon, {
        name = Enums.IconName.Check,
        size = Enums.IconSize.Small,
        style = arg1.Color.ActionSubEmphasis.Foreground,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }) else nil
    return createElement(str1, tbl1, tbl2)
end

function var1.getListItemsWithCheckBoxes(arg1, _, layoutOrder, arg3, arg4, arg5, callback)
    local tbl1 = {}
    if arg1.props.agreementTypeOrder then
        tbl1 = sortAgreementsByType(arg1.props.agreements, arg1.props.agreementTypeOrder)
    else
        for _, agreement in pairs(arg1.props.agreements) do
            table.insert(tbl1, agreement)
        end
    end

    local offset = arg1.props.horizontalPadding or arg4.Size.Size_600
    local var2 = arg1.props.checkboxLabelGap or arg4.Size.Size_400
    local listItemHeight = arg1.props.listItemHeight or 55
    local xOffset = offset + arg4.Size.Size_600
    local xOffset2 = if arg1.props.listItemHeight then -arg4.Size.Size_600 else 0

    local tbl2 = {}
    local tbl3 = {}

    for _, value in ipairs(tbl1) do
        local agreementType = value.agreementType
        if UserAgreementUtils.CheckAgreementTypeExists(agreementType) then
            table.insert(tbl2, value)
        else
            table.insert(tbl3, value)
        end
    end

    local tbl4 = { true, false }
    local listItemsWithCheckBoxes = ({})

    for i, value in ipairs({ tbl2, tbl3 }) do
        for _, agreement in ipairs(value) do
            local agreementTypeExists = tbl4[i]
            local isChecked = arg5[agreement.id]
            if not shouldCreateRowsForAgreementType(agreement, arg3) then
                continue
            end

            layoutOrder += 1

            local var5 = "Item." .. agreement.id
            local createElement = Roact.createElement
            local str1 = "Frame"
            local tbl5 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
                LayoutOrder = layoutOrder
            }
            local tbl6 = {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder
                    }
                ),
                CheckboxFrame = 0,
                AgreementRow = 0
            }

            local createElement2 = Roact.createElement
            local str2 = "Frame"
            local tbl7 = {
                BackgroundTransparency = 1,
                Size = UDim2.new(0, xOffset, 1, 0),
                LayoutOrder = 0
            }

            local tbl8 = {
                Padding = Roact.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0, offset),
                    PaddingTop = UDim.new(0, if arg1.props.listItemHeight then 0 else arg4.Size.Size_300)
                }),
                Layout = if arg1.props.listItemHeight then Roact.createElement("UIListLayout", { VerticalAlignment = Enum.VerticalAlignment.Center }) else nil,
                Checkbox = 0
            }
            local contrastStrokeCheckbox

            if arg1.props.useContrastUncheckedCheckbox then
                contrastStrokeCheckbox = createContrastStrokeCheckbox(arg4, isChecked, function()
                    local bool2 = not isChecked

                    local var6 = updateTable(arg5, agreement.id, bool2)

                    callback(var6, agreement.id, bool2)
                end)
            else
                local createElement3 = Roact.createElement
                local var6 = Checkbox
                local tbl9 = {
                    Size = UDim2.new(1, 0, 1, 0),
                    label = "",
                    isChecked = isChecked,
                    onActivated = 0
                }

                function tbl9.onActivated()
                    local bool2 = not isChecked

                    local var7 = updateTable(arg5, agreement.id, bool2)

                    callback(var7, agreement.id, bool2)
                end

                contrastStrokeCheckbox = createElement3(var6, tbl9)
            end

            tbl8.Checkbox = contrastStrokeCheckbox
            tbl6.CheckboxFrame = createElement2(str2, tbl7, tbl8)

            tbl6.AgreementRow = Roact.createElement(UserAgreementsListItem, {
                LayoutOrder = layoutOrder,
                Size = if GetFFlagVngTOSRevisedEnabled() then nil else UDim2.new(1, xOffset2, 0, listItemHeight),
                minHeight = if GetFFlagVngTOSRevisedEnabled() then listItemHeight else nil,
                widthOffset = if GetFFlagVngTOSRevisedEnabled() then xOffset2 else nil,
                agreement = agreement,
                agreementTitleKey = arg1.props.agreementTitleKeys and arg1.props.agreementTitleKeys[agreement.agreementType],
                agreementTypeExists = agreementTypeExists,
                margin = FitFrame.Rect.quad(0, offset, 0, var2),
                hideLink = true,
                checkBoxPresent = true,
                useMutedText = arg1.props.useMutedCheckboxText,
                useExternalLinkArrow = arg1.props.useExternalLinkArrowForAgreementRows
            })
            listItemsWithCheckBoxes[var5] = createElement(str1, tbl5, tbl6)
        end
    end

    return listItemsWithCheckBoxes
end

function getTableCount(listItems): number
    local num1 = 0
    for _ in pairs(listItems) do
        num1 += 1
    end
    return num1
end

function setLayoutOrder(arg1, arg2)
    assert(type(arg2) == "number", "Expected 'start' to be a number")

    local num1 = 0
    local result = {}
    for _, value in pairs(arg1) do
        for k in pairs(value.props) do
            if k == "LayoutOrder" then
                num1 += 1
                value.props.LayoutOrder = arg2 + num1
                table.insert(result, value)
            end
        end
    end

    return result
end

local function setLayoutOrderPreservingExistingOrder<T>(arg1: T, num1: number): T
    local tbl1 = {}
    for _, value in pairs(arg1) do
        if value.props and value.props.LayoutOrder ~= nil then
            table.insert(tbl1, value)
        end
    end
    table.sort(tbl1, function(arg2, arg3): boolean
        return arg2.props.LayoutOrder < arg3.props.LayoutOrder
    end)
    for i, value in ipairs(tbl1) do
        value.props.LayoutOrder = num1 + i
    end

    return arg1
end

function var1.getListItems(arg1, _)
    local margin = arg1.props.margin
    local agreements = arg1.props.agreements

    local tbl1 = {}
    local tbl2 = {}

    for _, agreement in ipairs(agreements) do
        local agreementType = agreement.agreementType
        if UserAgreementUtils.CheckAgreementTypeExists(agreementType) then
            table.insert(tbl1, agreement)
        else
            table.insert(tbl2, agreement)
        end
    end

    local tbl3 = { true, false }
    local num1 = 0
    local listItems = ({})

    for i, value in ipairs({ tbl1, tbl2 }) do
        for _, agreement in ipairs(value) do
            local agreementTypeExists = tbl3[i]

            num1 += 1

            if bool1 then
                table.insert(
                    listItems,
                    (Roact.createElement(UserAgreementsListItem, {
                        LayoutOrder = num1,
                        Size = if GetFFlagVngTOSRevisedEnabled() then nil else UDim2.new(1, 0, 0, 55),
                        minHeight = if GetFFlagVngTOSRevisedEnabled() then 55 else nil,
                        agreement = agreement,
                        agreementTypeExists = agreementTypeExists,
                        margin = FitFrame.Rect.quad(0, margin.right, 0, margin.left),
                        useChevronArrow = arg1.props.useChevronArrow,
                        useBoldTitle = arg1.props.useBoldTitle
                    }))
                )
            else
                local var3 = "Item." .. agreement.id
                listItems[var3] = Roact.createElement(UserAgreementsListItem, {
                    LayoutOrder = num1,
                    Size = if GetFFlagVngTOSRevisedEnabled() then nil else UDim2.new(1, 0, 0, 55),
                    minHeight = if GetFFlagVngTOSRevisedEnabled() then 55 else nil,
                    agreement = agreement,
                    agreementTypeExists = agreementTypeExists,
                    margin = FitFrame.Rect.quad(0, margin.right, 0, margin.left),
                    useChevronArrow = arg1.props.useChevronArrow,
                    useBoldTitle = arg1.props.useBoldTitle
                })
            end
        end
    end
    return listItems
end

function var1.checkBoxPropsExist(arg1): boolean
    return not (arg1.props.checkBoxStates == nil or arg1.props.setCheckBoxStates == nil) and arg1.props.isAgreeAllChecked ~= nil
end

function var1.shouldReturnScrollableFrame(arg1)
    local useScrollableFrame = arg1.props.useScrollableFrame or false
    return FFlagEnableModularizedUserAgreementsList and useScrollableFrame
end

function var1.render(arg1)
    return withStyle(function(arg2)
        local theme = arg2.Theme
        local layoutOrder = arg1.props.LayoutOrder
        local margin = arg1.props.margin
        local listItems = arg1:getListItems(theme)

        if not arg1:shouldReturnScrollableFrame() then
            return Roact.createElement(FitFrame.FitFrameVertical, {
                LayoutOrder = layoutOrder,
                BackgroundTransparency = 1,
                width = UDim.new(1, 0),
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                margin = FitFrame.Rect.quad(margin.top, 0, margin.bottom, 0)
            }, listItems)
        end

        local separateRequiredOptional = arg1.props.separateRequiredOptional or false
        local verticalSpaceOffset = arg1.props.verticalSpaceOffset or 0
        local tokens = arg2.Tokens

        local tbl1 = {
            required = "CommonUI.UserAgreements.Popup.Agreement.Required",
            optional = "CommonUI.UserAgreements.Popup.Agreement.Optional"
        }

        local tbl2 = {}
        local var2

        if arg1:checkBoxPropsExist() then
            var2 = arg1:getListItemsWithCheckBoxes(theme, 0, "REQUIRED", tokens, arg1.props.checkBoxStates, arg1.props.setCheckBoxStates)

            tbl2 = arg1:getListItemsWithCheckBoxes(
                theme,
                getTableCount(listItems),
                "OPTIONAL",
                tokens,
                arg1.props.checkBoxStates,
                arg1.props.setCheckBoxStates
            )
        else
            var2 = arg1:getListItems(theme)
        end

        local var3, var4

        if arg1.props.agreementTypeOrder then
            var3 = setLayoutOrderPreservingExistingOrder(var2, 1)
            var4 = setLayoutOrderPreservingExistingOrder(tbl2, getTableCount(listItems) + 4)
        else
            var3 = setLayoutOrder(var2, 1)
            var4 = setLayoutOrder(tbl2, getTableCount(listItems) + 4)
        end

        local disableInnerScrolling = arg1.props.disableInnerScrolling or false
        local str1 = if disableInnerScrolling then "Frame" else "ScrollingFrame"
        local tbl3 = {
            LayoutOrder = layoutOrder,
            Size = if disableInnerScrolling then UDim2.new(1, 0, 0, 0) else UDim2.new(1, 0, 1, -verticalSpaceOffset),
            AutomaticSize = if disableInnerScrolling then Enum.AutomaticSize.Y else nil,
            BackgroundTransparency = 1,
            ScrollingEnabled = not disableInnerScrolling or nil,
            BorderSizePixel = 0,
            CanvasSize = if disableInnerScrolling then nil else UDim2.new(1, 0, 1, 0),
            ScrollingDirection = if disableInnerScrolling then nil else Enum.ScrollingDirection.Y,
            ScrollBarThickness = if disableInnerScrolling then nil else 2
        }

        return withLocalization(tbl1)(function(arg3)
            local createElement = Roact.createElement
            local str2 = str1
            local tbl4 = tbl3
            local tbl5 = {
                UIListLayout = Roact.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
                RequiredTitleText = 0,
                ItemsRequired = 0,
                RequiredSectionEnd = 0,
                OptionalTitleText = 0,
                OptionalItems = 0
            }

            local var5 = separateRequiredOptional

            if var5 then
                local createElement2 = Roact.createElement
                local str3 = "Frame"
                local tbl6 = {
                    LayoutOrder = 0,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1
                }
                local tbl7 = {
                    Padding = Roact.createElement("UIPadding", {
                        PaddingLeft = UDim.new(0, arg1.props.horizontalPadding or tokens.Size.Size_600),
                        PaddingTop = UDim.new(0, if disableInnerScrolling then 0 else tokens.Size.Size_200),
                        PaddingBottom = UDim.new(0, if arg1.props.listItemHeight then tokens.Size.Size_300 else tokens.Size.Size_200)
                    }),
                    TextLabel = 0
                }
                local element

                if arg1.props.useLabelMediumSectionTitles then
                    element = Roact.createElement(
                        FoundationText,
                        {
                            tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                            Text = arg3.required
                        }
                    )
                else
                    element = Roact.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        Text = arg3.required,
                        TextSize = tokens.FontSize.FontSize_400,
                        TextColor3 = tokens.Color.Content.Emphasis.Color3,
                        TextTransparency = arg2.Theme.TextDefault.Transparency,
                        FontFace = normalizeFontFace(tokens.Typography.HeadingSmall.Font),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        TextWrapped = true,
                        Size = UDim2.new(1, 0, 0, 0)
                    })
                end

                tbl7.TextLabel = element
                var5 = createElement2(str3, tbl6, tbl7)
            end

            tbl5.RequiredTitleText = var5

            tbl5.ItemsRequired = Roact.createFragment(var3)
            local element = if arg1.props.requiredSectionEndRef then Roact.createElement("Frame", {
                LayoutOrder = getTableCount(listItems) + 1,
                Size = UDim2.new(1, 0, 0, 0),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                [Roact.Ref] = arg1.props.requiredSectionEndRef
            }) else nil
            tbl5.RequiredSectionEnd = element

            local var6 = separateRequiredOptional

            if var6 then
                local createElement2 = Roact.createElement
                local str3 = "Frame"
                local tbl6 = {
                    LayoutOrder = getTableCount(listItems) + 2,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1
                }
                local tbl7 = {
                    Padding = Roact.createElement("UIPadding", {
                        PaddingLeft = UDim.new(0, arg1.props.horizontalPadding or tokens.Size.Size_600),
                        PaddingTop = UDim.new(0, if arg1.props.listItemHeight then tokens.Size.Size_500 else tokens.Size.Size_200),
                        PaddingBottom = UDim.new(0, if arg1.props.listItemHeight then tokens.Size.Size_300 else tokens.Size.Size_200)
                    }),
                    TextLabel = 0
                }
                local element2

                if arg1.props.useLabelMediumSectionTitles then
                    element2 = Roact.createElement(
                        FoundationText,
                        {
                            tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                            Text = arg3.optional
                        }
                    )
                else
                    element2 = Roact.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        Text = arg3.optional,
                        TextSize = tokens.FontSize.FontSize_400,
                        TextColor3 = tokens.Color.Content.Emphasis.Color3,
                        TextTransparency = arg2.Theme.TextDefault.Transparency,
                        FontFace = normalizeFontFace(tokens.Typography.HeadingSmall.Font),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        TextWrapped = true,
                        Size = UDim2.new(1, 0, 0, 0)
                    })
                end

                tbl7.TextLabel = element2
                var6 = createElement2(str3, tbl6, tbl7)
            end

            tbl5.OptionalTitleText = var6

            tbl5.OptionalItems = separateRequiredOptional and Roact.createFragment(var4)
            return createElement(str2, tbl4, tbl5)
        end)
    end)
end

return var1
