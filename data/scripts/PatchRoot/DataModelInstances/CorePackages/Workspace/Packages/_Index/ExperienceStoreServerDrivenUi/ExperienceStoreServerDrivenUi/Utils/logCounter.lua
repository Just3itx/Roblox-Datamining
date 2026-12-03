-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:29Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUiParent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent

local LoggingProtocol = require(ExperienceStoreServerDrivenUiParent.LoggingProtocol)

local function logCounter(arg1, num1: number?, tbl1)
    LoggingProtocol.default:logRobloxTelemetryCounter(arg1, num1 or 1, tbl1 or {})
end

return logCounter
