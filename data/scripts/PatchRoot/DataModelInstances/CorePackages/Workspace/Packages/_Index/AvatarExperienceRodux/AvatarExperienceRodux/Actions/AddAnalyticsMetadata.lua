-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:42:12Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceRoduxParent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local makeActionCreator = require(AvatarExperienceRoduxParent.Rodux).makeActionCreator
local _AvatarExperienceModel = require(AvatarExperienceRoduxParent.AvatarExperienceModel)

return makeActionCreator(script.Name, function(metadata)
    return { metadata = metadata }
end)
