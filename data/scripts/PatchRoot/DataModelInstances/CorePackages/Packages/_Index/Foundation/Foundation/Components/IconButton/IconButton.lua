-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local BuilderIcons = require(FoundationParent.BuilderIcons)
local React = require(FoundationParent.React)
local uiblox = BuilderIcons.Migration.uiblox

local InputSize = require(Foundation.Enums.InputSize)

local FillBehavior = require(Foundation.Enums.FillBehavior)

local _IconSize = require(Foundation.Enums.IconSize)

local ButtonVariant = require(Foundation.Enums.ButtonVariant)

local ControlState = require(Foundation.Enums.ControlState)

local _Radius = require(Foundation.Enums.Radius)

local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local getIconScale = require(Foundation.Utility.getIconScale)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local isBuilderIcon = require(Foundation.Utility.isBuilderIcon)
local useIconButtonVariants = require(script.Parent.useIconButtonVariants)
local useIconSize = require(Foundation.Utility.useIconSize)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon

local devAssert = require(Foundation.Utility.devAssert)

local Constants = require(Foundation.Constants)

local IconButtonIndicator = require(script.Parent.IconButtonIndicator)
local Image = require(Foundation.Components.Image)
local Text = require(Foundation.Components.Text)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)

local tbl1 = {
    isDisabled = false,
    size = InputSize.Medium,
    width = UDim.new(0, 0),
    isCircular = false,
    variant = ButtonVariant.Utility,
    testId = "--foundation-icon-button"
}

return React.memo(React.forwardRef(function(arg1, ref) -- name: IconButton
    local var1 = withDefaults(arg1, tbl1)
    local var2 = useTokens()
    local var3 = usePresentationContext()

    local image = if typeof(var1.icon) == "table" then var1.icon.name else var1.icon
    local variant = if typeof(var1.icon) == "table" then var1.icon.variant else nil
    local var5, var6

    if isBuilderOrMigratedIcon(image) then
        var5 = nil
        var6 = 1
    else
        var5, var6 = getIconScale(image, var1.size)
    end

    local var7 = useIconButtonVariants

    local size = var1.size
    local variant2 = var1.variant
    local colorNamespace = if var3 then var3.colorNamespace else nil
    local var8 = var7(var2, size, variant2, colorNamespace)

    local size2 = var8.container.size
    local uDim = if var1.isCircular then UDim.new(0, var2.Radius.Circle) else UDim.new(0, var8.container.radius or var2.Radius.Large)
    local var9 = useIconSize(var1.size, isBuilderIcon(image), true)

    local cursor = React.useMemo(function()
        return {
            radius = uDim,
            offset = var2.Size.Size_150,
            borderWidth = var2.Stroke.Thicker
        }
    end, { var2, uDim })

    local bool1 = var1.fillBehavior == FillBehavior.Fill

    local bool2 = var1.width.Scale ~= 0 or var1.width.Offset ~= 0
    local x = if bool1 then UDim.new(1, 0) elseif bool2 then var1.width else size2.X
    devAssert(
        var1.indicator == nil or not (bool1 or bool2),
        "IconButton: indicator is only supported on square buttons; remove width and fillBehavior = Fill."
    )

    local controlState, var12 = React.useBinding(ControlState.Initialize)

    local createElement = React.createElement
    local var13 = View
    local var14 = withCommonProps
    local tbl2 = {
        onActivated = var1.onActivated,
        onStateChanged = 0,
        Size = 0,
        flexItem = 0,
        selection = 0,
        isDisabled = 0,
        stateLayer = 0,
        padding = 0,
        cornerRadius = 0,
        backgroundStyle = 0,
        stroke = 0,
        cursor = 0,
        GroupTransparency = 0,
        ref = 0
    }

    if not var1.indicator then
        var12 = nil
    end

    tbl2.onStateChanged = var12
    tbl2.Size = UDim2.new(x, UDim.new(0, size2.Y.Offset))
    local tbl3 = if var1.fillBehavior then {
        FlexMode = if var1.fillBehavior == FillBehavior.Fill then Enum.UIFlexMode.Fill else Enum.UIFlexMode.Shrink
    } else nil
    tbl2.flexItem = tbl3

    tbl2.selection = {
        Selectable = not var1.isDisabled and var1.Selectable,
        NextSelectionUp = var1.NextSelectionUp,
        NextSelectionDown = var1.NextSelectionDown,
        NextSelectionLeft = var1.NextSelectionLeft,
        NextSelectionRight = var1.NextSelectionRight
    }
    tbl2.isDisabled = var1.isDisabled
    tbl2.stateLayer = var8.container.stateLayer
    tbl2.padding = var8.container.padding
    tbl2.cornerRadius = uDim
    tbl2.backgroundStyle = var8.container.style
    tbl2.stroke = var8.container.stroke
    tbl2.cursor = cursor
    tbl2.GroupTransparency = if var1.isDisabled then Constants.DISABLED_TRANSPARENCY else nil
    tbl2.ref = ref
    local var15 = var14(var1, tbl2)

    local tbl4 = { Icon = 0, Indicator = 0 }
    local element

    if isBuilderOrMigratedIcon(image) then
        element = React.createElement(Text, {
            Text = if isMigrated(image) then uiblox[image].name else image,
            fontStyle = {
                Font = BuilderIcons.Font[if isMigrated(image) then uiblox[image].variant else variant or BuilderIcons.IconVariant.Regular],
                FontSize = var9.Y.Offset
            },
            tag = "position-center-center anchor-center-center",
            Size = var9,
            textStyle = var8.content.style,
            testId = `{var1.testId}--icon`
        })
    else
        local createElement2 = React.createElement
        local var16 = Image
        local tbl5 = {
            tag = "position-center-center anchor-center-center",
            Image = image,
            Size = 0,
            imageStyle = 0,
            scale = 0,
            testId = 0
        }

        if var5 then
            var9 = UDim2.fromOffset(var5.X, var5.Y)
        end

        tbl5.Size = var9

        tbl5.imageStyle = var8.content.style
        tbl5.scale = var6
        tbl5.testId = `{var1.testId}--image`
        element = createElement2(var16, tbl5)
    end

    tbl4.Icon = element
    local element2

    if var1.indicator and not var1.isDisabled then
        element2 = React.createElement(IconButtonIndicator, {
            indicator = var1.indicator,
            buttonSize = var1.size,
            buttonVariant = var1.variant,
            isCircular = var1.isCircular,
            buttonHalfSize = size2.Y.Offset / 2,
            buttonRadius = uDim.Offset,
            controlState = controlState,
            stateLayerMode = var8.container.stateLayer.mode,
            testId = var1.testId
        })
    else
        element2 = nil
    end

    tbl4.Indicator = element2
    return createElement(var13, var15, tbl4)
end))
