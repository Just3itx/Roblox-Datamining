-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:50Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarWorkshopParent = AvatarWorkshop.Parent

local _AvatarInventory = require(AvatarWorkshopParent.DataHydration.AvatarInventory)
local _AvatarStateTypes = require(AvatarWorkshop.Stores.AvatarStateTypes)
local wearOutfitAssets = require(AvatarWorkshop.Utils.wearOutfitAssets)

local function toColor(hex: string?, color3: Color3): Color3 | Color3 -- Luacid: Inlined by compiler; 6 call sites recovered
    if hex then
        return Color3.fromHex(hex)
    end

    return color3
end

local function createAvatarStateFromOutfitDetail(arg1)
    local humanoidDescription = Instance.new("HumanoidDescription")

    local bodyColor3s = arg1.bodyColor3s
    humanoidDescription.HeadColor = toColor(bodyColor3s.headColor3, humanoidDescription.HeadColor)
    humanoidDescription.TorsoColor = toColor(bodyColor3s.torsoColor3, humanoidDescription.TorsoColor)
    humanoidDescription.LeftArmColor = toColor(bodyColor3s.leftArmColor3, humanoidDescription.LeftArmColor)
    humanoidDescription.RightArmColor = toColor(bodyColor3s.rightArmColor3, humanoidDescription.RightArmColor)
    humanoidDescription.LeftLegColor = toColor(bodyColor3s.leftLegColor3, humanoidDescription.LeftLegColor)
    humanoidDescription.RightLegColor = toColor(bodyColor3s.rightLegColor3, humanoidDescription.RightLegColor)

    local scales = arg1.scales
    humanoidDescription.HeightScale = scales.height or humanoidDescription.HeightScale
    humanoidDescription.WidthScale = scales.width or humanoidDescription.WidthScale
    humanoidDescription.HeadScale = scales.head or humanoidDescription.HeadScale
    humanoidDescription.DepthScale = scales.depth or humanoidDescription.DepthScale
    humanoidDescription.ProportionScale = scales.proportion or humanoidDescription.ProportionScale
    humanoidDescription.BodyTypeScale = scales.bodyType or humanoidDescription.BodyTypeScale

    local gearId = wearOutfitAssets(humanoidDescription, arg1)

    return {
        humanoidDescription = humanoidDescription,
        rigType = if arg1.playerAvatarType == "R6" then Enum.HumanoidRigType.R6 else Enum.HumanoidRigType.R15,
        gearId = gearId
    }
end

return createAvatarStateFromOutfitDetail
