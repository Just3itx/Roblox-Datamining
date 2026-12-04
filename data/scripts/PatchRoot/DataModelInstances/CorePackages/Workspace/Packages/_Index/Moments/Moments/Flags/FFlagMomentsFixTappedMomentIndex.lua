-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:01:43Z
-- Luau bytecode version: 14 | Luau type version: 3
local MomentsParent = script:FindFirstAncestor("Moments").Parent

return game:DefineFastFlag("MomentsFixTappedMomentIndex", false)
    and require(MomentsParent.SharedFlags).FFlagMomentsOptimisticProfilePending
    and require(script.Parent.FFlagMomentsModeratedMomentPage)
