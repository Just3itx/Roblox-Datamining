-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:01:57Z
-- Luau bytecode version: 14 | Luau type version: 3
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local FFlagBuildExperiencePreviewsTab = require(BuildExperience.Flags.FFlagBuildExperiencePreviewsTab)

return require(BuildExperienceParent.SharedFlags).FFlagBuildInspirationTab and FFlagBuildExperiencePreviewsTab
