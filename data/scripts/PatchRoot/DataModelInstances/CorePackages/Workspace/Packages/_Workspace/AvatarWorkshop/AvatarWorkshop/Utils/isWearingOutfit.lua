-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local _AvatarStateTypes = require(AvatarWorkshop.Stores.AvatarStateTypes)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local _getOutfitKind = require(AvatarWorkshop.Utils.getOutfitKind)

local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType

local engineFeature = game:GetEngineFeature("EnableFacsDisableOverride2")

local tbl1 = {
    [assetTypeToAccessoryType[Enum.AvatarAssetType.EyebrowAccessory]] = true,
    [assetTypeToAccessoryType[Enum.AvatarAssetType.EyelashAccessory]] = true
}

local function isSameNumber(num1: number?, num2: number?): boolean -- Luacid: Inlined by compiler; 54 call sites recovered
    if num1 == nil or num2 == nil then
        return num1 == num2
    end
    return math.abs(num1 - num2) < 0.001
end

local function isSameVector(vec1: vector?, vec2: vector?) -- Luacid: unused: defined but never referenced
    if vec1 == nil or vec2 == nil then
        return vec1 == vec2
    end
    local x = vec1.X
    local x2 = vec2.X
    local bool1 = if isSameNumber(x, nil) or isSameNumber(x2, nil) then x == x2 else math.abs(x - x2) < 0.001

    if bool1 then
        local y = vec1.Y
        local y2 = vec2.Y

        if isSameNumber(y, nil) or isSameNumber(y2, nil) then
            bool1 = y == y2
        else
            bool1 = math.abs(y - y2) < 0.001
        end

        if bool1 then
            local z = vec1.Z
            local z2 = vec2.Z

            if isSameNumber(z, nil) or isSameNumber(z2, nil) then
                return z == z2
            end
            bool1 = math.abs(z - z2) < 0.001
        end
    end

    return bool1
end

local function isSameAdjustment(arg1, arg2) -- Luacid: unused: defined but never referenced
    local position = arg1.Position
    local position2 = arg2.Position
    local bool1

    if position == nil or position2 == nil then
        bool1 = position == position2
    else
        local positionX = position.X
        local position2X = position2.X

        if isSameNumber(positionX, nil) or isSameNumber(position2X, nil) then
            bool1 = positionX == position2X
        else
            bool1 = math.abs(positionX - position2X) < 0.001
        end

        if bool1 then
            local positionY = position.Y
            local position2Y = position2.Y

            if isSameNumber(positionY, nil) or isSameNumber(position2Y, nil) then
                bool1 = positionY == position2Y
            else
                bool1 = math.abs(positionY - position2Y) < 0.001
            end

            if bool1 then
                local positionZ = position.Z
                local position2Z = position2.Z

                if isSameNumber(positionZ, nil) or isSameNumber(position2Z, nil) then
                    bool1 = positionZ == position2Z
                else
                    bool1 = math.abs(positionZ - position2Z) < 0.001
                end
            end
        end
    end

    if bool1 then
        local rotation = arg1.Rotation
        local rotation2 = arg2.Rotation

        if rotation == nil or rotation2 == nil then
            bool1 = rotation == rotation2
        else
            local rotationX = rotation.X
            local rotation2X = rotation2.X

            if isSameNumber(rotationX, nil) or isSameNumber(rotation2X, nil) then
                bool1 = rotationX == rotation2X
            else
                bool1 = math.abs(rotationX - rotation2X) < 0.001
            end

            if bool1 then
                local rotationY = rotation.Y
                local rotation2Y = rotation2.Y

                if isSameNumber(rotationY, nil) or isSameNumber(rotation2Y, nil) then
                    bool1 = rotationY == rotation2Y
                else
                    bool1 = math.abs(rotationY - rotation2Y) < 0.001
                end

                if bool1 then
                    local rotationZ = rotation.Z
                    local rotation2Z = rotation2.Z

                    if isSameNumber(rotationZ, nil) or isSameNumber(rotation2Z, nil) then
                        bool1 = rotationZ == rotation2Z
                    else
                        bool1 = math.abs(rotationZ - rotation2Z) < 0.001
                    end
                end
            end
        end

        if bool1 then
            local scale = arg1.Scale
            local scale2 = arg2.Scale

            if scale == nil or scale2 == nil then
                return scale == scale2
            end
            local scaleX = scale.X
            local scale2X = scale2.X

            if isSameNumber(scaleX, nil) or isSameNumber(scale2X, nil) then
                bool1 = scaleX == scale2X
            else
                bool1 = math.abs(scaleX - scale2X) < 0.001
            end

            if bool1 then
                local scaleY = scale.Y
                local scale2Y = scale2.Y

                if isSameNumber(scaleY, nil) or isSameNumber(scale2Y, nil) then
                    bool1 = scaleY == scale2Y
                else
                    bool1 = math.abs(scaleY - scale2Y) < 0.001
                end

                if bool1 then
                    local scaleZ = scale.Z
                    local scale2Z = scale2.Z

                    if isSameNumber(scaleZ, nil) or isSameNumber(scale2Z, nil) then
                        return scaleZ == scale2Z
                    end
                    bool1 = math.abs(scaleZ - scale2Z) < 0.001
                end
            end
        end
    end

    return bool1
