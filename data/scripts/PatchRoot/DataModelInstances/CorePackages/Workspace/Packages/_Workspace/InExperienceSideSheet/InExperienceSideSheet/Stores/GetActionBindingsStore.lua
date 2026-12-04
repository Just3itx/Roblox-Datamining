-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:26Z
-- Luau bytecode version: 14 | Luau type version: 3
local InExperienceSideSheetParent = script:FindFirstAncestor("InExperienceSideSheet").Parent
local Signals = require(InExperienceSideSheetParent.Signals)
local createActionBindingsStore = require(script.createActionBindingsStore)

return Signals.createComputed(createActionBindingsStore)
