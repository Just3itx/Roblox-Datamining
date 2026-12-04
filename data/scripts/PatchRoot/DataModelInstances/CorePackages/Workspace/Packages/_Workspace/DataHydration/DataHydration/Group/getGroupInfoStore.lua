-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:39Z
-- Luau bytecode version: 14 | Luau type version: 3
local DataHydrationParent = script:FindFirstAncestor("DataHydration").Parent

local Signals = require(DataHydrationParent.Signals)

local createGroupInfoStore = require(script.Parent.createGroupInfoStore)

return Signals.createComputed(createGroupInfoStore)
