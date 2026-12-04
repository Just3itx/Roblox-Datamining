-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarWorkshopParent = AvatarWorkshop.Parent

local _AvatarInventory = require(AvatarWorkshopParent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)

local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType
local layeredClothingOrder = AvatarAssetTypeMappings.layeredClothingOrder
local assetTypeToMakeupType = AvatarAssetTypeMappings.assetTypeToMakeupType
local layeredMakeupOrder = AvatarAssetTypeMappings.layeredMakeupOrder
local spawnEffectAssetType = AvatarAssetTypeMappings.spawnEffectAssetType

local tbl1 = {
    Enum.AvatarAssetType.Shirt,
    Enum.AvatarAssetType.Pants,
    Enum.AvatarAssetType.TShirt,
    Enum.AvatarAssetType.Face,
    Enum.AvatarAssetType.Head,
    Enum.AvatarAssetType.Torso,
    Enum.AvatarAssetType.LeftArm,
    Enum.AvatarAssetType.RightArm,
    Enum.AvatarAssetType.LeftLeg,
    Enum.AvatarAssetType.RightLeg,
    Enum.AvatarAssetType.IdleAnimation,
    Enum.AvatarAssetType.WalkAnimation,
    Enum.AvatarAssetType.RunAnimation,
    Enum.AvatarAssetType.JumpAnimation,
    Enum.AvatarAssetType.FallAnimation,
    Enum.AvatarAssetType.ClimbAnimation,
    Enum.AvatarAssetType.SwimAnimation,
    Enum.AvatarAssetType.MoodAnimation
}

local function getPropertyAsset(arg1, avatarAssetType)
    if avatarAssetType == Enum.AvatarAssetType.Shirt then
        return arg1.Shirt
    end

    if avatarAssetType == Enum.AvatarAssetType.Pants then
        return arg1.Pants
    end

    if avatarAssetType == Enum.AvatarAssetType.TShirt then
        return arg1.GraphicTShirt
    end

    if avatarAssetType == Enum.AvatarAssetType.Face then
        return arg1.Face
    end

    if avatarAssetType == Enum.AvatarAssetType.Head or avatarAssetType == Enum.AvatarAssetType.DynamicHead then
        return arg1.Head
    end

    if avatarAssetType == Enum.AvatarAssetType.Torso then
        return arg1.Torso
    end

    if avatarAssetType == Enum.AvatarAssetType.LeftArm then
        return arg1.LeftArm
    end

    if avatarAssetType == Enum.AvatarAssetType.RightArm then
        return arg1.RightArm
    end

    if avatarAssetType == Enum.AvatarAssetType.LeftLeg then
        return arg1.LeftLeg
    end

    if avatarAssetType == Enum.AvatarAssetType.RightLeg then
        return arg1.RightLeg
    end

    if avatarAssetType == Enum.AvatarAssetType.IdleAnimation then
        return arg1.IdleAnimation
    end

    if avatarAssetType == Enum.AvatarAssetType.WalkAnimation then
        return arg1.WalkAnimation
    end

    if avatarAssetType == Enum.AvatarAssetType.RunAnimation then
        return arg1.RunAnimation
    end

    if avatarAssetType == Enum.AvatarAssetType.JumpAnimation then
        return arg1.JumpAnimation
    end

    if avatarAssetType == Enum.AvatarAssetType.FallAnimation then
        return arg1.FallAnimation
    end

    if avatarAssetType == Enum.AvatarAssetType.ClimbAnimation then
        return arg1.ClimbAnimation
    end

    if avatarAssetType == Enum.AvatarAssetType.SwimAnimation then
        return arg1.SwimAnimation
    end

    if avatarAssetType == Enum.AvatarAssetType.MoodAnimation then
        return arg1.MoodAnimation
    end

    return nil
end

