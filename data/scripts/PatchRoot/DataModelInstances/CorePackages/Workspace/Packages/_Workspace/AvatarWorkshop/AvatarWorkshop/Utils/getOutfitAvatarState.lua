-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarWorkshopParent = AvatarWorkshop.Parent

local _AvatarInventory = require(AvatarWorkshopParent.DataHydration.AvatarInventory)
local _AvatarStateTypes = require(AvatarWorkshop.Stores.AvatarStateTypes)
local createAvatarStateFromOutfitDetail = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)

local tbl1 = ({})

local function getOutfitAvatarState(str1: string, outfitDetail)
    local var1 = tbl1[str1]
    if var1 and var1.outfitDetail == outfitDetail then
        return var1.avatarState
    end
    local avatarState = table.freeze(createAvatarStateFromOutfitDetail(outfitDetail))
    tbl1[str1] = { outfitDetail = outfitDetail, avatarState = avatarState }
    return avatarState
end

return getOutfitAvatarState
