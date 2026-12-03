-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:32:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheetStoreParent = script:FindFirstAncestor("InExperienceSideSheetStore").Parent

local _Signals = require(InExperienceSideSheetStoreParent.Signals)
local GetDrawerVisibleStore = require(InExperienceSideSheetStoreParent.Drawer.GetDrawerVisibleStore)

return function(arg1)
    return GetDrawerVisibleStore(arg1).getDrawerVisible(arg1)
end
