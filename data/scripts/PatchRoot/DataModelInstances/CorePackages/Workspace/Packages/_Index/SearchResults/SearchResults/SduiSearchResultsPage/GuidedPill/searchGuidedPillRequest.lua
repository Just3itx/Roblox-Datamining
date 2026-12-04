-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local Promise = require(SearchResultsParent.Promise)
local getSduiClientPageScope = require(SearchResultsParent.SduiCoreSystem).getSduiClientPageScope
local getSduiApiStore = require(SearchResultsParent.SduiSharedUtilities).getSduiApiStore
local SduiSearchGuidedPillScope = require(script.Parent.SduiSearchGuidedPillScope)

local Fields = SduiSearchGuidedPillScope.Fields

local function isBusy(configKey: string) -- Luacid: Inlined by compiler; 2 call sites recovered
    return getSduiApiStore().isInFlight(configKey)
end

local function nonEmptyString(str1: string?): string? -- Luacid: Inlined by compiler; 2 call sites recovered
    return if str1 == nil or str1 == "" then nil else str1
end

local function readBoundSuggestions(suggestions)
    local result = {}
    if suggestions == nil then
        return result
    end
    for _, suggestion in suggestions do
        local id = nonEmptyString(suggestion.id)
        local query = nonEmptyString(suggestion.displayName)
        if id ~= nil and string.match(id, "^sug_%d+$") and query ~= nil then
            table.insert(result, { id = id, query = query })
        end
    end
    return result
end

local function isKnownOption(configKey: string, id: string, tbl1) -- Luacid: Inlined by compiler; 1 call site recovered
    if id == "orig" then
        return true
    end
    local suggestionsForRequest = SduiSearchGuidedPillScope.getSuggestionsForRequest(configKey)
    if suggestionsForRequest ~= nil then
        tbl1 = suggestionsForRequest
    end

    for _, value in tbl1 do
        if value.id == id then
            return true
        end
    end
    return false
end

local function rollBack(configKey: string, selectedOption: string, arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    local sduiClientPageScope = getSduiClientPageScope(configKey)
    if sduiClientPageScope.get(Fields.SelectedPill) ~= selectedOption then
        return
    end
    sduiClientPageScope.set(Fields.SelectedPill, arg1)
    if arg1 == nil then
        sduiClientPageScope.set(Fields.Suggestions, nil)
    end
end

return {
    tapPill = function(tbl1)
        local configKey = tbl1.configKey
        local selectedOption = tbl1.selectedOption

        if isBusy(configKey) then
            return nil
        end

        local tbl2 = readBoundSuggestions(tbl1.suggestions)
        local sduiClientPageScope = getSduiClientPageScope(configKey)

        if not isKnownOption(configKey, selectedOption, tbl2) then
            if tbl1.onUnknownOption then
                tbl1.onUnknownOption()
            end
            return nil
        end
        local var1 = sduiClientPageScope.get(Fields.SelectedPill)
        if typeof(var1) == "string" and var1 == selectedOption then
            return nil
        end

        SduiSearchGuidedPillScope.freezeSuggestions(configKey, tbl2)
        sduiClientPageScope.set(Fields.SelectedPill, selectedOption)
        return getSduiApiStore().refreshFromApi({ configKey = configKey, loadTimer = tbl1.loadTimer }):andThen(function(arg1)
            if arg1 ~= nil then
                return arg1
            end

            SduiSearchGuidedPillScope.clear(configKey)
            return Promise.reject("Guided pill refresh released")
        end):catch(function(arg1)
            rollBack(configKey, selectedOption, var1)
            return Promise.reject(arg1)
        end)
    end,
    refreshFeed = function(tbl1)
        if isBusy(tbl1.configKey) then
            return nil
        end
        return getSduiApiStore().refreshFromApi({ configKey = tbl1.configKey, loadTimer = tbl1.loadTimer }):andThen(function<T>(arg1: T): T
            if arg1 == nil then
                SduiSearchGuidedPillScope.clear(tbl1.configKey)
            end
            return arg1
        end):catch(function() end)
    end
}
