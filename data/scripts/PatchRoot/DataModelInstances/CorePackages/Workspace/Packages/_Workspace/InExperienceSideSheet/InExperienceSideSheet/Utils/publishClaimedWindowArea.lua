-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:36Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local InExperienceSideSheetParent = InExperienceSideSheet.Parent

local Display = require(InExperienceSideSheetParent.Display)
local Signals = require(InExperienceSideSheetParent.Signals)
local GetSideSheetStore = require(InExperienceSideSheetParent.InExperienceSideSheetStore.GetSideSheetStore)

local getSideSheetDrawerWidth = require(InExperienceSideSheet.Utils.getSideSheetDrawerWidth)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local sideSheetBesideMenuPolicy = require(InExperienceSideSheet.Utils.sideSheetBesideMenuPolicy)

return function()
    local sideSheetStore = GetSideSheetStore(false)
    local effect = Signals.createEffect(function(arg1)
        local integrationId = sideSheetStore.getWindowShownBesideSideSheet(arg1)
        if integrationId == nil then
            sideSheetStore.setClaimedWindowArea(nil)
            return
        end

        getSideSheetVisibility(arg1)
        getSideSheetDrawerWidth(arg1)
        local displayStore = Display.GetDisplayStore(arg1)
        displayStore.getViewportSize(arg1)
        displayStore.getDeviceSafePadding(arg1)

        local area = sideSheetBesideMenuPolicy.getBesideSideSheetWindowArea()
        sideSheetStore.setClaimedWindowArea(area and { integrationId = integrationId, area = area } or nil)
    end)

    return function()
        effect()
        sideSheetStore.setClaimedWindowArea(nil)
    end
end
