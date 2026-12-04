-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:52:07Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)
local chatOpenTelemetry = require(BuildExperienceParent.DataHydration.CreatorAgentChat).chatOpenTelemetry

local createTurnWorkTelemetry = require(BuildExperience.Telemetry.createTurnWorkTelemetry)
local _sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function useTurnWorkTelemetry(bool1: boolean, bool2: boolean, current, bool3: boolean): boolean
    local var1 = React.useRef(current)
    var1.current = current

    local var2 = React.useMemo(function()
        local chatOpenId = chatOpenTelemetry.getChatOpenIdForUniverse(var1.current.universeId)
        return createTurnWorkTelemetry(function()
            local current2 = var1.current
            if current2.chatOpenId ~= nil or chatOpenId == nil then
                return current2
            end
            local var2 = table.clone(current2)
            var2.chatOpenId = chatOpenId
            return var2
        end)
    end, {})

    React.useEffect(function()
        if bool2 then
            var2.start()
        end
        return nil
    end, { var2, bool2 })

    React.useEffect(function()
        if bool1 then
            var2.finish(bool3 or "completed")
        end
        return nil
    end, { var2, bool1, bool3 })

    React.useEffect(function()
        return function()
            var2.finish("left")
        end
    end, { var2 })

    return var2
end

return useTurnWorkTelemetry
