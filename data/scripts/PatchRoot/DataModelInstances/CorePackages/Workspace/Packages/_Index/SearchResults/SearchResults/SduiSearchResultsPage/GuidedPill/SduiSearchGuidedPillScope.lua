-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local getSduiClientPageScope = require(SearchResultsParent.SduiCoreSystem).getSduiClientPageScope

local Fields = { SelectedPill = "selectedPill", Suggestions = "suggestions" }

local function isOptionId(arg1): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return typeof(arg1) == "string" and arg1 ~= ""
end

return {
    Fields = Fields,
    clear = function(str1: string)
        local sduiClientPageScope = getSduiClientPageScope(str1)
        sduiClientPageScope.set(Fields.SelectedPill, nil)
        sduiClientPageScope.set(Fields.Suggestions, nil)
    end,
    getSelectedOptionForRequest = function(str1: string)
        local var1 = getSduiClientPageScope(str1).get(Fields.SelectedPill)
        return if isOptionId(var1) then var1 else nil
    end,
    freezeSuggestions = function(str1: string, tbl2)
        local sduiClientPageScope = getSduiClientPageScope(str1)
        if #tbl2 == 0 or sduiClientPageScope.get(Fields.Suggestions) ~= nil then
            return
        end
        sduiClientPageScope.set(Fields.Suggestions, tbl2)
    end,
    getSuggestionsForRequest = function(str1: string)
        return getSduiClientPageScope(str1).get(Fields.Suggestions)
    end
}
