-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:13Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydrationParent = script:FindFirstAncestor("DataHydration").Parent

local HttpService = game:GetService("HttpService")

local HttpClient = require(DataHydrationParent.HttpClient)

local _ExperienceGuidelinesStoreTypes = require(script.Parent.ExperienceGuidelinesStoreTypes)

local function bodyOf(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    local body = arg1.body
    assert(typeof(body) == "string", "rating display mock expects a JSON string body")
    return body
end

return {
    PEGI_7 = {
        sourceType = "RATING_SOURCE_TYPE_RA",
        source = "PEGI",
        rating = "PEGI 7",
        fullIconVariant = {
            contentId = "rbxassetid://0",
            widthPx = 64,
            heightPx = 78,
            aspectRatio = 0.82,
            contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
        },
        minimizedIconVariant = {
            contentId = "rbxassetid://0",
            widthPx = 24,
            heightPx = 29,
            aspectRatio = 0.82,
            contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
        },
        localizedDescriptorStrings = { "Mild Violence" },
        iarc = {
            raid = 2,
            ageId = 7,
            productId = "0-00000000",
            interactiveElementsStrings = { "In-Game Purchases" }
        }
    },
    CONTENT_MATURITY_MODERATE = {
        sourceType = "RATING_SOURCE_TYPE_CONTENT_MATURITY",
        source = "Roblox",
        rating = "Moderate",
        fullIconVariant = {
            contentId = "rbxassetid://0",
            widthPx = 64,
            heightPx = 64,
            aspectRatio = 1,
            contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
        },
        minimizedIconVariant = {
            contentId = "rbxassetid://0",
            widthPx = 24,
            heightPx = 24,
            aspectRatio = 1,
            contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
        },
        localizedDescriptorStrings = { "Moderate Violence" },
        contentMaturity = { creatorOverrides = "" }
    },
    createRatingDisplayMockNetwork = function(tbl1)
        local function ratingFor(universeId: number) -- Luacid: Inlined by compiler; 1 call site recovered
            local var1 = tbl1[universeId]
            if var1 == nil then
                return nil
            end
            local var2 = table.clone(var1)
            var2.universeId = universeId
            return var2
        end

        return HttpClient.createMockNetwork({
            routes = {{
                pattern = "/v2beta1/batch-rating-display",
                respond = function(arg1)
                    local displayRating = {}
                    for _, universeId in HttpService:JSONDecode((bodyOf(arg1))).universeIds do
                        local var1 = ratingFor(universeId)

                        if var1 then
                            table.insert(displayRating, var1)
                        end
                    end
                    return { displayRating = displayRating }
                end
            }}
        })
    end
}
