-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local scriptParentParentParent = scriptParentParent.Parent
local React = require(scriptParentParentParent.React)
local RobloxAppHooks = require(scriptParentParentParent.RobloxAppHooks)
local _InputTypesEnum = require(scriptParentParent.Enums.InputTypesEnum)
local HelpPageTelemetry = require(scriptParentParent.Telemetry.HelpPageTelemetry)
local useAbilities = require(scriptParentParent.Hooks.useAbilities)

local function HelpPageInteractionLogger(tbl1)
    local orientation = RobloxAppHooks.useDeviceOrientation()
    local var2 = useAbilities()
    local num1 = 0
    local num2 = 0
    if var2 ~= nil then
        for _, value in var2 do
            num1 += 1
            if value.disabled == true then
                num2 += 1
            end
        end
    end
    React.useEffect(function()
        local tbl2 = {
            orientation = orientation,
            last_input_type = tbl1.lastInputType,
            abilities_shown = num1,
            abilities_unavailable_count = num2
        }

        HelpPageTelemetry.default:logHelpPageInteraction("Help_Interaction", tbl2)
    end, {
        orientation,
        tbl1.lastInputType,
        num1,
        num2
    })
    return nil
end

return HelpPageInteractionLogger
