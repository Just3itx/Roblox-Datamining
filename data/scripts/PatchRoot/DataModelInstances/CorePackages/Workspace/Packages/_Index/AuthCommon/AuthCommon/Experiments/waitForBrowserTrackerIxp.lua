-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:32:07Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AuthCommonParent = script:FindFirstAncestor("AuthCommon").Parent

local _LuauPolyfill = require(AuthCommonParent.LuauPolyfill)
local Promise = require(AuthCommonParent.Promise)

local function isSettled(ixpLoadingStatus): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    return not (ixpLoadingStatus == Enum.IXPLoadingStatus.None) and ixpLoadingStatus ~= Enum.IXPLoadingStatus.Pending
end

return function(arg1, num1: number)
    local startTime = os.clock()
    local browserTrackerLayerLoadingStatus = arg1:GetBrowserTrackerLayerLoadingStatus()

    local function makeResult(outcome: string) -- Luacid: Inlined by compiler; 3 call sites recovered
        return {
            ready = outcome == "alreadyInitialized" or outcome == "initialized",
            outcome = outcome,
            initialStatus = browserTrackerLayerLoadingStatus.Name,
            elapsedMs = math.floor((os.clock() - startTime) * 1000)
        }
    end

    if isSettled(browserTrackerLayerLoadingStatus) then
        return Promise.resolve(
            (makeResult(
                if browserTrackerLayerLoadingStatus == Enum.IXPLoadingStatus.Initialized then "alreadyInitialized" else "error"
            ))
        )
    end
    return Promise.new(function(callback)
        local connection = nil
        local bool1 = false
        local function finish(str1: string) -- Luacid: unused: defined but never referenced
            if bool1 then
                return
            end
            bool1 = true
            if connection then
                connection:Disconnect()
            end
            callback((makeResult(str1)))
        end

        connection = arg1.OnBrowserTrackerLayerLoadingStatusChanged:Connect(function()
            local browserTrackerLayerLoadingStatus2 = arg1:GetBrowserTrackerLayerLoadingStatus()

            if not isSettled(browserTrackerLayerLoadingStatus2) then
                return
            end

            local str1 = if browserTrackerLayerLoadingStatus2 == Enum.IXPLoadingStatus.Initialized then "initialized" else "error"

            if bool1 then
                return
            end
            bool1 = true
            if connection then
                connection:Disconnect()
            end
            callback((makeResult(str1)))
        end)

        task.delay(num1, function()
            if bool1 then
                return
            end
            bool1 = true
            if connection then
                connection:Disconnect()
            end

            callback({
                ready = false,
                outcome = "timeout",
                initialStatus = browserTrackerLayerLoadingStatus.Name,
                elapsedMs = math.floor((os.clock() - startTime) * 1000)
            })
        end)
    end)
end
