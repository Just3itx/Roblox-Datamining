-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:52:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local tbl1 = ({})

local module = {}

function module.register(arg1)
    tbl1[arg1] = true
    return function()
        tbl1[arg1] = nil
    end
end

function module.isBlocked(arg1)
    for value in tbl1 do
        local absolutePosition = value.AbsolutePosition
        local absoluteSize = value.AbsoluteSize

        if arg1.X >= absolutePosition.X
            and arg1.X <= absolutePosition.X + absoluteSize.X
            and arg1.Y >= absolutePosition.Y
            and arg1.Y <= absolutePosition.Y + absoluteSize.Y
        then
            return true
        end
    end
    return false
end

return module
