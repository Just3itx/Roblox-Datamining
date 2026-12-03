-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:01:46Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Chrome = script:FindFirstAncestor("Chrome")

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local StarterGui = game:GetService("StarterGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local CapturesApp = require(RobloxGui.Modules.Captures.CapturesApp)
local CapturesPolicy = require(CorePackages.Workspace.Packages.CapturesInExperience).CapturesPolicy
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local MappedSignal = ChromeUtils.MappedSignal
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagUseUIOverlayForCloudPlay = SharedFlags.FFlagUseUIOverlayForCloudPlay
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local InExperienceCloudPlay = require(CorePackages.Workspace.Packages.InExperienceCloudPlay)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome2.Enums.SideSheetPlacement

local _Available = Service.AvailabilitySignal.Available
local initialAvailability = if StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.All) or StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Captures) then Service.AvailabilitySignal.Available else Service.AvailabilitySignal.Unavailable
local cloudClientService = if FFlagUseUIOverlayForCloudPlay and FFlagAllowGrayUnsupportedFeatures then InExperienceCloudPlay.getCloudClientService() else nil
local IsCloudClient = not (cloudClientService == nil) and cloudClientService.IsCloudClient

local function showUnsupportedSnackbar()
    InExperienceCloudPlay.showUnsupportedFeatureSnackbar("Captures")
end

local mappedSignal = MappedSignal.new(CapturesApp.onIsActiveChanged, function()
    return CapturesApp.getIsActive()
end)

local tbl1 = {
    initialAvailability = initialAvailability,
    id = "camera_entrypoint",
    label = "Feature.SettingsHub.Label.Captures",
    sideSheetPlacement = SideSheetPlacement.BelowFold,
    sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
    activated = 0,
    disabledActivated = 0,
    isActivated = 0,
    isDisabled = 0,
    components = 0
}

function tbl1.activated(_)
    CapturesApp.onToggleActivationFromChrome()
end
if not IsCloudClient then
    showUnsupportedSnackbar = nil
end

tbl1.disabledActivated = showUnsupportedSnackbar
tbl1.isActivated = mappedSignal
tbl1.isDisabled = if IsCloudClient then true else nil
tbl1.components = {
    Icon = function(_)
        return CommonIcon("icons/controls/cameraOff", "icons/controls/cameraOn", mappedSignal)
    end
}

local var2 = Service:register(tbl1)

ChromeUtils.setCoreGuiAvailability(var2, Enum.CoreGuiType.Captures)

if FFlagEnableConsoleExpControls and not IsCloudClient then
    local var3 = CapturesPolicy.PolicyImplementation.read()

    if not (var3 and CapturesPolicy.Mapper(var3).eligibleForCapturesFeature()) then
        var2.availability:forceUnavailable()
    end
end

return var2
