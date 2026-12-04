-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:01:51Z
-- Luau bytecode version: 14 | Luau type version: 3
local scriptParent = script.Parent
local scriptParentParent = scriptParent.Parent

local Signals = require(scriptParentParent.Signals)

local createInviteCandidatesStore = require(scriptParent.createInviteCandidatesStore)

return Signals.createComputed(createInviteCandidatesStore)
