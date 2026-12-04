-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:14Z
-- Luau bytecode version: 14 | Luau type version: 3
local DataHydrationParent = script:FindFirstAncestor("DataHydration").Parent

local FFlagDataHydrationAccountReset = require(DataHydrationParent.SharedFlags).FFlagDataHydrationAccountReset

return game:DefineFastFlag("ExperienceGuidelinesRatingDisplayStore", false) and FFlagDataHydrationAccountReset
