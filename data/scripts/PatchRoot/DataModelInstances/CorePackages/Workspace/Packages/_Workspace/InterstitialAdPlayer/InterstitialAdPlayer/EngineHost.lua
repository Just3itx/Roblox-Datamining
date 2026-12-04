-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:32:06Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent

local AdSession = require(scriptParent.AdSession)
local _types = require(scriptParent.types)

return {
    createEngineHost = function(tbl1)
        local currentCancelled = nil

        local bool1 = true
        local currentCallback = nil
        tbl1.visibilityChanged.Event:Connect(function(bool2: boolean)
            bool1 = bool2
            if currentCallback then
                currentCallback(bool2)
            end
        end)

        return {
            config = tbl1.ad,
            userId = tbl1.userId,
            experience = tbl1.experience,
            reportResult = function(cancelled)
                currentCancelled = cancelled

                if cancelled == AdSession.Result.Cancelled then
                    tbl1.finished:Fire(cancelled)
                end
            end,
            reportReadyToEnter = function()
                tbl1.finished:Fire(currentCancelled)
            end,
            requestScreenOrientation = function(arg1)
                if tbl1.screenOrientationRequested then
                    tbl1.screenOrientationRequested:Fire(arg1)
                end
            end,
            subscribeVisibility = function(callback: (...any) -> (...any))
                currentCallback = callback
                if not bool1 then
                    callback(false)
                end
                return function()
                    if currentCallback == callback then
                        currentCallback = nil
                    end
                end
            end
        }
    end
}
