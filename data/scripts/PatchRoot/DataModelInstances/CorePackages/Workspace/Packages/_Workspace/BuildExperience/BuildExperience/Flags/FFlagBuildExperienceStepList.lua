-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:01:53Z
-- Luau bytecode version: 14 | Luau type version: 3
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

return require(BuildExperience.Flags.FFlagBuildExperienceChainOfThought)
    and require(BuildExperienceParent.DataHydration.CreatorAgentChat).FFlagBuildExperienceThoughtStatus
    and require(BuildExperience.Flags.FFlagBuildExperienceToolDisplaySummary)
