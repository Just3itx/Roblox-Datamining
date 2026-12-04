-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:01:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SduiCoreSystemParent = script:FindFirstAncestor("SduiCoreSystem").Parent

local React = require(SduiCoreSystemParent.React)
local Signals = require(SduiCoreSystemParent.Signals)

local function useCurrentSignalState(current)
    local var1, var2 = React.useState(function()
        return current(false)
    end)
    local var3 = React.useRef(current)

    React.useLayoutEffect(function()
        var3.current = current
        var2(current(false))
        return Signals.createEffect(function(arg1)
            var2(current(arg1))
        end)
    end, { current })

    if var3.current ~= current then
        return current(false)
    end
    return var1
end

return useCurrentSignalState
