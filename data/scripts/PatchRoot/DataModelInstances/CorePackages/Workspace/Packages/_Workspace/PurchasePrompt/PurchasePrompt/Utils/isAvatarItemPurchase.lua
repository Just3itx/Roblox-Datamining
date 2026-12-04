-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:21:18Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local RequestType = require(scriptParentParent.Enums.RequestType)

local tbl1 = {
    [RequestType.Asset] = true,
    [RequestType.Bundle] = true,
    [RequestType.Look] = true,
    [RequestType.RobuxUpsell] = true
}

local function isAvatarItemPurchase(arg1): boolean
    return tbl1[arg1] == true
end

return isAvatarItemPurchase