local function setPropertyAsset(arg1, avatarAssetType, num1: number)
    if avatarAssetType == Enum.AvatarAssetType.Shirt then
        arg1.Shirt = num1
    elseif avatarAssetType == Enum.AvatarAssetType.Pants then
        arg1.Pants = num1
    elseif avatarAssetType == Enum.AvatarAssetType.TShirt then
        arg1.GraphicTShirt = num1
    elseif avatarAssetType == Enum.AvatarAssetType.Face then
        arg1.Face = num1
    elseif avatarAssetType == Enum.AvatarAssetType.Head or avatarAssetType == Enum.AvatarAssetType.DynamicHead then
        arg1.Head = num1
    elseif avatarAssetType == Enum.AvatarAssetType.Torso then
        arg1.Torso = num1
    elseif avatarAssetType == Enum.AvatarAssetType.LeftArm then
        arg1.LeftArm = num1
    elseif avatarAssetType == Enum.AvatarAssetType.RightArm then
        arg1.RightArm = num1
    elseif avatarAssetType == Enum.AvatarAssetType.LeftLeg then
        arg1.LeftLeg = num1
    elseif avatarAssetType == Enum.AvatarAssetType.RightLeg then
        arg1.RightLeg = num1
    elseif avatarAssetType == Enum.AvatarAssetType.IdleAnimation then
        arg1.IdleAnimation = num1
    elseif avatarAssetType == Enum.AvatarAssetType.WalkAnimation then
        arg1.WalkAnimation = num1
    elseif avatarAssetType == Enum.AvatarAssetType.RunAnimation then
        arg1.RunAnimation = num1
    elseif avatarAssetType == Enum.AvatarAssetType.JumpAnimation then
        arg1.JumpAnimation = num1
    elseif avatarAssetType == Enum.AvatarAssetType.FallAnimation then
        arg1.FallAnimation = num1
    elseif avatarAssetType == Enum.AvatarAssetType.ClimbAnimation then
        arg1.ClimbAnimation = num1
    elseif avatarAssetType == Enum.AvatarAssetType.SwimAnimation then
        arg1.SwimAnimation = num1
    else
        if avatarAssetType ~= Enum.AvatarAssetType.MoodAnimation then
            return false
        end

        arg1.MoodAnimation = num1
    end
    return true
end

local function createAccessoryInfo(assetId: number, arg1, num1: number?) -- Luacid: Inlined by compiler; 1 call site recovered
    local accessoryType = assetTypeToAccessoryType[arg1]
    if accessoryType == nil then
        return nil
    end
    local order = num1 or layeredClothingOrder[arg1]
    return {
        AssetId = assetId,
        AccessoryType = accessoryType,
        IsLayered = order ~= nil,
        Order = order
    }
end

local function addChildAsset(arg1, arg2, assetId: number, order: number?)
    local makeupType = assetTypeToMakeupType[arg2]
    if makeupType then
        local makeupDescription = Instance.new("MakeupDescription")
        makeupDescription.MakeupType = makeupType
        makeupDescription.AssetId = assetId
        makeupDescription.Order = order or layeredMakeupOrder[arg2]
        makeupDescription.Parent = arg1
    else
        if spawnEffectAssetType == nil or arg2 ~= spawnEffectAssetType then
            return false
        end

        local avatarEffectDescription = Instance.new("AvatarEffectDescription")
        avatarEffectDescription.AssetId = assetId
        avatarEffectDescription.EffectType = Enum.AvatarEffectType.Spawn
        avatarEffectDescription.Parent = arg1
    end
    return true
end

local function isChildAssetType(arg1): boolean -- Luacid: Inlined by compiler; 3 call sites recovered
    return assetTypeToMakeupType[arg1] ~= nil or not (spawnEffectAssetType == nil) and arg1 == spawnEffectAssetType
end

local function getChildAssetIdOfType(arg1, arg2)
    if arg1:IsA("MakeupDescription") then
        return if arg1.MakeupType == assetTypeToMakeupType[arg2] then arg1.AssetId else nil
    end

    if not arg1:IsA("AvatarEffectDescription") then
        return nil
    end

    return if arg2 == spawnEffectAssetType and arg1.EffectType == Enum.AvatarEffectType.Spawn then arg1.AssetId else nil
end

local function getAccessories(arg1) -- Luacid: Inlined by compiler; 4 call sites recovered
    return arg1:GetAccessories(true)
end

