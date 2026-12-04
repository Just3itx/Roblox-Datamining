-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:22:00Z
-- Luau bytecode version: 14 | Luau type version: 3
local InExperienceSideSheetUtilsParent = script:FindFirstAncestor("InExperienceSideSheetUtils").Parent

local isPioneerLaunch = require(InExperienceSideSheetUtilsParent.PioneerUtils).isPioneerLaunch

return game:DefineFastFlag("EnableSideSheet9", false) or isPioneerLaunch()
