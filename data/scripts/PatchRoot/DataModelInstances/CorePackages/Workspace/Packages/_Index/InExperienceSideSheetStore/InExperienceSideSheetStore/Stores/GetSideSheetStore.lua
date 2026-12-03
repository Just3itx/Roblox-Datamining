-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:32:09Z
-- Luau bytecode version: 14 | Luau type version: 3
local InExperienceSideSheetStoreParent = script:FindFirstAncestor("InExperienceSideSheetStore").Parent

local Signals = require(InExperienceSideSheetStoreParent.Signals)
local createSideSheetStore = require(script.createSideSheetStore)

return Signals.createComputed(createSideSheetStore)
