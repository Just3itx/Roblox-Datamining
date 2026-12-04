-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local DiscoveryEventErrorLogger = require(SearchResultsParent.DiscoveryUtils).DiscoveryEventErrorLogger

local function toLegacyAutocompleteSuggestion(tbl1)
    if tbl1 == nil then
        return nil
    end
    if typeof(tbl1.prefix) ~= "string" or tbl1.suggestions == nil then
        DiscoveryEventErrorLogger.reportError(
            "SearchAutocomplete",
            "toLegacyAutocompleteSuggestion: ranked data has no prefix or suggestions"
        )
        return nil
    end
    local entries = {}
    for _, suggestion in tbl1.suggestions do
        local searchQuery = suggestion.search_query
        if typeof(searchQuery) ~= "string" or searchQuery == "" then
            DiscoveryEventErrorLogger.reportError("SearchAutocomplete", "toLegacyAutocompleteSuggestion: row has no search_query")
            return nil
        end
        local suggestionType = suggestion.suggestion_type
        if suggestionType == "SUGGESTION_TYPE_RICH" then
            local tbl3 = {
                type = 0,
                searchQuery = searchQuery,
                canonicalTitle = 0,
                universeId = 0,
                position = 0
            }

            if suggestion.canonical_title and suggestion.canonical_title ~= "" then
                searchQuery = suggestion.canonical_title
            end

            tbl3.canonicalTitle = searchQuery

            tbl3.universeId = suggestion.universe_id
            tbl3.position = suggestion.position
            table.insert(entries, tbl3)
        else
            if suggestionType ~= "SUGGESTION_TYPE_QUERY" and suggestionType ~= "SUGGESTION_TYPE_TRENDING_QUERY" then
                DiscoveryEventErrorLogger.reportError(
                    "SearchAutocomplete",
                    "toLegacyAutocompleteSuggestion: unsupported suggestion_type",
                    {
                        suggestionType = tostring(suggestionType)
                    }
                )
                return nil
            end

            table.insert(entries, { type = 1, searchQuery = searchQuery, position = suggestion.position })
        end
    end
    return {
        prefix = tbl1.prefix,
        algorithmName = tbl1.algorithm_name or "",
        entries = entries
    }
end

return toLegacyAutocompleteSuggestion
