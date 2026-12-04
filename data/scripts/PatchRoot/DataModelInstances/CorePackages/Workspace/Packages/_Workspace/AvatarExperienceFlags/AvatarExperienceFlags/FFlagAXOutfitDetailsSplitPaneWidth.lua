-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:12:08Z
-- Luau bytecode version: 14 | Luau type version: 3
local AvatarExperienceFlagsParent = script:FindFirstAncestor("AvatarExperienceFlags").Parent
local FFlagEnableSplitPane = require(AvatarExperienceFlagsParent.SharedFlags).FFlagEnableSplitPane

return game:DefineFastFlag("AXOutfitDetailsSplitPaneWidth", false) and FFlagEnableSplitPane
