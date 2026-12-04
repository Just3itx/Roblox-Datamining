-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:58Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarWorkshopParent = AvatarWorkshop.Parent

local _AvatarInventory = require(AvatarWorkshopParent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)

local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local engineFeature = game:GetEngineFeature("EnableFacsDisableOverride2")

local function toVector3(tbl1) -- Luacid: Inlined by compiler; 3 call sites recovered
    if not tbl1 then
        return nil
    end

    return Vector3.new(tbl1.X, tbl1.Y, tbl1.Z)
end

local function applyHeadMeta(arg1, meta) -- Luacid: Inlined by compiler; 1 call site recovered
    if engineFeature then
        arg1.StaticFacialAnimation = (if meta then meta.staticFacialAnimation else nil) == true
    end

    local headShape = if meta then meta.headShape else nil
    local headPartDescription = HumanoidDescriptionAssets.getHeadPartDescription(arg1)
    if headPartDescription then
        headPartDescription.HeadShape = if headShape == nil or headShape == "Default" then "" else headShape
    end
end

local function wearOutfitAssets(arg1, arg2)
    local accessories = HumanoidDescriptionAssets.getAccessories(arg1)
    local id = nil
    for _, asset in arg2.assets do
        local var1 = assetTypeFromId[asset.assetType.id]
        if var1 == nil then
            continue
        end
        if var1 == Enum.AvatarAssetType.Gear then
            id = asset.id
        else
            local meta = asset.meta
            local order = if meta then meta.order else nil
            local accessoryInfo = HumanoidDescriptionAssets.createAccessoryInfo(asset.id, var1, order)
            if accessoryInfo then
                if meta then
                    accessoryInfo.Position = toVector3(meta.position)
                    accessoryInfo.Rotation = toVector3(meta.rotation)
                    accessoryInfo.Scale = toVector3(meta.scale)
                end
                table.insert(accessories, accessoryInfo)
            elseif HumanoidDescriptionAssets.setPropertyAsset(arg1, var1, asset.id) then
                if var1 == Enum.AvatarAssetType.Head or var1 == Enum.AvatarAssetType.DynamicHead then
                    applyHeadMeta(arg1, meta)
                end
            else
                HumanoidDescriptionAssets.addChildAsset(arg1, var1, asset.id, order)
            end
        end
    end

    arg1:SetAccessories(accessories, true)
    return id
end

return wearOutfitAssets
