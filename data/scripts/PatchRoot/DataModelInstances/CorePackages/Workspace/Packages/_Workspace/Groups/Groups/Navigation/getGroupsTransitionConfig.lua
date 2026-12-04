-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:13Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function getGroupsTransitionConfig(): {[any]: any} | {transitionSpec: {dampingRatio: number, frequency: number}}
    return if UserGameSettings.ReducedMotion then {
        transitionSpec = { frequency = 1000000, dampingRatio = 1 }
    } else {}
end

return getGroupsTransitionConfig
