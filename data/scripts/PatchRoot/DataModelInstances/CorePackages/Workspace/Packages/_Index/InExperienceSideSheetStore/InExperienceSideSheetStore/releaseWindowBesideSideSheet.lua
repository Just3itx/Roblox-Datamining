-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:32:08Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local InExperienceSideSheetStoreParent = InExperienceSideSheetStore.Parent

local GetDrawerVisibleStore = require(InExperienceSideSheetStoreParent.Drawer.GetDrawerVisibleStore)
local FFlagKeepSideSheetOpenBesideMenu = require(InExperienceSideSheetStoreParent.SharedFlags.FFlagKeepSideSheetOpenBesideMenu)

local GetSideSheetStore = require(InExperienceSideSheetStore.Stores.GetSideSheetStore)
local SidesheetAnalytics = require(InExperienceSideSheetStore.Analytics.SidesheetAnalytics)

return function(str1: string, str2: string): boolean
    if not FFlagKeepSideSheetOpenBesideMenu then
        return false
    end

    local sideSheetStore = GetSideSheetStore(false)
    if sideSheetStore.getWindowShownBesideSideSheet(false) ~= str1 then
        return false
    end
    sideSheetStore.setWindowShownBesideSideSheet(nil)

    local drawerVisibleStore = GetDrawerVisibleStore(false)
    if drawerVisibleStore.getDrawerVisible(false) then
        drawerVisibleStore.setDrawerVisible(false)
        SidesheetAnalytics.logSidesheetClosed(str2)
    end

    return true
end
