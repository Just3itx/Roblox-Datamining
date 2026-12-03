-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:28Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local ChipGroupVariant = require(Foundation.Enums.ChipGroupVariant)

local ChipSize = require(Foundation.Enums.ChipSize)

local _ChipVariant = require(Foundation.Enums.ChipVariant)

local _Accessory = require(Foundation.Components.Chip.Accessory)

local Chip = require(Foundation.Components.Chip)
local OverflowScrollContainer = require(Foundation.Components.OverflowScrollContainer)
local _Types = require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useChipGroupVariants = require(Foundation.Components.ChipGroup.useChipGroupVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local tbl1 = {
    size = ChipSize.Medium,
    variant = ChipGroupVariant.Row,
    testId = "--foundation-chip-group"
}

return React.memo(React.forwardRef(function(arg1, ref) -- name: ChipGroup
    local var1 = withDefaults(arg1, tbl1)
    local var2 = useTokens()

    local var3 = useChipGroupVariants(var2, var1.variant, var1.size)
    local size = var1.size
    local tbl2 = ({})
    for layoutOrder, chip in var1.chips do
        local str1 = `Chip{layoutOrder}`
        tbl2[str1] = React.createElement(Chip, {
            text = chip.text,
            leading = chip.leading,
            trailing = chip.trailing,
            onActivated = chip.onActivated,
            isChecked = chip.isChecked,
            variant = chip.variant,
            size = size,
            LayoutOrder = layoutOrder,
            testId = `{var1.testId}--chip-{layoutOrder}`
        })
    end

    local chipContainer = React.createElement(View, {
        tag = "auto-xy",
        layout = {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, var3.gap),
            Wraps = var3.isWrapped
        }
    }, tbl2)

    if var3.isWrapped then
        return React.createElement(
            View,
            withCommonProps(var1, { tag = "size-full-0 auto-y", ref = ref }),
            { ChipContainer = chipContainer }
        )
    end

    return React.createElement(
        OverflowScrollContainer,
        withCommonProps(var1, { size = var1.size, ref = ref }),
        { ChipContainer = chipContainer }
    )
end))