end

local function getWornAssetIds(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    local wornAssetIds = ({})
    for _, value in HumanoidDescriptionAssets.getEquippedAssetIds(arg1.humanoidDescription) do
        wornAssetIds[value] = true
    end
    if arg1.gearId then
        wornAssetIds[arg1.gearId] = true
    end
    return wornAssetIds
end

local function getAccessoriesById(humanoidDescription) -- Luacid: Inlined by compiler; 2 call sites recovered
    local accessoriesById = {}
    for _, value in HumanoidDescriptionAssets.getAccessories(humanoidDescription) do
        accessoriesById[value.AssetId] = value
    end
    return accessoriesById
end

local function getLayeredClothingOrders(accessoriesById)
    local layeredClothingOrders = ({})
    for value, value2 in accessoriesById do
        if value2.IsLayered and value2.Order then
            layeredClothingOrders[value] = value2.Order
        end
    end
    return layeredClothingOrders
end

local function getMakeupOrders(humanoidDescription)
    local makeupOrders = {}
    for _, child in humanoidDescription:GetChildren() do
        if child:IsA("MakeupDescription") then
            makeupOrders[child.AssetId] = child.Order
        end
    end
    return makeupOrders
end

local function getMakeupIds(humanoidDescription, accessoriesById)
    local makeupIds = {}
    for value in getMakeupOrders(humanoidDescription) do
        table.insert(makeupIds, value)
    end
    for value, value2 in accessoriesById do
        if tbl1[value2.AccessoryType] then
            table.insert(makeupIds, value)
        end
    end
    return makeupIds
end

local function getHeadShape(humanoidDescription) -- Luacid: Inlined by compiler; 2 call sites recovered
    local headPartDescription = HumanoidDescriptionAssets.getHeadPartDescription(humanoidDescription)
    return if headPartDescription then headPartDescription.HeadShape else nil
end

local function keepsOrder(tbl2, tbl3)
    for value, value2 in tbl2 do
        local var1 = tbl3[value]
        if var1 == nil then
            continue
        end

        for value3, value4 in tbl2 do
            local var2 = tbl3[value3]
            if var2 ~= nil and value2 < value4 and var2 < var1 then
                return false
            end
        end
    end
    return true
end

local function isWearingOutfit(arg1, arg2, arg3)
    local humanoidDescription = arg1.humanoidDescription
    local humanoidDescription2 = arg3.humanoidDescription
    local wornAssetIds = getWornAssetIds(arg1)
    local wornAssetIds2 = getWornAssetIds(arg3)

    for k in wornAssetIds do
        if not wornAssetIds2[k] then
            return false
        end
    end
    if arg2 == "DynamicHead" then
        return humanoidDescription.Head ~= 0
    end

    local accessoriesById = getAccessoriesById(humanoidDescription)
    local accessoriesById2 = getAccessoriesById(humanoidDescription2)

    for value, value2 in accessoriesById do
        local var1 = accessoriesById2[value]
        if var1 == nil then
            return false
        end

        local value2Position = value2.Position
        local position = var1.Position
        local bool1

        if value2Position == nil or position == nil then
            bool1 = value2Position == position
        else
            local value2PositionX = value2Position.X
            local positionX = position.X

            if isSameNumber(value2PositionX, nil) or isSameNumber(positionX, nil) then
                bool1 = value2PositionX == positionX
            else
                bool1 = math.abs(value2PositionX - positionX) < 0.001
            end

            if bool1 then
                local value2PositionY = value2Position.Y
                local positionY = position.Y

                if isSameNumber(value2PositionY, nil) or isSameNumber(positionY, nil) then
                    bool1 = value2PositionY == positionY
                else
                    bool1 = math.abs(value2PositionY - positionY) < 0.001
                end

                if bool1 then
                    local value2PositionZ = value2Position.Z
                    local positionZ = position.Z

                    if isSameNumber(value2PositionZ, nil) or isSameNumber(positionZ, nil) then
                        bool1 = value2PositionZ == positionZ
                    else
                        bool1 = math.abs(value2PositionZ - positionZ) < 0.001
                    end
                end
            end
        end

        if bool1 then
            local rotation = value2.Rotation
            local rotation2 = var1.Rotation

            if rotation == nil or rotation2 == nil then
                bool1 = rotation == rotation2
            else
                local rotationX = rotation.X
                local rotation2X = rotation2.X

                if isSameNumber(rotationX, nil) or isSameNumber(rotation2X, nil) then
                    bool1 = rotationX == rotation2X
                else
                    bool1 = math.abs(rotationX - rotation2X) < 0.001
                end

                if bool1 then
                    local rotationY = rotation.Y
                    local rotation2Y = rotation2.Y

                    if isSameNumber(rotationY, nil) or isSameNumber(rotation2Y, nil) then
                        bool1 = rotationY == rotation2Y
                    else
                        bool1 = math.abs(rotationY - rotation2Y) < 0.001
                    end

                    if bool1 then
                        local rotationZ = rotation.Z
                        local rotation2Z = rotation2.Z

                        if isSameNumber(rotationZ, nil) or isSameNumber(rotation2Z, nil) then
                            bool1 = rotationZ == rotation2Z
                        else
                            bool1 = math.abs(rotationZ - rotation2Z) < 0.001
                        end
                    end
                end
            end

            if bool1 then
                local scale = value2.Scale
                local scale2 = var1.Scale

                if scale == nil or scale2 == nil then
                    bool1 = scale == scale2
                else
                    local scaleX = scale.X
                    local scale2X = scale2.X

                    if isSameNumber(scaleX, nil) or isSameNumber(scale2X, nil) then
                        bool1 = scaleX == scale2X
                    else
                        bool1 = math.abs(scaleX - scale2X) < 0.001
                    end

                    if bool1 then
                        local scaleY = scale.Y
                        local scale2Y = scale2.Y

                        if isSameNumber(scaleY, nil) or isSameNumber(scale2Y, nil) then
                            bool1 = scaleY == scale2Y
                        else
                            bool1 = math.abs(scaleY - scale2Y) < 0.001
                        end

                        if bool1 then
                            local scaleZ = scale.Z
                            local scale2Z = scale2.Z

                            if isSameNumber(scaleZ, nil) or isSameNumber(scale2Z, nil) then
                                bool1 = scaleZ == scale2Z
                            else
                                bool1 = math.abs(scaleZ - scale2Z) < 0.001
                            end
                        end
                    end
                end
            end
        end

        if not bool1 then
            return false
        end
    end

    if humanoidDescription.Head ~= 0
        and (getHeadShape(humanoidDescription) ~= getHeadShape(humanoidDescription2)
            or engineFeature and humanoidDescription.StaticFacialAnimation ~= humanoidDescription2.StaticFacialAnimation)
    then
        return false
    end

    if not (keepsOrder(getLayeredClothingOrders(accessoriesById), (getLayeredClothingOrders(accessoriesById2)))
        and keepsOrder(getMakeupOrders(humanoidDescription), (getMakeupOrders(humanoidDescription2)))) then
        return false
    end

    if arg2 ~= "EditableAvatar" and arg2 ~= "FullyQualifiedOutfit" then
        if arg2 == "Makeup" then
            for _, value in getMakeupIds(humanoidDescription2, accessoriesById2) do
                if not wornAssetIds[value] then
                    return false
                end
            end
        end
        return true
    end

    if arg3.rigType == arg1.rigType then
        local heightScale = humanoidDescription2.HeightScale
        local heightScale2 = humanoidDescription.HeightScale
        local bool1 = if isSameNumber(heightScale, nil) or isSameNumber(heightScale2, nil) then heightScale == heightScale2 else math.abs(heightScale - heightScale2) < 0.001

        if bool1 then
            local widthScale = humanoidDescription2.WidthScale
            local widthScale2 = humanoidDescription.WidthScale
            local bool2 = if isSameNumber(widthScale, nil) or isSameNumber(widthScale2, nil) then widthScale == widthScale2 else math.abs(widthScale - widthScale2) < 0.001

            if bool2 then
                local headScale = humanoidDescription2.HeadScale
                local headScale2 = humanoidDescription.HeadScale
                local bool3 = if isSameNumber(headScale, nil) or isSameNumber(headScale2, nil) then headScale == headScale2 else math.abs(headScale - headScale2) < 0.001

                if bool3 then
                    local depthScale = humanoidDescription2.DepthScale
                    local depthScale2 = humanoidDescription.DepthScale
                    local bool4 = if isSameNumber(depthScale, nil) or isSameNumber(depthScale2, nil) then depthScale == depthScale2 else math.abs(depthScale - depthScale2) < 0.001

                    if bool4 then
                        local proportionScale = humanoidDescription2.ProportionScale
                        local proportionScale2 = humanoidDescription.ProportionScale
                        local bool5 = if isSameNumber(proportionScale, nil) or isSameNumber(proportionScale2, nil) then proportionScale == proportionScale2 else math.abs(proportionScale - proportionScale2) < 0.001

                        if bool5 then
                            local bodyTypeScale = humanoidDescription2.BodyTypeScale
                            local bodyTypeScale2 = humanoidDescription.BodyTypeScale
                            local bool6 = if isSameNumber(bodyTypeScale, nil) or isSameNumber(bodyTypeScale2, nil) then bodyTypeScale == bodyTypeScale2 else math.abs(bodyTypeScale - bodyTypeScale2) < 0.001

                            if bool6 then
                                if arg2 == "EditableAvatar"
                                    and (humanoidDescription2.HeadColor:ToHex() ~= humanoidDescription.HeadColor:ToHex()
                                        or humanoidDescription2.TorsoColor:ToHex() ~= humanoidDescription.TorsoColor:ToHex()
                                        or humanoidDescription2.LeftArmColor:ToHex() ~= humanoidDescription.LeftArmColor:ToHex()
                                        or humanoidDescription2.RightArmColor:ToHex() ~= humanoidDescription.RightArmColor:ToHex()
                                        or humanoidDescription2.LeftLegColor:ToHex() ~= humanoidDescription.LeftLegColor:ToHex()
                                        or humanoidDescription2.RightLegColor:ToHex() ~= humanoidDescription.RightLegColor:ToHex())
                                then
                                    return false
                                end

                                local spawnEffect = if HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription) then nil else HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription2)

                                for k in wornAssetIds2 do
                                    if not wornAssetIds[k] and (not spawnEffect or k ~= spawnEffect.AssetId) then
                                        return false
                                    end
                                end

                                return true
                            end
                        end
                    end
                end
            end
        end
    end

    return false
end

return isWearingOutfit
