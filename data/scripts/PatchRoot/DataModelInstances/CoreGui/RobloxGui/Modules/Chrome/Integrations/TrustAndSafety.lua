-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:02:41Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Chrome = script:FindFirstAncestor("Chrome")

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal

local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome2.Enums.SideSheetPlacement

local MappedSignal = require(Chrome.ChromeShared.Service.ChromeUtils).MappedSignal
local InGameMenuIntegrationUtils = require(Chrome.Integrations.Pages.InGameMenuIntegrationUtils)
local FFlagStandardizeSafetyIcon = SharedFlags.FFlagStandardizeSafetyIcon

local bool1 = false
local signal = Signal.new()
local mappedSignal = MappedSignal.new(signal, function()
    return bool1
end)

task.defer(function()
    local settingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
    settingsHub.CurrentPageSignal:connect(function(name)
        bool1 = name == settingsHub.Instance.ReportAbusePage.Page.Name
        signal:fire()
    end)
end)

local tbl1 = {
    initialAvailability = Service.AvailabilitySignal.Available,
    id = "trust_and_safety",
    label = "CoreScripts.InGameMenu.QuickActions.Report",
    sideSheetPlacement = SideSheetPlacement.AboveFold,
    sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.MenuBesideSheet else nil,
    activated = 0,
    isActivated = 0,
    components = 0
}

function tbl1.activated(_)
    if FFlagKeepSideSheetOpenBesideMenu then
        InGameMenuIntegrationUtils.toggleIGMPage("ReportAbusePage", bool1)
        return
    end
    local settingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
    if not settingsHub:GetVisibility() then
        settingsHub:SetVisibility(true, false, settingsHub.Instance.ReportAbusePage)

        return
    end

    if bool1 then
        settingsHub:SetVisibility(false)
        return
    end
    settingsHub:SwitchToPage(settingsHub.Instance.ReportAbusePage, true)
end

tbl1.isActivated = mappedSignal
tbl1.components = {
    Icon = function(_)
        if FFlagStandardizeSafetyIcon then
            return CommonIcon("Flag", nil, mappedSignal)
        end
        return CommonIcon("icons/menu/safety_off", "icons/menu/safety_on", mappedSignal)
    end
}

return Service:register(tbl1)
