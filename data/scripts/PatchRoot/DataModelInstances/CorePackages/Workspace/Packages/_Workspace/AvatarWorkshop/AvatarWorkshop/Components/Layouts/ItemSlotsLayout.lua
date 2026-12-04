-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:39Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarWorkshopParent = AvatarWorkshop.Parent

local React = require(AvatarWorkshopParent.React)
local Foundation = require(AvatarWorkshopParent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Visibility = Foundation.Enums.Visibility

local ItemSlotCard = require(AvatarWorkshop.Components.ItemSlots.ItemSlotCard)

local function ItemSlotsLayout(tbl1)
    local var1 = useTokens()

    local tbl2 = {
        Padding = React.createElement("UIPadding", {
            PaddingTop = UDim.new(0, var1.Padding.Medium),
            PaddingBottom = UDim.new(0, var1.Padding.Medium),
            PaddingLeft = UDim.new(0, var1.Padding.XLarge),
            PaddingRight = UDim.new(0, var1.Padding.XLarge)
        })
    }

    for layoutOrder, slot in tbl1.slots do
        local str1 = tostring(slot.id)
        tbl2[str1] = React.createElement(ItemSlotCard, {
            id = slot.id,
            text = slot.text,
            slotType = slot.slotType,
            slotContent = slot.content,
            onActivated = tbl1.onSlotActivated,
            selected = slot.id == tbl1.activeSlotId,
            LayoutOrder = layoutOrder
        })
    end

    return React.createElement(Foundation.View, { tag = "col size-full" }, {
        SlotsContainer = React.createElement(
            Foundation.View,
            {
                tag = "size-full-0 auto-y bg-shift-100",
                LayoutOrder = 1,
                testId = tbl1.testId
            },
            {
                Slots = React.createElement(Foundation.ScrollView, {
                    tag = "size-full-0 auto-y",
                    layout = {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, var1.Gap.Small),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    },
                    scroll = {
                        AutomaticSize = Enum.AutomaticSize.Y,
                        AutomaticCanvasSize = Enum.AutomaticSize.X,
                        CanvasSize = UDim2.fromScale(0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.X,
                        scrollBarVisibility = Visibility.None
                    }
                }, tbl2)
            }
        ),
        ContentContainer = React.createElement(Foundation.View, { tag = "grow size-full-0", LayoutOrder = 2 }, { tbl1.children })
    })
end

return ItemSlotsLayout
