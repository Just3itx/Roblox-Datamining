-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:11:26Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")

local createAppVisibilityTracker = require(BuildExperience.Telemetry.createAppVisibilityTracker)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function getAppLifecycleObserverService() -- Luacid: Inlined by compiler; 1 call site recovered
    local success, result = pcall(function(): AppLifecycleObserverService
        return game:GetService("AppLifecycleObserverService")
    end)
    return if success then result else nil
end

local var1 = nil

local function getIsNeverHidden(): boolean
    return false
end

local function getWallClockSeconds(): number
    return DateTime.now().UnixTimestampMillis / 1000
end

local function createTurnWorkTelemetry(func1: (...any) -> (...any), tbl1)
    local tbl2 = tbl1 or {}
    local var2 = tbl2.now or getWallClockSeconds
    local appLifecycleObserverService = if tbl2.appLifecycleObserverService ~= nil then tbl2.appLifecycleObserverService else getAppLifecycleObserverService()
    local var3

    if tbl2.isAppHidden ~= nil then
        var3 = tbl2.isAppHidden
    elseif tbl2.appLifecycleObserverService == nil then
        if var1 == nil and appLifecycleObserverService ~= nil then
            var1 = createAppVisibilityTracker(appLifecycleObserverService)
        end
        var3 = var1 or getIsNeverHidden
    else
        var3 = getIsNeverHidden
    end

    local var4 = nil
    local bool1 = false
    local var5 = nil
    local num1 = 0
    local num2 = 0
    local num3 = 0
    local num4 = 0
    local tbl3 = ({})
    local num5 = 0
    local bool2 = false
    local tbl4 = {}

    local function closeBackground() -- Luacid: Inlined by compiler; 1 call site recovered
        if var5 ~= nil then
            num1 += math.max(0, var2() - var5)
            var5 = nil
        end
    end

    local function getStepCount() -- Luacid: Inlined by compiler; 4 call sites recovered
        local num6 = 0
        for _, value in tbl3 do
            num6 += value
        end
        return num6
    end

    local function isRunning(): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
        return not (var4 == nil) and not bool1
    end

    return {
        start = function()
            if var4 ~= nil or bool1 then
                return
            end

            var4 = var2()
            if var3() then
                var5 = var4
                num2 += 1
            end
            if appLifecycleObserverService == nil then
                return
            end
            local tbl5 = tbl4
            local onHide = appLifecycleObserverService.OnHide

            table.insert(tbl5, onHide:Connect(function()
                if var5 == nil then
                    var5 = var2()
                    num2 += 1
                end
            end))

            table.insert(tbl4, appLifecycleObserverService.OnUnhide:Connect(closeBackground))
        end,
        finish = function(str1: string)
            local var6 = var4
            if var6 == nil or bool1 then
                return
            end
            bool1 = true

            for _, value in tbl4 do
                value:Disconnect()
            end
            table.clear(tbl4)
            closeBackground()
            local num6 = math.max(0, math.round((var2() - var6) * 1000))
            local num7 = math.min(num6, math.round(num1 * 1000))

            sendBuildExperienceEvent("TURN_WORK_FINISHED", func1(), {
                completed = tostring(str1 == "completed"),
                outcome = tostring(str1),
                turnMs = tostring(num6),
                foregroundMs = tostring(num6 - num7),
                backgroundMs = tostring(num7),
                backgroundCount = tostring(num2),
                stepCount = tostring(if next(tbl3) ~= nil then getStepCount() else num5),
                headerExpanded = tostring(bool2),
                headerToggleCount = tostring(num3),
                stepToggleCount = tostring(num4)
            })
        end,
        setSegmentStepCount = function(str1: string, num6: number?)
            if num6 == nil then
                tbl3[str1] = nil
                return
            end
            tbl3[str1] = num6
            num5 = getStepCount()
        end,
        setHeaderExpanded = function(bool3: boolean)
            bool2 = bool3
        end,
        recordHeaderToggle = function(bool3: boolean)
            num3 += 1
            local var6 = sendBuildExperienceEvent
            local var7 = func1()
            local tbl5 = {
                target = "header",
                expanded = tostring(bool3),
                whileRunning = 0,
                stepCount = 0
            }
            local bool4 = isRunning()
            local str1 = "TURN_WORK_TOGGLE"
            tbl5.whileRunning = tostring(bool4)
            tbl5.stepCount = tostring((getStepCount()))
            var6(str1, var7, tbl5)
        end,
        recordStepToggle = function(num6: number, bool3: boolean)
            num4 += 1
            local var6 = sendBuildExperienceEvent
            local var7 = func1()
            local tbl5 = {
                target = "step",
                stepIndex = tostring(num6),
                expanded = tostring(bool3),
                whileRunning = 0,
                stepCount = 0
            }
            local bool4 = isRunning()
            local str1 = "TURN_WORK_TOGGLE"
            tbl5.whileRunning = tostring(bool4)
            tbl5.stepCount = tostring((getStepCount()))
            var6(str1, var7, tbl5)
        end
    }
end
return createTurnWorkTelemetry
