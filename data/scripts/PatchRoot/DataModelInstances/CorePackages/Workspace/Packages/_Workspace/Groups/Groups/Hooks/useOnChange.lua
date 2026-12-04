-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:11Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent
local React = require(GroupsParent.React)

local function useOnChange<T>(current: T, callback: (...any) -> (...any))
    local var1 = React.useRef(current)
    React.useEffect(function()
        if current ~= var1.current then
            var1.current = current
            callback()
        end
    end, { current, callback })
end

return useOnChange
