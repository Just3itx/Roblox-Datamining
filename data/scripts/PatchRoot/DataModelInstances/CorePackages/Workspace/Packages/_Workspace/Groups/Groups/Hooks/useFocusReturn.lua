-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:08Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent
local React = require(GroupsParent.React)
local Signals = require(GroupsParent.Signals)

local function useFocusReturn(current: boolean?)
    local var1 = React.useRef(current)

    local var2 = React.useState(function()
        local get, set = Signals.createSignal(0)
        return { get = get, set = set }
    end)
    React.useEffect(function()
        if current == true and var1.current == false then
            var2.set(var2.get(false) + 1)
        end
        var1.current = current
    end, { current, var2 })
    return var2.get
end

return useFocusReturn
