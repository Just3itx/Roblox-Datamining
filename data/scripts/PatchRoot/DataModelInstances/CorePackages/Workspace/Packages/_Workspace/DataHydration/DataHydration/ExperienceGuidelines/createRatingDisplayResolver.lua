-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:32:07Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydration = script:FindFirstAncestor("DataHydration")
local DataHydrationParent = DataHydration.Parent

local _HttpClient = require(DataHydrationParent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
local _DataHydrationTypes = require(DataHydration.DataHydrationTypes)

local fetchRatingDisplay = require(script.Parent.fetchRatingDisplay)
local _ExperienceGuidelinesStoreTypes = require(script.Parent.ExperienceGuidelinesStoreTypes)

local function toIds(tbl1) -- Luacid: Inlined by compiler; 1 call site recovered
    local var1 = table.create(#tbl1)
    for value, value2 in tbl1 do
        var1[value] = tostring(value2)
    end
    return var1
end

local function createRatingDisplayResolver(tbl1)
    local dataResolver = createDataResolver({
        cache = createDataCache(),
        queueProcessDelaySec = 0,
        replaceItems = true,
        ignoreResponsesAfterTimeout = true,
        fetchFn = function(tbl2)
            local tbl3 = {}
            for value in tbl2 do
                table.insert(tbl3, tonumber(value))
            end
            return fetchRatingDisplay.fetchBatchRatingDisplay(tbl3, tbl1)
        end
    })

    return {
        getRatingDisplay = function(num1: number)
            return (dataResolver.getCachedItem(tostring(num1)))
        end,
        getAndFetchRatingDisplay = function(num1: number)
            return (dataResolver.getAndFetchItem(tostring(num1)))
        end,
        getAndFetchRatingDisplays = function(tbl2)
            return dataResolver.getAndFetchItems((toIds(tbl2)))
        end,
        fetchRatingDisplay = function(num1: number)
            return (dataResolver.fetchItem(tostring(num1)))
        end,
        clear = dataResolver.clear,
        dispose = dataResolver.dispose
    }
end

return createRatingDisplayResolver
