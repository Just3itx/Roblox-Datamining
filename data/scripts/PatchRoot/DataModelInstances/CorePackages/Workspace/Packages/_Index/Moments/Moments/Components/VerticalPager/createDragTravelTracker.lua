-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MomentsParent = script:FindFirstAncestor("Moments").Parent

local Signals = require(MomentsParent.Signals)

local function createDragTravelTracker()
    local getTravel, var2 = Signals.createSignal(Vector2.zero)
    local var3 = nil
    local zero = Vector2.zero

    local function reset() -- Luacid: Inlined by compiler; 1 call site recovered
        var3 = nil
        var2(Vector2.zero)
    end

    return {
        getTravel = getTravel,
        began = function(arg1)
            if arg1.UserInputType ~= Enum.UserInputType.Touch then
                return
            end
            var3 = arg1
            zero = Vector2.new(arg1.Position.X, arg1.Position.Y)
        end,
        moved = function(arg1)
            if arg1 ~= var3 then
                return
            end
            var2(Vector2.new(arg1.Position.X, arg1.Position.Y) - zero)
        end,
        ended = function(arg1)
            if arg1 ~= var3 then
                return
            end

            reset()
        end,
        reset = reset
    }
end

return createDragTravelTracker
