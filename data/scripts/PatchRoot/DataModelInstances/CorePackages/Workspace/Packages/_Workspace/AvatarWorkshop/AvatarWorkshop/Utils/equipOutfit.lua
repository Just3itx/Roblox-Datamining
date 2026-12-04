-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarWorkshopParent = AvatarWorkshop.Parent

local _AvatarInventory = require(AvatarWorkshopParent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local _AvatarStateTypes = require(AvatarWorkshop.Stores.AvatarStateTypes)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local createAvatarStateFromOutfitDetail = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)
local _getOutfitKind = require(AvatarWorkshop.Utils.getOutfitKind)
local wearOutfitAssets = require(AvatarWorkshop.Utils.wearOutfitAssets)

local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local tbl1 = {
    Enum.AvatarAssetType.Head,
    Enum.AvatarAssetType.DynamicHead,
    Enum.AvatarAssetType.EyebrowAccessory,
    Enum.AvatarAssetType.EyelashAccessory,
    Enum.AvatarAssetType.MoodAnimation
}

local tbl2 = {
    Enum.AvatarAssetType.EyebrowAccessory,
    Enum.AvatarAssetType.EyelashAccessory,
    Enum.AvatarAssetType.FaceMakeup,
    Enum.AvatarAssetType.EyeMakeup,
    Enum.AvatarAssetType.LipMakeup
}

local function equipWithFullReset(arg1, arg2, arg3)
    local avatarStateFromOutfitDetail = createAvatarStateFromOutfitDetail(arg2)
    local humanoidDescription = avatarStateFromOutfitDetail.humanoidDescription
    local humanoidDescription2 = arg1.humanoidDescription
    humanoidDescription:SetEmotes(humanoidDescription2:GetEmotes())
    humanoidDescription:SetEquippedEmotes(humanoidDescription2:GetEquippedEmotes())
    local spawnEffect = HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription2)
    if spawnEffect and HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription) == nil then
        spawnEffect:Clone().Parent = humanoidDescription
    end
    if arg3 == "FullyQualifiedOutfit" then
        humanoidDescription.HeadColor = humanoidDescription2.HeadColor
        humanoidDescription.TorsoColor = humanoidDescription2.TorsoColor
        humanoidDescription.LeftArmColor = humanoidDescription2.LeftArmColor
        humanoidDescription.RightArmColor = humanoidDescription2.RightArmColor
        humanoidDescription.LeftLegColor = humanoidDescription2.LeftLegColor
        humanoidDescription.RightLegColor = humanoidDescription2.RightLegColor
    end
    return avatarStateFromOutfitDetail
end

local function mergeOutfit(arg1, arg2, arg3)
    local tbl3 = {}
    local bool1 = false
    for _, asset in arg2.assets do
        local var1 = assetTypeFromId[asset.assetType.id]
        if not var1 then
            continue
        end

        table.insert(tbl3, var1)
        if var1 == Enum.AvatarAssetType.Head or var1 == Enum.AvatarAssetType.DynamicHead then
            bool1 = true
        end
    end

    if bool1 or arg3 == "DynamicHead" then
        table.move(tbl1, 1, #tbl1, #tbl3 + 1, tbl3)
    end
    if arg3 == "DynamicHead" then
        table.insert(tbl3, Enum.AvatarAssetType.Face)
    elseif arg3 == "Makeup" then
        table.move(tbl2, 1, #tbl2, #tbl3 + 1, tbl3)
    end

    local humanoidDescription = arg1.humanoidDescription:Clone()
    HumanoidDescriptionAssets.clearAssetTypes(humanoidDescription, tbl3)
    local gearId = wearOutfitAssets(humanoidDescription, arg2)
    return {
        humanoidDescription = humanoidDescription,
        rigType = arg1.rigType,
        gearId = gearId or arg1.gearId
    }
end

local function equipOutfit(arg1, arg2, arg3)
    if arg3 == "EditableAvatar" or arg3 == "FullyQualifiedOutfit" then
        return (equipWithFullReset(arg1, arg2, arg3))
    end
    return (mergeOutfit(arg1, arg2, arg3))
end

return equipOutfit
