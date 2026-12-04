-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:41:49Z
-- Luau bytecode version: 14 | Luau type version: 3
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)

local _createTurnWorkTelemetry = require(BuildExperience.Telemetry.createTurnWorkTelemetry)

return React.createContext(nil)
