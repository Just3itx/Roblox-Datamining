-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:02:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")

local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)

local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome2.Enums.SideSheetPlacement

local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu

local InGameMenuIntegrationUtils = require(script.Parent.InGameMenuIntegrationUtils)

local Enums = require(CorePackages.Workspace.Packages.InExperienceSideSheet).Enums

local isActivated = InGameMenuIntegrationUtils.createPageOpenSignal("ResetCharacterPage")

local tbl1 = {
    initialAvailability = Service.AvailabilitySignal.Available,
    id = Enums.ActionBinding.Respawn,
    label = "CoreScripts.InGameMenu.QuickActions.Respawn",
    sideSheetPlacement = SideSheetPlacement.SessionAction,
    sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
    activated = 0,
    isActivated = 0,
    components = 0
}

function tbl1.activated(_)
    InGameMenuIntegrationUtils.toggleIGMPage("ResetCharacterPage", isActivated:get())
end
tbl1.isActivated = isActivated
tbl1.components = {
    Icon = function(_)
        return CommonIcon("icons/actions/respawn", nil, isActivated)
    end
}

return Service:register(tbl1)
