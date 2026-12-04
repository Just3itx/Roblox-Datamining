-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:46Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarWorkshopParent = AvatarWorkshop.Parent

local AvatarInventory = require(AvatarWorkshopParent.DataHydration.AvatarInventory)
local Signals = require(AvatarWorkshopParent.Signals)
local createComputed = Signals.createComputed
local createSignal = Signals.createSignal

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local _AvatarStateTypes = require(AvatarWorkshop.Stores.AvatarStateTypes)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local createAvatarStateFromOutfitDetail = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)
local equipOutfit = require(AvatarWorkshop.Utils.equipOutfit)
local _getOutfitKind = require(AvatarWorkshop.Utils.getOutfitKind)
local isWearingOutfit = require(AvatarWorkshop.Utils.isWearingOutfit)

local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local function createAvatarStateStore()
    local getAvatarState, var2 = createSignal(nil)

    local getHumanoidDescription = createComputed(function(arg1)
        local var3 = getAvatarState(arg1)
        return if var3 then var3.humanoidDescription else nil
    end)

    local function editDescription(func1: (...any) -> (...any))
        local var3 = getAvatarState(false)
        if var3 == nil then
            return
        end
        local humanoidDescription = var3.humanoidDescription:Clone()
        if not func1(humanoidDescription) then
            return
        end
        var2(table.freeze({ humanoidDescription = humanoidDescription, rigType = var3.rigType, gearId = var3.gearId }))
    end

    local function load(arg1)
        var2(
            table.freeze({ humanoidDescription = arg1.humanoidDescription:Clone(), rigType = arg1.rigType, gearId = arg1.gearId })
        )
    end

    local bool1 = false

    local function loadCurrentAvatar()
        if bool1 or getAvatarState(false) ~= nil then
            return
        end
        bool1 = true
        AvatarInventory.fetchCurrentAvatar():andThen(function(arg1)
            bool1 = false

            if getAvatarState(false) ~= nil then
                return
            end
            local avatarStateFromOutfitDetail = createAvatarStateFromOutfitDetail(arg1)

            HumanoidDescriptionAssets.setEquippedEmotes(avatarStateFromOutfitDetail.humanoidDescription, arg1.emotes)
            load(avatarStateFromOutfitDetail)
        end, function(arg1)
            bool1 = false

            if typeof(arg1) == "table" then
                warn("AvatarWorkshop: couldn't load the current avatar:", arg1.responseCode, arg1.errorMessage)
                return
            end
            warn("AvatarWorkshop: couldn't load the current avatar:", arg1)
        end)
    end

    local getRigType = createComputed(function(arg1)
        local var3 = getAvatarState(arg1)
        return if var3 then var3.rigType else nil
    end)

    local getGearId = createComputed(function(arg1)
        local var3 = getAvatarState(arg1)
        return if var3 then var3.gearId else nil
    end)

    local function setGearId(gearId: number?)
        local var3 = getAvatarState(false)
        if var3 == nil or var3.gearId == gearId then
            return
        end
        var2(table.freeze({ humanoidDescription = var3.humanoidDescription, rigType = var3.rigType, gearId = gearId }))
    end

    local getEquippedAssetIds = createComputed(function(arg1)
        local result = ({})
        local var3 = getAvatarState(arg1)
        if var3 then
            for _, value in HumanoidDescriptionAssets.getEquippedAssetIds(var3.humanoidDescription) do
                result[value] = true
            end
            if var3.gearId then
                result[var3.gearId] = true
            end
        end
        return result
    end)

    local function takeOffOutfit(arg1)
        editDescription(function(arg2): boolean
            local bool2 = false
            for _, asset in arg1.assets do
                local var3 = assetTypeFromId[asset.assetType.id]
                if var3 and HumanoidDescriptionAssets.unequipAsset(arg2, asset.id, var3) then
                    bool2 = true
                end
            end

            return bool2
        end)
        for _, asset in arg1.assets do
            if asset.assetType.id == Enum.AvatarAssetType.Gear.Value and getGearId(false) == asset.id then
                setGearId(nil)
            end
        end
    end

    return {
        getAvatarState = getAvatarState,
        getHumanoidDescription = getHumanoidDescription,
        getRigType = getRigType,
        getGearId = getGearId,
        getEquippedAssetIds = getEquippedAssetIds,
        load = load,
        toggleOutfit = function(arg1, arg2)
            local var3 = getAvatarState(false)

            if var3 == nil then
                loadCurrentAvatar()
                return
            end

            if (arg2 == "DynamicHead" or arg2 == "Shoes" or arg2 == "Animations")
                and isWearingOutfit(createAvatarStateFromOutfitDetail(arg1), arg2, var3)
            then
                takeOffOutfit(arg1)
            else
                var2(table.freeze(equipOutfit(var3, arg1, arg2)))
            end
        end,
        loadCurrentAvatar = loadCurrentAvatar,
        setRigType = function(rigType)
            local var3 = getAvatarState(false)
            if var3 == nil or var3.rigType == rigType then
                return
            end
            var2(table.freeze({ humanoidDescription = var3.humanoidDescription, rigType = rigType, gearId = var3.gearId }))
        end,
        setGearId = setGearId,
        toggleAsset = function(gearId: number, avatarAssetType)
            local bool2 = getEquippedAssetIds(false)[gearId] == true
            if avatarAssetType == Enum.AvatarAssetType.Gear then
                setGearId(if bool2 then nil else gearId)
            elseif bool2 then
                editDescription(function(arg1)
                    return HumanoidDescriptionAssets.unequipAsset(arg1, gearId, avatarAssetType)
                end)
            else
                editDescription(function(arg1)
                    return HumanoidDescriptionAssets.equipAsset(arg1, gearId, avatarAssetType)
                end)
            end
        end
    }
end

return createAvatarStateStore
