-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:49Z
-- Luau bytecode version: 14 | Luau type version: 3
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarWorkshopParent = AvatarWorkshop.Parent

local Signals = require(AvatarWorkshopParent.Signals)

local createAvatarStateStore = require(AvatarWorkshop.Stores.Creators.createAvatarStateStore)

return Signals.createComputed(createAvatarStateStore)
