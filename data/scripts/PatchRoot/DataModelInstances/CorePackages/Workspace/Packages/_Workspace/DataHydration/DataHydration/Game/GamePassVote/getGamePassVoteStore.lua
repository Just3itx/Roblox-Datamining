-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:32Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydrationParent = script:FindFirstAncestor("DataHydration").Parent

local Signals = require(DataHydrationParent.Signals)

local createGamePassVoteStore = require(script.Parent.createGamePassVoteStore)

return Signals.createComputed(function()
    return createGamePassVoteStore()
end)