return {
    addChildAsset = addChildAsset,
    clearAssetTypes = function(arg1, tbl2)
        local tbl3 = ({})
        for _, value in tbl2 do
            local var1 = assetTypeToAccessoryType[value]
            if var1 then
                tbl3[var1] = true
            elseif isChildAssetType(value) then
                for _, child in arg1:GetChildren() do
                    if getChildAssetIdOfType(child, value) then
                        child:Destroy()
                    end
                end
            else
                setPropertyAsset(arg1, value, 0)
            end
        end

        local tbl4 = {}

        for _, value in getAccessories(arg1) do
            if not tbl3[value.AccessoryType] then
                table.insert(tbl4, value)
            end
        end
        arg1:SetAccessories(tbl4, true)
    end,
    createAccessoryInfo = createAccessoryInfo,
    equipAsset = function(arg1, assetId: number, avatarAssetType)
        if isChildAssetType(avatarAssetType) then
            local tbl2 = {}
            for _, child in arg1:GetChildren() do
                local childAssetIdOfType = getChildAssetIdOfType(child, avatarAssetType)
                if childAssetIdOfType == assetId then
                    return false
                end

                if childAssetIdOfType then
                    table.insert(tbl2, child)
                end
            end
            for _, value in tbl2 do
                value:Destroy()
            end
            return (addChildAsset(arg1, avatarAssetType, assetId))
        end

        local accessoryInfo = createAccessoryInfo(assetId, avatarAssetType, false)

        if accessoryInfo == nil then
            if getPropertyAsset(arg1, avatarAssetType) == assetId then
                return false
            end
            return (setPropertyAsset(arg1, avatarAssetType, assetId))
        end

        local accessories = getAccessories(arg1)

        local bool1 = accessoryInfo.AccessoryType == Enum.AccessoryType.Hat
        local num1 = 0
        for _, value in accessories do
            if value.AssetId == assetId then
                return false
            end
            if value.AccessoryType == Enum.AccessoryType.Hat then
                num1 += 1
            end
        end

        local tbl2 = {}
        local var1 = if bool1 then math.max(num1 - 3 + 1, 0) else 0

        for _, value in accessories do
            if value.AccessoryType ~= accessoryInfo.AccessoryType then
                table.insert(tbl2, value)
            elseif bool1 then
                if not (var1 > 0) then
                    table.insert(tbl2, value)
                else
                    var1 -= 1
                end
            end
        end

        table.insert(tbl2, accessoryInfo)
        arg1:SetAccessories(tbl2, true)
        return true
    end,
    getAccessories = getAccessories,
    getEquippedAssetIds = function(arg1)
        local equippedAssetIds = {}

        for _, value in getAccessories(arg1) do
            table.insert(equippedAssetIds, value.AssetId)
        end
        for _, value in tbl1 do
            local propertyAsset = getPropertyAsset(arg1, value)
            if propertyAsset and propertyAsset ~= 0 then
                table.insert(equippedAssetIds, propertyAsset)
            end
        end
        for _, child in arg1:GetChildren() do
            if child:IsA("MakeupDescription") or child:IsA("AvatarEffectDescription") then
                table.insert(equippedAssetIds, child.AssetId)
            end
        end

        return equippedAssetIds
    end,
    getHeadPartDescription = function(arg1)
        for _, child in arg1:GetChildren() do
            if child:IsA("BodyPartDescription") and child.BodyPart == Enum.BodyPart.Head then
                return child
            end
        end
        return nil
    end,
    getSpawnEffect = function(arg1)
        for _, child in arg1:GetChildren() do
            if child:IsA("AvatarEffectDescription") and child.EffectType == Enum.AvatarEffectType.Spawn then
                return child
            end
        end
        return nil
    end,
    setEquippedEmotes = function(humanoidDescription, tbl2)
        local tbl3 = ({})
        local tbl4 = {}
        for _, value in tbl2 do
            local str1 = tostring(value.assetId)
            tbl3[str1] = { value.assetId }
            table.insert(tbl4, { Name = str1, Slot = value.position })
        end
        humanoidDescription:SetEmotes(tbl3)
        humanoidDescription:SetEquippedEmotes(tbl4)
    end,
    setPropertyAsset = setPropertyAsset,
    unequipAsset = function(arg1, assetId: number, avatarAssetType)
        if isChildAssetType(avatarAssetType) then
            for _, child in arg1:GetChildren() do
                if getChildAssetIdOfType(child, avatarAssetType) == assetId then
                    child:Destroy()
                    return true
                end
            end
            return false
        elseif assetTypeToAccessoryType[avatarAssetType] == nil then
            if getPropertyAsset(arg1, avatarAssetType) ~= assetId then
                return false
            end
            return (setPropertyAsset(arg1, avatarAssetType, 0))
        else
            local accessories = getAccessories(arg1)

            local tbl2 = {}
            for _, value in accessories do
                if value.AssetId ~= assetId then
                    table.insert(tbl2, value)
                end
            end
            if #tbl2 == #accessories then
                return false
            end
            arg1:SetAccessories(tbl2, true)
            return true
        end
    end
}
