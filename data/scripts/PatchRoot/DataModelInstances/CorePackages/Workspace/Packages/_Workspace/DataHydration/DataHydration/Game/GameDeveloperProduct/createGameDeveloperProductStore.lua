-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydration = script:FindFirstAncestor("DataHydration")
local DataHydrationParent = DataHydration.Parent

local Promise = require(DataHydrationParent.Promise)

local DiscoveryUtils = require(DataHydrationParent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
local _DataHydrationTypes = require(DataHydration.DataHydrationTypes)

local _GameDeveloperProductStoreTypes = require(script.Parent.GameDeveloperProductStoreTypes)
local fetchGameDeveloperProductStatuses = require(script.Parent.fetchGameDeveloperProductStatuses)

local function buildStatusesKey(str1: string, str2: string): string -- Luacid: Inlined by compiler; 1 call site recovered
    return str1 .. "|" .. str2
end

local function createGameDeveloperProductStore()
    local dataCache = createDataCache()

    local cache = createDataCache()
    local dataResolver = createDataResolver({
        cache = cache,
        supportsMultiGet = false,
        logError = function(arg1)
            local statusCode = if type(arg1) == "table" and arg1.StatusCode then arg1.StatusCode else nil
            logResponseError("game-transactions/v1/receipts", { StatusCode = statusCode })
            DiscoveryEventErrorLogger.reportError(
                "GameDeveloperProductStore",
                "Failed to fetch developer product statuses",
                {
                    err = tostring(arg1)
                }
            )
        end,
        fetchFn = function(str1: string, arg1)
            local var1, var2 = string.match(str1, "^(.-)|(.+)$")
            if var1 == nil or var2 == nil then
                return Promise.reject("Invalid developer product statuses key: " .. tostring(str1))
            end
            return fetchGameDeveloperProductStatuses.fetch(var1, var2):andThen(function(arg2)
                local tbl1 = ({})
                for k, pendingReceiptCount in arg2.counts do
                    tbl1[k] = { pendingReceiptCount = pendingReceiptCount }
                end

                local var3 = arg1 and arg1.data(false)
                if var3 and var3.counts then
                    for k in var3.counts do
                        if arg2.counts[k] == nil then
                            tbl1[k] = { pendingReceiptCount = 0 }
                        end
                    end
                end
                if next(tbl1) ~= nil then
                    dataCache.updateItems(tbl1)
                end
                return arg2
            end)
        end
    })

    return {
        getGameDeveloperProductInfo = dataCache.getItem,
        updateGameDeveloperProductInfos = dataCache.updateItems,
        fetchStatuses = function(str1: string, str2: string)
            dataResolver.fetchItem((buildStatusesKey(str1, str2)))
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
return createGameDeveloperProductStore
