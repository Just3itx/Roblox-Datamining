-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:41:41Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialCarouselParent = script:FindFirstAncestor("SocialCarousel").Parent

local React = require(SocialCarouselParent.React)

local num1 = math.max(game:DefineFastInt("SocialCarouselFriendRequestPresencePollInterval", 60), 1)

local function useFriendRequestPollTrigger<T>(func1: (...any) -> (...any), callback: (...any) -> (...any), tbl1, tbl2)
    local var1 = React.useRef(nil)
    local var2 = React.useCallback(function()
        var1.current = os.clock()
        callback()
    end, { callback })

    local var3 = React.useCallback(function()
        if not func1() then
            return
        end
        local current = var1.current
        if current and os.clock() - current < num1 then
            return
        end
        var2()
    end, { func1, var2 })

    React.useEffect(function()
        var3()

        local var4 = nil
        local function schedulePoll()
            local current = var1.current
            local var5 = if current then num1 - (os.clock() - current) else 0
            local delay = task.delay

            if not (var5 > 0) then
                var5 = num1
            end

            var4 = delay(var5, function()
                var3()
                schedulePoll()
            end)
        end
        schedulePoll()

        return function()
            task.cancel(var4)
        end
    end, { var3 })

    React.useEffect(function()
        local function onRefreshRequested()
            if func1() then
                var2()
            end
        end

        local connection = if tbl1 then tbl1:connect(onRefreshRequested) else nil
        local connection2 = if tbl2 then tbl2:connect(var3) else nil

        return function()
            if connection then
                connection:disconnect()
            end
            if connection2 then
                connection2:disconnect()
            end
        end
    end, {
        func1,
        var2,
        var3,
        tbl1,
        tbl2
    })
end
return useFriendRequestPollTrigger
