-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:11:42Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function getRightAlignedWindowCloseLayout()
    return {
        close = {
            anchorPoint = Vector2.new(1, 0),
            position = UDim2.fromScale(1, 0)
        },
        expand = {
            anchorPoint = Vector2.zero,
            position = UDim2.fromScale(0, 0)
        }
    }
end

return getRightAlignedWindowCloseLayout
