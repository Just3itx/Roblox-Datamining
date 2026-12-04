-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:29Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydration = script:FindFirstAncestor("DataHydration")
local DataHydrationParent = DataHydration.Parent

local DiscoveryUtils = require(DataHydrationParent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local Signals = require(DataHydrationParent.Signals)
local StatusCodes = require(DataHydrationParent.Http).StatusCodes

local createDataCache = require(DataHydration.createDataCache)
local _DataHydrationTypes = require(DataHydration.DataHydrationTypes)
local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local FFlagDataHydrationAccountReset = require(DataHydrationParent.SharedFlags).FFlagDataHydrationAccountReset

local GamePassVoteDerivedFields = require(script.Parent.GamePassVoteDerivedFields)
local _GamePassVoteStoreTypes = require(script.Parent.GamePassVoteStoreTypes)
local requestGamePassVote = require(script.Parent.requestGamePassVote)

local function countFor(userVote: boolean?, bool1: boolean): number -- Luacid: Inlined by compiler; 4 call sites recovered
    return if userVote == bool1 then 1 else 0
end

local function applyUserVote(arg1, userVote: boolean?)
    return {
        totalUpVotes = math.max(0, arg1.totalUpVotes - countFor(arg1.userVote, true) + countFor(userVote, true)),
        totalDownVotes = math.max(0, arg1.totalDownVotes - countFor(arg1.userVote, false) + countFor(userVote, false)),
        userVote = userVote
    }
end

local function createGamePassVoteStore(tbl1)
    local observeLocalPlayerUserId = tbl1 and tbl1.observeLocalPlayerUserId or DataHydrationUtils.observeLocalPlayerUserId

    local dataCache = createDataCache(nil, nil, FFlagDataHydrationAccountReset and { observeLocalUser = false } or nil)

    local tbl2 = ({})
    local tbl3 = ({})
    local tbl4 = ({})
    local tbl5 = ({})
    local tbl6 = ({})

    local num1 = 0

    local function nextSequence(str1: string) -- Luacid: Inlined by compiler; 4 call sites recovered
        local var1 = (tbl2[str1] or 0) + 1
        tbl2[str1] = var1
        return var1
    end

    local function confirm(str1: string, arg1, num2: number) -- Luacid: Inlined by compiler; 2 call sites recovered
        if (tbl6[str1] or 0) < num2 then
            tbl5[str1] = arg1
            tbl6[str1] = num2
        end
    end

    local function showConfirmedUnlessPending(gamePassId: string) -- Luacid: Inlined by compiler; 3 call sites recovered
        local var1 = tbl5[gamePassId]
        if var1 and not tbl4[gamePassId] then
            dataCache.replaceItem(gamePassId, var1)
        end
    end

    local function updateUserVote(gamePassId: string, userVote: boolean?, bool1: boolean?)
        local var1, var2 = Signals.createSignal(nil)
        local var3 = nextSequence(gamePassId)
        local num2 = num1
        tbl3[gamePassId] = var3
        tbl4[gamePassId] = true
        local function settle() -- Luacid: Inlined by compiler; 2 call sites recovered
            if tbl3[gamePassId] == var3 then
                tbl4[gamePassId] = nil
            end
            showConfirmedUnlessPending(gamePassId)
        end

        local var4 = dataCache.getItem(gamePassId).data(false)
        if var4 and not bool1 then
            dataCache.replaceItem(gamePassId, (applyUserVote(var4, userVote)))
        end

        requestGamePassVote(gamePassId, userVote):andThen(function(arg1)
            local bool2 = tbl3[gamePassId] == var3
            local str1 = gamePassId
            local tbl7 = {
                totalUpVotes = arg1.upVotes,
                totalDownVotes = arg1.downVotes,
                userVote = userVote
            }
            local var5 = if bool2 then nextSequence(gamePassId) else var3
            confirm(str1, tbl7, var5)
            settle()
            var2({ type = "success" })
        end, function(arg1)
            local bool2 = tbl3[gamePassId] == var3
            local bool3 = type(arg1) == "table" and arg1.refused == true
            local statusCode = if type(arg1) == "table" then arg1.StatusCode else nil
            local reasonForNotVoteable = if statusCode == StatusCodes.TOO_MANY_REQUESTS then "FloodCheckThresholdMet" elseif type(arg1) == "table" then arg1.reasonForNotVoteable else nil

            if not bool3 then
                logResponseError("voting-api/vote/game-pass", { StatusCode = statusCode })
                DiscoveryEventErrorLogger.reportError(
                    "GamePassVoteStore",
                    "Failed to update game pass vote",
                    { gamePassId = gamePassId, statusCode = statusCode }
                )
            end

            settle()

            if num2 ~= num1 then
                var2({ type = "superseded" })
            elseif bool3 or bool2 then
                var2({ type = "error", reasonForNotVoteable = reasonForNotVoteable })
            else
                var2({ type = "superseded" })
            end
        end)

        return var1
    end

    local function clear()
        num1 += 1
        for value, value2 in tbl2 do
            tbl2[value] = value2 + 1
            tbl6[value] = value2 + 1
        end
        table.clear(tbl5)
        table.clear(tbl3)
        table.clear(tbl4)
        dataCache.clear()
    end

    local var1 = observeLocalPlayerUserId(clear)

    return {
        getGamePassVote = function(str1: string)
            return (dataCache.getItem(str1))
        end,
        updateGamePassVotes = function(tbl7)
            local tbl8 = ({})
            for value, value2 in tbl7 do
                confirm(value, value2, (nextSequence(value)))

                if not tbl4[value] then
                    tbl8[value] = value2
                end
            end
            dataCache.replaceItems(tbl8)
        end,
        markGamePassVoteUnavailable = function(str1: string)
            tbl5[str1] = nil
            tbl6[str1] = nextSequence(str1)
            dataCache.replaceItem(str1, nil)
        end,
        updateUserVote = updateUserVote,
        calculateDerivedField = GamePassVoteDerivedFields.calculateDerivedField,
        clear = clear,
        dispose = function()
            var1()
            dataCache.dispose()
        end
    }
end
return createGamePassVoteStore
