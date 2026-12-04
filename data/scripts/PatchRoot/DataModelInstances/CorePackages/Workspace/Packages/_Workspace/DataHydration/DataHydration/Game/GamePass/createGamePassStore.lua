-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydration = script:FindFirstAncestor("DataHydration")
local DataHydrationParent = DataHydration.Parent

local DiscoveryUtils = require(DataHydrationParent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local Signals = require(DataHydrationParent.Signals)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
local _DataHydrationTypes = require(DataHydration.DataHydrationTypes)

local _GamePassStoreTypes = require(script.Parent.GamePassStoreTypes)
local GamePassUrlBuilder = require(script.Parent.GamePassUrlBuilder)
local fetchGamePasses = require(script.Parent.fetchGamePasses)
local requestRevokeGamePassOwnership = require(script.Parent.requestRevokeGamePassOwnership)

local function createGamePassStore()
    local dataCache = createDataCache()

    local cache = createDataCache()
    local dataResolver = createDataResolver({
        cache = cache,
        supportsMultiGet = false,
        logError = function(arg1)
            local statusCode = if type(arg1) == "table" and arg1.StatusCode then arg1.StatusCode else nil
            logResponseError("game-passes/v1/universes/.../game-passes", { StatusCode = statusCode })
            DiscoveryEventErrorLogger.reportError("GamePassStore", "Failed to fetch game passes", { err = tostring(arg1) })
        end,
        fetchFn = function(str1: string, _)
            return fetchGamePasses(str1):andThen(function(arg1): {string}
                local result = {}

                for _, value in arg1.gamePasses do
                    local str2 = tostring(value.id)
                    table.insert(result, str2)
                    dataCache.updateItems({ [str2] = value })
                end

                return result
            end)
        end
    })

    return {
        getPassesForUniverse = dataResolver.getCachedItem,
        getAndFetchPassesForUniverse = dataResolver.getAndFetchItem,
        fetchPassesForUniverse = dataResolver.fetchItem,
        getGamePassInfo = dataCache.getItem,
        updateGamePassInfo = dataCache.updateItem,
        updateGamePassInfos = dataCache.updateItems,
        updateUniversePasses = cache.updateItems,
        revokeOwnership = function(passId: string)
            local var1, var2 = Signals.createSignal(nil)

            local function readInfo() -- Luacid: Inlined by compiler; 4 call sites recovered
                return dataCache.getItem(passId).data(false)
            end

            local var3 = nil
            local var4 = readInfo()

            if var4 and var4.isOwned == true then
                dataCache.updateItem(passId, { id = var4.id, isOwned = false })
                var3 = readInfo()
            end

            local function markRevoked()
                local var5 = readInfo()

                if var5 and var5.isOwned == true then
                    dataCache.updateItem(passId, { id = var5.id, isOwned = false })
                end
                var2({ type = "success" })
            end

            requestRevokeGamePassOwnership(passId):andThen(function()
                markRevoked()
            end, function(statusMessage)
                local statusCode = if type(statusMessage) == "table" and statusMessage.StatusCode then statusMessage.StatusCode else nil

                if statusCode == 409 then
                    markRevoked()
                    return
                end

                if var3 ~= nil and readInfo() == var3 then
                    dataCache.updateItem(passId, { id = var3.id, isOwned = true })
                end

                local var5 = if type(statusMessage) == "table" and statusMessage.StatusMessage then statusMessage.StatusMessage elseif type(statusMessage) == "string" then statusMessage else nil
                logResponseError(GamePassUrlBuilder.REVOKE_OWNERSHIP_ENDPOINT, { StatusCode = statusCode })
                local reportError = DiscoveryEventErrorLogger.reportError
                local str1 = "GamePassStore"
                local str2 = "Failed to revoke game pass ownership"
                local tbl1 = {
                    passId = passId,
                    statusCode = statusCode,
                    statusMessage = var5,
                    httpError = if type(statusMessage) == "table" and statusMessage.HttpError then tostring(statusMessage.HttpError) else nil
                }
                reportError(str1, str2, tbl1)

                var2({ type = "error", errorType = "NetworkError", statusCode = statusCode, statusMessage = var5 })
            end)

            return var1
        end,
        clear = function()
            cache.clear()
            dataResolver.clear()
            dataCache.clear()
        end,
        dispose = function()
            dataResolver.dispose()
            dataCache.dispose()
        end
    }
end
return createGamePassStore
