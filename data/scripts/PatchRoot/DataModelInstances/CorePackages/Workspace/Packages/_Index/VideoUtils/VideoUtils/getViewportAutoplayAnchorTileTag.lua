-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:11:26Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ViewportAutoplayAnchorTileTag = require(script.Parent.ViewportAutoplayAnchorTileTag)

local num1 = game:DefineFastInt("LuaAppVideoAutoplayAnchorTileCount", 2)

local function getViewportAutoplayAnchorTileTag(num2: number)
    return if num2 <= num1 then ViewportAutoplayAnchorTileTag else nil
end

return getViewportAutoplayAnchorTileTag
