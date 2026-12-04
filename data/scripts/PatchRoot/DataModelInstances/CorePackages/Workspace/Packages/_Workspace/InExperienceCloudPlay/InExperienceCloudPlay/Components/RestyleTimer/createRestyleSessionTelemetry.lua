-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:44Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")

local CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)

local function getSecondsLeft() -- Luacid: Inlined by compiler; 4 call sites recovered
    local cloudClientService = getCloudClientService()

    if cloudClientService and not (cloudClientService.SessionTimeLimit <= 0) then
        return cloudClientService.SessionTimeLimit - cloudClientService:GetSessionElapsedTime()
    end

    return nil
end

local function hasTimeRunOut(): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    local secondsLeft = getSecondsLeft()
    return not (secondsLeft == nil) and secondsLeft <= 0
end

local function createRestyleSessionTelemetry()
    local num1 = 0
    local bool1 = false
    local bool2 = false
    local num2 = 0
    local num3 = 0
    local var1 = nil
    local var2 = nil
    local var3 = nil
    local num4 = 0
    local var4 = nil

    local function sendSummary(endReason: string)
        if bool2 or not bool1 then
            return
        end
        bool2 = true
        CloudPlayTelemetry.logRestyleSessionSummary({
            endReason = endReason,
            filterEnabledAtEnd = var2 == true,
            secondsWithFilterOff = num4 + (if var3 then os.clock() - var3 else 0),
            toggleCount = num2,
            popoverOpenCount = num3
        })
    end

    local module = {}

    local function scheduleExpiry()
        if var4 then
            task.cancel(var4)
            var4 = nil
        end

        local secondsLeft = getSecondsLeft()

        if not secondsLeft or bool2 then
            return
        end
        var4 = task.delay(math.max(0, secondsLeft), function()
            var4 = nil

            if hasTimeRunOut() then
                module.timerExpired()
                return
            end
            scheduleExpiry()
        end)
    end

    function module.mount()
        num1 += 1
        return function()
            num1 -= 1

            module.popoverClosed("hidden")

            task.defer(function()
                if num1 == 0 then
                    sendSummary(if hasTimeRunOut() then "timer_expired" else "left_early")
                end
            end)
        end
    end

    function module.chipShown()
        if bool1 then
            return
        end
        bool1 = true
        CloudPlayTelemetry.logRestyleChipShown()

        local cloudClientService = getCloudClientService()
        if cloudClientService then
            cloudClientService:GetPropertyChangedSignal("SessionTimeLimit"):Connect(scheduleExpiry)
        end
        scheduleExpiry()
    end

    function module.popoverOpened()
        if var1 then
            return
        end
        var1 = os.clock()
        num3 += 1
        CloudPlayTelemetry.logRestylePopoverOpened()
    end

    function module.popoverClosed(arg1)
        local var5 = var1
        if not var5 then
            return
        end
        var1 = nil
        CloudPlayTelemetry.logRestylePopoverClosed(arg1, (os.clock() - var5) * 1000)
    end

    function module.toggled(bool3: boolean)
        num2 += 1
        CloudPlayTelemetry.logRestyleToggled(bool3, num2)
    end

    function module.filterChanged(bool3: boolean)
        if var2 == bool3 then
            return
        end
        var2 = bool3
        if bool3 then
            if var3 then
                num4 += os.clock() - var3
                var3 = nil
            end
        else
            var3 = os.clock()
        end
    end

    function module.timerExpired()
        sendSummary("timer_expired")
    end

    return module
end

return createRestyleSessionTelemetry
