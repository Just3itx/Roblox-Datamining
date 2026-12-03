-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:41:43Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")

local _Tokens = require(Foundation.Providers.Style.Tokens)

local function getStatusIndicatorMaskWidth(arg1)
    return arg1.Stroke.Thicker
end

return getStatusIndicatorMaskWidth
