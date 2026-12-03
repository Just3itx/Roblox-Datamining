-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local _swipeMath = require(script.Parent.swipeMath)

local function createSwipeMachine(bool1: boolean)
    local getPhase = "idle"
    local bool2 = false
    local isExpanded = false
    local bool4 = bool1

    local function arrive(tbl1)
        if getPhase == "entering" or getPhase == "settling" then
            getPhase = "resting"
            table.insert(tbl1, { kind = "restartTimer" })
        elseif getPhase == "leaving" then
            getPhase = "gone"
            table.insert(tbl1, { kind = "exited" })
        end
    end

    local function moveTo(tbl1, target: string, carryVelocity: boolean)
        if bool4 then
            table.insert(tbl1, { kind = "jump", target = target })
            arrive(tbl1)
            return
        end
        table.insert(tbl1, { kind = "spring", target = target, carryVelocity = carryVelocity })
    end

    local function collapse(tbl1) -- Luacid: Inlined by compiler; 2 call sites recovered
        if isExpanded then
            isExpanded = false
            table.insert(tbl1, { kind = "collapse" })
        end
    end

    return {
        getPhase = function()
            return getPhase
        end,
        isExpanded = function()
            return isExpanded
        end,
        setReducedMotion = function(bool5: boolean)
            bool4 = bool5
        end,
        start = function()
            local result = {}
            if getPhase ~= "idle" then
                return result
            end
            getPhase = "entering"
            if not bool4 then
                table.insert(result, { kind = "jump", target = "exit" })
            end
            moveTo(result, "rest", false)
            return result
        end,
        press = function()
            local result = {}
            if bool2 or getPhase == "idle" or getPhase == "leaving" or getPhase == "gone" then
                return result
            end
            bool2 = true
            if getPhase == "entering" or getPhase == "settling" then
                table.insert(result, { kind = "stopSpring" })
            end
            return result
        end,
        scroll = function()
            local result = {}
            if bool2 and not isExpanded then
                getPhase = "dragging"
                isExpanded = true
                table.insert(result, { kind = "expand" })
                table.insert(result, { kind = "pauseTimer" })
            end

            return result
        end,
        release = function(arg1)
            local result = {}
            if not bool2 then
                return result
            end
            bool2 = false
            if getPhase ~= "dragging" then
                if getPhase == "entering" or getPhase == "settling" then
                    moveTo(result, "rest", false)
                end
                return result
            end

            collapse(result)

            if arg1 ~= "dismiss" then
                getPhase = "settling"
                moveTo(result, "rest", true)
            else
                getPhase = "leaving"
                table.insert(result, { kind = "dismiss" })
                moveTo(result, "exit", true)
            end

            return result
        end,
        requestExit = function()
            local result = {}
            if getPhase == "leaving" or getPhase == "gone" then
                return result
            end
            if getPhase == "idle" then
                getPhase = "gone"
                table.insert(result, { kind = "exited" })
            else
                bool2 = false
                collapse(result)
                getPhase = "leaving"
                table.insert(result, { kind = "pauseTimer" })
                moveTo(result, "exit", false)
            end

            return result
        end,
        settled = function()
            local result = {}
            if not bool2 then
                arrive(result)
            end
            return result
        end
    }
end

return createSwipeMachine
