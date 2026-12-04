-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:11:50Z
-- Luau bytecode version: 14 | Luau type version: 3
local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Signals = require(AvatarExperienceCommon.Parent.Signals)
local createAppearanceSnapshotStore = require(script.createAppearanceSnapshotStore)

return Signals.createComputed(createAppearanceSnapshotStore)
