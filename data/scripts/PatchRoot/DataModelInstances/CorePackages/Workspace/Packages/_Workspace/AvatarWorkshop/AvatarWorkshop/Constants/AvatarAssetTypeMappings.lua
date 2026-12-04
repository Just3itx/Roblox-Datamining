-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:42Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local assetTypeToAccessoryType = {
    [Enum.AvatarAssetType.Hat] = Enum.AccessoryType.Hat,
    [Enum.AvatarAssetType.HairAccessory] = Enum.AccessoryType.Hair,
    [Enum.AvatarAssetType.FaceAccessory] = Enum.AccessoryType.Face,
    [Enum.AvatarAssetType.NeckAccessory] = Enum.AccessoryType.Neck,
    [Enum.AvatarAssetType.ShoulderAccessory] = Enum.AccessoryType.Shoulder,
    [Enum.AvatarAssetType.FrontAccessory] = Enum.AccessoryType.Front,
    [Enum.AvatarAssetType.BackAccessory] = Enum.AccessoryType.Back,
    [Enum.AvatarAssetType.WaistAccessory] = Enum.AccessoryType.Waist,
    [Enum.AvatarAssetType.TShirtAccessory] = Enum.AccessoryType.TShirt,
    [Enum.AvatarAssetType.ShirtAccessory] = Enum.AccessoryType.Shirt,
    [Enum.AvatarAssetType.PantsAccessory] = Enum.AccessoryType.Pants,
    [Enum.AvatarAssetType.JacketAccessory] = Enum.AccessoryType.Jacket,
    [Enum.AvatarAssetType.SweaterAccessory] = Enum.AccessoryType.Sweater,
    [Enum.AvatarAssetType.ShortsAccessory] = Enum.AccessoryType.Shorts,
    [Enum.AvatarAssetType.LeftShoeAccessory] = Enum.AccessoryType.LeftShoe,
    [Enum.AvatarAssetType.RightShoeAccessory] = Enum.AccessoryType.RightShoe,
    [Enum.AvatarAssetType.DressSkirtAccessory] = Enum.AccessoryType.DressSkirt,
    [Enum.AvatarAssetType.EyebrowAccessory] = Enum.AccessoryType.Eyebrow,
    [Enum.AvatarAssetType.EyelashAccessory] = Enum.AccessoryType.Eyelash
}

local layeredClothingOrder = {
    [Enum.AvatarAssetType.EyebrowAccessory] = 0,
    [Enum.AvatarAssetType.EyelashAccessory] = 1,
    [Enum.AvatarAssetType.LeftShoeAccessory] = 5,
    [Enum.AvatarAssetType.RightShoeAccessory] = 5,
    [Enum.AvatarAssetType.PantsAccessory] = 6,
    [Enum.AvatarAssetType.ShortsAccessory] = 7,
    [Enum.AvatarAssetType.DressSkirtAccessory] = 8,
    [Enum.AvatarAssetType.TShirtAccessory] = 9,
    [Enum.AvatarAssetType.ShirtAccessory] = 10,
    [Enum.AvatarAssetType.SweaterAccessory] = 11,
    [Enum.AvatarAssetType.JacketAccessory] = 12,
    [Enum.AvatarAssetType.HairAccessory] = 13
}

local assetTypeToMakeupType = {
    [Enum.AvatarAssetType.FaceMakeup] = Enum.MakeupType.Face,
    [Enum.AvatarAssetType.LipMakeup] = Enum.MakeupType.Lip,
    [Enum.AvatarAssetType.EyeMakeup] = Enum.MakeupType.Eye
}

local layeredMakeupOrder = {
    [Enum.AvatarAssetType.FaceMakeup] = 0,
    [Enum.AvatarAssetType.LipMakeup] = 1,
    [Enum.AvatarAssetType.EyeMakeup] = 2
}

local spawnEffectAssetType = Enum.AvatarAssetType:FromValue(97)

local assetTypeFromId = {}
for _, enumItem in Enum.AvatarAssetType:GetEnumItems() do
    assetTypeFromId[enumItem.Value] = enumItem
end

return {
    assetTypeToAccessoryType = assetTypeToAccessoryType,
    layeredClothingOrder = layeredClothingOrder,
    assetTypeToMakeupType = assetTypeToMakeupType,
    layeredMakeupOrder = layeredMakeupOrder,
    spawnEffectAssetType = spawnEffectAssetType,
    assetTypeFromId = assetTypeFromId
}
