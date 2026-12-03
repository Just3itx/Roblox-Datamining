-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:32:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AuthCommonParent = script:FindFirstAncestor("AuthCommon").Parent

local _LuauPolyfill = require(AuthCommonParent.LuauPolyfill)
local Promise = require(AuthCommonParent.Promise)
local LoggingProtocol = require(AuthCommonParent.LoggingProtocol)
local TelemetryConfigs = require(AuthCommonParent.AuthAnalytics).TelemetryConfigs
local waitForBrowserTrackerIxp = require(script.Parent.waitForBrowserTrackerIxp)

local num1 = game:DefineFastInt("WaitForBtidIxpBeforeAuthEntryTimeoutMs", 3000)

local num2 = game:DefineFastInt("AuthEntryIxpUnheldWaitWindowMs", 10000)

local module = {}

function module.wait(arg1, arg2)
    local startTime = os.clock()
    local bool1 = arg2 == nil
    local num3 = 0
    if arg2 then
        local function recordConcurrentGate()
            bool1 = true
            num3 = (os.clock() - startTime) * 1000
        end
        arg2:andThen(recordConcurrentGate, recordConcurrentGate)
    end

    return Promise.new(function(arg3)
        local function settle(tbl1)
            local var1 = arg3
            local tbl2 = {
                ready = tbl1.ready,
                outcome = tbl1.outcome,
                initialStatus = tbl1.initialStatus,
                elapsedMs = tbl1.elapsedMs,
                heldMs = if bool1 then math.max(0, math.floor(tbl1.elapsedMs - num3)) else 0
            }
            var1(tbl2)
        end

        local function settleAfterFailure() -- Luacid: Inlined by compiler; 1 call site recovered
            settle({
                ready = false,
                outcome = "waitFailed",
                initialStatus = "Unknown",
                elapsedMs = math.floor((os.clock() - startTime) * 1000)
            })
        end

        local success, result = pcall(waitForBrowserTrackerIxp, arg1, num1 / 1000)
        if not success then
            settleAfterFailure()
            return
        end
        result:andThen(settle, settleAfterFailure)
    end)
end

function module.logNavigation(arg1, surface: string, tbl1)
    pcall(function()
        local default = LoggingProtocol.default
        default:logRobloxTelemetryCounter(
            TelemetryConfigs.AuthEntryIxpStatusConfig,
            1,
            {
                surface = surface,
                status = arg1:GetBrowserTrackerLayerLoadingStatus().Name,
                waited = tostring(tbl1 ~= nil)
            }
        )

        if not tbl1 then
            return
        end

        default:logRobloxTelemetryStat(
            TelemetryConfigs.AuthEntryIxpWaitStatConfig,
            tbl1.heldMs,
            {
                surface = surface,
                outcome = tbl1.outcome,
                mode = "held"
            }
        )

        default:logRobloxTelemetryStat(
            TelemetryConfigs.AuthEntryIxpWaitStatConfig,
            tbl1.elapsedMs,
            {
                surface = surface,
                outcome = tbl1.outcome,
                mode = "heldElapsed"
            }
        )
    end)
end

function module.measureUnheldWait(arg1, surface: string)
    pcall(function()
        waitForBrowserTrackerIxp(arg1, num2 / 1000):andThen(function(arg2)
            LoggingProtocol.default:logRobloxTelemetryStat(
                TelemetryConfigs.AuthEntryIxpWaitStatConfig,
                arg2.elapsedMs,
                {
                    surface = surface,
                    outcome = arg2.outcome,
                    mode = "unheld"
                }
            )
        end)
    end)
end

return module
