-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarWorkshopParent = AvatarWorkshop.Parent

local AvatarExperienceModel = require(AvatarWorkshopParent.AvatarExperienceModel)
local _AvatarInventory = require(AvatarWorkshopParent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)

local InventoryOutfitType = AvatarExperienceModel.Enums.InventoryOutfitType
local InventoryTypeIdToInventoryOutfitType = AvatarExperienceModel.Constants.InventoryTypeIdToInventoryOutfitType
local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType
local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local tbl1 = {
    Enum.AvatarAssetType.Torso,
    Enum.AvatarAssetType.LeftArm,
    Enum.AvatarAssetType.RightArm,
    Enum.AvatarAssetType.LeftLeg,
    Enum.AvatarAssetType.RightLeg
}

local function isFullyQualifiedOutfit(arg1)
    local tbl2 = ({})
    for _, asset in arg1.assets do
        local var1 = assetTypeFromId[asset.assetType.id]
        if var1 then
            tbl2[var1] = true
        end
    end

    for _, avatarAssetType in tbl1 do
        if not tbl2[avatarAssetType] then
            return false
        end
    end
    for value in tbl2 do
        local var1 = assetTypeToAccessoryType[value]
        if var1 and var1 ~= Enum.AccessoryType.Hair or value == Enum.AvatarAssetType.Gear then
            return true
        end
    end
    return false
end

local function getOutfitKind(num1: number, arg1): string
    local var1 = InventoryTypeIdToInventoryOutfitType[tostring(num1)]

    if var1 == InventoryOutfitType.Avatar then
        return "EditableAvatar"
    end

    if isFullyQualifiedOutfit(arg1) then
        return "FullyQualifiedOutfit"
    end

    if var1 == InventoryOutfitType.DynamicHead then
        return "DynamicHead"
    end

    if var1 == InventoryOutfitType.Shoes then
        return "Shoes"
    end

    if var1 == InventoryOutfitType.Animations then
        return "Animations"
    end

    if var1 == InventoryOutfitType.PurchasedMakeup or var1 == InventoryOutfitType.CreatedMakeup then
        return "Makeup"
    end

    return "Other"
end

return getOutfitKind
