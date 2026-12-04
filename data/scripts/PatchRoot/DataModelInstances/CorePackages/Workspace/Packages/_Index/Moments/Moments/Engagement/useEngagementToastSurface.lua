-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:01:34Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local React = require(MomentsParent.React)
local Signals = require(MomentsParent.Signals)

local GetNextToastCoordinator = require(Moments.Engagement.GetNextToastCoordinator)

local function useEngagementToastSurface(bool1: boolean, bool2: boolean)
    local var1 = React.useMemo(function()
        local get, set = Signals.createSignal(false)
        return { get = get, set = set }
    end, {})

    React.useEffect(function()
        var1.set(bool2)
    end, { var1, bool2 })

    React.useEffect(function()
        if not bool1 then
            return nil
        end
        return GetNextToastCoordinator(false).markSurfaceVisible(var1.get)
    end, { var1, bool1 })
end

return useEngagementToastSurface
