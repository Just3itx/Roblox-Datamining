-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:51:18Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local AvatarExperienceRoduxParent = AvatarExperienceRodux.Parent
local Cryo = require(AvatarExperienceRoduxParent.Cryo)
local Rodux = require(AvatarExperienceRoduxParent.Rodux)

local AddAnalyticsMetadata = require(AvatarExperienceRodux.Actions.AddAnalyticsMetadata)

local createReducer = Rodux.createReducer
local tbl1 = {}
tbl1[AddAnalyticsMetadata.name] = function(arg1, arg2)
    return Cryo.Dictionary.join(arg1, arg2.metadata)
end

return createReducer({}, tbl1)
