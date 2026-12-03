-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:52:10Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local _HttpClient = require(MomentsParent.HttpClient)
local _MomentsStoreTypes = require(MomentsParent.DataHydration.MomentsStoreTypes)
local _MomentsTypes = require(MomentsParent.MomentsTypes)
local Signals = require(MomentsParent.Signals)

local FFlagMomentsEngagementToastAnalytics = require(Moments.Flags.FFlagMomentsEngagementToastAnalytics)

local tbl1 = {
    "comments",
    "reactionMilestone",
    "likes",
    "rollup"
}

local signal = Signals.createSignal(false)

local function defaultSchedule(num1: number, func1: (...any) -> (...any))
    local var1 = task.delay(num1 / 1000, func1)
    return function()
        pcall(task.cancel, var1)
    end
end

local function observeRequest(arg1, callback: (...any) -> (...any))
    local bool1 = false
    local effect = nil

    local function stop() -- Luacid: Inlined by compiler; 3 call sites recovered
        if bool1 then
            return
        end
        bool1 = true
        if effect ~= nil then
            effect()
            effect = nil
        end
        arg1.dispose()
    end

    local function settle(arg2) -- Luacid: Inlined by compiler; 2 call sites recovered
        if bool1 or arg2.status == "pending" then
            return
        end

        stop()
        callback(arg2)
    end

    local var1 = arg1.state(false)
    if var1.status ~= "pending" then
        settle(var1)
        return stop
    end

    effect = Signals.createEffect(function(arg2)
        settle((arg1.state(arg2)))
    end)
    if bool1 and effect ~= nil then
        effect()
        effect = nil
    end

    return stop
end

