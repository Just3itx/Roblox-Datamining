-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:32:13Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local InExperienceSideSheetStoreParent = InExperienceSideSheetStore.Parent

local _Signals = require(InExperienceSideSheetStoreParent.Signals)

local GetSideSheetStore = require(InExperienceSideSheetStore.Stores.GetSideSheetStore)

return {
    getWindowShownBesideSideSheet = function(arg1)
        return GetSideSheetStore(false).getWindowShownBesideSideSheet(arg1)
    end,
    setWindowShownBesideSideSheet = function(str1: string?)
        GetSideSheetStore(false).setWindowShownBesideSideSheet(str1)
    end
}
