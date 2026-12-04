-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:36Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshopParent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(AvatarWorkshopParent.React)

local ItemSlotCardBase = require(script.Parent.ItemSlotCardBase)
local AssetSlot = require(script.Parent.AssetSlot)
local BodySlot = require(script.Parent.BodySlot)

local function ItemSlotCard(tbl1)
    local element = nil
    local bool1 = false
    if tbl1.slotType == "Asset" then
        local slotContent = tbl1.slotContent
        element = React.createElement(AssetSlot, { assetId = slotContent.assetId, placeholderIcon = slotContent.placeholderIcon })

        bool1 = slotContent.assetId == nil
    elseif tbl1.slotType == "Body" then
        local slotContent = tbl1.slotContent
        element = React.createElement(BodySlot, {
            head = slotContent.head,
            torso = slotContent.torso,
            rightArm = slotContent.rightArm,
            leftArm = slotContent.leftArm,
            rightLeg = slotContent.rightLeg,
            leftLeg = slotContent.leftLeg
        })
    end

    return React.createElement(ItemSlotCardBase, {
        title = tbl1.text,
        selected = tbl1.selected,
        transparent = bool1,
        onActivated = function()
            tbl1.onActivated(tbl1.id)
        end,
        LayoutOrder = tbl1.LayoutOrder
    }, { SlotContent = element })
end

return ItemSlotCard