local function createNextToastCoordinator(tbl2)
    local var1 = tbl2.schedule or defaultSchedule

    local getCurrentToast, var3 = Signals.createSignal(nil)
    local trigger = nil

    local var4, var5 = Signals.createSignal({})
    local num1 = 0
    local var6, var7 = Signals.createSignal(true)

    local var8, var9 = Signals.createSignal({})
    local num2 = 0

    local computed = Signals.createComputed(function(arg1)
        local tbl3 = ({})
        for _, value in var8(arg1) do
            for _, value2 in value do
                tbl3[value2] = true
            end
        end
        local result = {}
        for _, value in tbl1 do
            if tbl3[value] then
                table.insert(result, value)
            end
        end
        return result
    end)

    local computed2 = Signals.createComputed(function(arg1)
        for _, value in var4(arg1) do
            if not value(arg1) then
                return true
            end
        end
        return false
    end)

    local computed3 = Signals.createComputed(function(arg1)
        local bool1 = computed2(arg1) and var6(arg1)
        return bool1
            and getCurrentToast(arg1) == nil
            and not tbl2.getHasOtherToast(arg1)
            and not (tbl2.getIsUploading(arg1) or tbl2.getIsCoveringSheetOpen(arg1))
            and #computed(arg1) > 0
    end)

    local var10 = nil

    local var11 = nil
    local var12 = nil

    local bool1 = false
    local bool2 = false

    local function clearTimer() -- Luacid: Inlined by compiler; 5 call sites recovered
        if var12 ~= nil then
            var12()
            var12 = nil
        end
        bool1 = false
    end

    local var13 = nil

    local function enqueue(arg1, bool3: boolean) -- Luacid: unused: defined but never referenced
        if bool2 then
            return
        end
        local var14 = var10
        local tbl3 = {
            trigger = if arg1 == "open" or var14 ~= nil and var14.trigger == "open" then "open" else "live",
            fromPing = 0
        }

        if not bool3 then
            if var14 == nil then
                bool3 = false
            else
                bool3 = var14.fromPing
            end
        end

        tbl3.fromPing = bool3
        var10 = tbl3

        var13()
    end

    local function retryLater(num3: number, bool3: boolean) -- Luacid: Inlined by compiler; 2 call sites recovered
        clearTimer()
        bool1 = bool3
        var12 = var1(num3, function()
            var12 = nil
            bool1 = false

            if bool2 then
                return
            end
            local var14 = var10
            var10 = {
                trigger = if var14 == nil or var14.trigger ~= "open" then "live" else "open",
                fromPing = not (var14 == nil) and var14.fromPing
            }
            var13()
        end)
    end

    local function settle(tbl3, arg1)
        if arg1.status ~= "succeeded" or arg1.result == nil then
            return
        end
        local result = arg1.result
        if result.toast ~= nil then
            if FFlagMomentsEngagementToastAnalytics then
                trigger = tbl3.trigger
            end
            var3(result.toast)
        elseif result.retryAfter ~= nil then
            retryLater(math.clamp(result.retryAfter, 1, 1800) * 1000, false)
        elseif tbl3.fromPing then
            retryLater(2000, true)
        end
    end

    var13 = function()
        local var14 = var10
        if bool2 or var11 ~= nil or var14 == nil or not computed3(false) then
            return
        end
        var10 = nil
        var14 = bool1 and {
            trigger = var14.trigger,
            fromPing = true
        } or var14
        clearTimer()
        local bool3 = false
        local func1 = observeRequest(
            tbl2.postNextToast({ surface = "moments", kinds = computed(false), trigger = var14.trigger }, tbl2.network),
            function(arg1)
                bool3 = true
                var11 = nil
                settle(var14, arg1)
                var13()
            end
        )
        if not bool3 then
            var11 = func1
        end
    end

    local bool3 = false
    local tbl3 = {
        Signals.createEffect(function(arg1)
            local bool4 = next(var4(arg1)) ~= nil
            local var14 = computed3(arg1)

            local bool5 = bool4 and not bool3
            bool3 = bool4

            if not bool5 then
                if var14 then
                    var13()
                end
                return
            end

            if bool2 then
                return
            end
            local var15 = var10
            var10 = {
                trigger = "open",
                fromPing = not (var15 == nil) and var15.fromPing
            }
            var13()
        end)
    }
    local function ping()
        if bool2 then
            return
        end
        local var14 = var10
        var10 = {
            trigger = if var14 == nil or var14.trigger ~= "open" then "live" else "open",
            fromPing = true
        }

        var13()
    end

    local function request(arg1)
        if bool2 then
            return
        end
        local var14 = var10
        var10 = {
            trigger = if arg1 == "open" or var14 ~= nil and var14.trigger == "open" then "open" else "live",
            fromPing = not (var14 == nil) and var14.fromPing
        }
        var13()
    end

    local function markSurfaceVisible(arg1)
        num1 += 1
        local num3 = num1
        var5(function(arg2)
            local var14 = table.clone(arg2)
            var14[num3] = arg1 or signal
            return var14
        end)
        return function()
            var5(function(arg2)
                if arg2[num3] == nil then
                    return arg2
                end
                local var14 = table.clone(arg2)
                var14[num3] = nil
                return var14
            end)
        end
    end

    local function setForegrounded(bool4: boolean) -- Luacid: Inlined by compiler; 2 call sites recovered
        if bool4 and not (var6(false) or bool2) then
            local var14 = var10
            var10 = {
                trigger = "open",
                fromPing = not (var14 == nil) and var14.fromPing
            }
            var13()
        end

        var7(bool4)
    end

    local function registerKinds(tbl4)
        num2 += 1
        local num3 = num2
        var9(function(arg1)
            local var14 = table.clone(arg1)
            var14[num3] = table.clone(tbl4)
            return var14
        end)
        return function()
            var9(function(arg1)
                if arg1[num3] == nil then
                    return arg1
                end
                local var14 = table.clone(arg1)
                var14[num3] = nil
                return var14
            end)
        end
    end

    local tbl4 = {}
    if tbl2.onAppHidden ~= nil and tbl2.onAppShown ~= nil then
        local onAppHidden = tbl2.onAppHidden

        table.insert(tbl4, onAppHidden:Connect(function()
            setForegrounded(false)
        end))

        local onAppShown = tbl2.onAppShown

        table.insert(tbl4, onAppShown:Connect(function()
            setForegrounded(true)
        end))
    end

    return {
        getCurrentToast = getCurrentToast,
        getCurrentToastTrigger = function()
            return trigger
        end,
        ping = ping,
        request = request,
        markSurfaceVisible = markSurfaceVisible,
        setForegrounded = setForegrounded,
        registerKinds = registerKinds,
        toastClosed = function()
            if getCurrentToast(false) == nil then
                return
            end

            if not bool2 then
                local var14 = var10
                var10 = {
                    trigger = if var14 == nil or var14.trigger ~= "open" then "live" else "open",
                    fromPing = not (var14 == nil) and var14.fromPing
                }
                var13()
            end

            if FFlagMomentsEngagementToastAnalytics then
                trigger = nil
            end
            var3(nil)
        end,
        dispose = function()
            bool2 = true
            var10 = nil
            clearTimer()

            if var11 ~= nil then
                var11()
                var11 = nil
            end
            for _, value in tbl3 do
                value()
            end
            table.clear(tbl3)
            for _, value in tbl4 do
                value:Disconnect()
            end
            table.clear(tbl4)
        end
    }
end
return createNextToastCoordinator
