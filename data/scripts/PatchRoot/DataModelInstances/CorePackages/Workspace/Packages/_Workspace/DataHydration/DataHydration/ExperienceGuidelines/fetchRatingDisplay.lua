-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:11Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydrationParent = script:FindFirstAncestor("DataHydration").Parent

local HttpClient = require(DataHydrationParent.HttpClient)
local UrlBase = require(DataHydrationParent.UrlBuilder).UrlBase

local _ExperienceGuidelinesStoreTypes = require(script.Parent.ExperienceGuidelinesStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local module = {}

function module.fetchBatchRatingDisplay(universeIds, tbl1)
    local tbl2 = tbl1 or {}
    local var1 = fetch({
        network = tbl2.network,
        method = "POST",
        url = (tbl2.baseUrl or UrlBase.APIS) .. "/experience-guidelines-service/v2beta1/batch-rating-display",
        body = { universeIds = universeIds },
        analyticsKey = "experience-guidelines.rating-display.batch-get",
        decode = function(arg1)
            local result = ({})

            for _, universeId in universeIds do
                result[tostring(universeId)] = {}
            end
            for _, displayRating in arg1.displayRating or {} do
                local str1 = tostring(tonumber(displayRating.universeId))
                if result[str1] ~= nil then
                    result[str1] = { displayRating = displayRating }
                end
            end
            return result
        end
    })
    return asPromise(var1)
end

return module
