-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent
local _UniversalAppPolicy = require(SearchResultsParent.UniversalAppPolicy)

local FFlagSduiConditionalPropsAppPolicyCondition = require(SearchResultsParent.SharedFlags).FFlagSduiConditionalPropsAppPolicyCondition

local Surface = {
    SearchOmnisearchExperiences = "SearchOmnisearchExperiences",
    SearchPowerSearch = "SearchPowerSearch",
    SearchMarketplace = "SearchMarketplace",
    SearchOmnisearchGameItems = "SearchOmnisearchGameItems",
    HomeRecommendedForYou = "HomeRecommendedForYou"
}

local tbl2 = {}
tbl2[Surface.SearchOmnisearchExperiences] = function(arg1)
    return arg1.getShowInContextPersonalizedRecommendationsSearchOmnisearchExperiences()
end

tbl2[Surface.SearchPowerSearch] = function(arg1)
    return arg1.getShowInContextPersonalizedRecommendationsSearchPowerSearch()
end

tbl2[Surface.SearchMarketplace] = function(arg1)
    return arg1.getShowInContextPersonalizedRecommendationsSearchMarketplace()
end

tbl2[Surface.SearchOmnisearchGameItems] = function(arg1)
    return arg1.getShowInContextPersonalizedRecommendationsSearchOmnisearchGameItems()
end

tbl2[Surface.HomeRecommendedForYou] = function(arg1)
    return arg1.getShowInContextPersonalizedRecommendationsHomeRecommendedForYou()
end

return {
    Surface = Surface,
    isInContextRecommendationsEnabled = function(arg1, str1: string)
        local var1 = tbl2[str1]
        return not (var1 == nil)
            and (FFlagSduiConditionalPropsAppPolicyCondition
                and arg1.getShowInContextPersonalizedRecommendationsSettings()
                and var1(arg1)
                or false)
    end
}
