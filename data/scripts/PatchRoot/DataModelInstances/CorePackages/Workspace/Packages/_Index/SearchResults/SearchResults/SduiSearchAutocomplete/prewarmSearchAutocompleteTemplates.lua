-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:43Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local SduiSharedUtilities = require(SearchResultsParent.SduiSharedUtilities)
local SduiCoreSystem = require(SearchResultsParent.SduiCoreSystem)
local Promise = require(SearchResultsParent.Promise)
local SearchAutocompleteSurface = require(script.Parent.SearchAutocompleteSurface)

local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiErrors = SduiCoreSystem.SduiErrors
local bool1 = false

local function hasAutocompleteTemplates(): boolean
    local sduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore()
    local cachedRobloxComponentToTemplateId = sduiTemplateStore.getCachedRobloxComponentToTemplateId(SearchAutocompleteSurface)
    local searchAutocompleteList = cachedRobloxComponentToTemplateId.SearchAutocompleteList
    local searchAutocompleteSuggestion = cachedRobloxComponentToTemplateId.SearchAutocompleteSuggestion
    return not (searchAutocompleteList == nil
        or searchAutocompleteSuggestion == nil
        or sduiTemplateStore.getTemplate(searchAutocompleteList) == nil)
        and sduiTemplateStore.getTemplate(searchAutocompleteSuggestion) ~= nil
end

local function prewarmSearchAutocompleteTemplates()
    local fetchSduiTemplates = SduiSharedUtilities.fetchSduiTemplates
    if fetchSduiTemplates == nil then
        return Promise.reject("Autocomplete requires client-driven templates")
    end

    local loadTimer = SduiLoadTimer.createLoadTimer(`{SearchAutocompleteSurface}Prewarm`)
    loadTimer.start("preload")
    return fetchSduiTemplates({ surfaceKeys = { SearchAutocompleteSurface }, loadTimer = loadTimer }, bool1):andThen(function()
        if not hasAutocompleteTemplates() then
            return Promise.reject("Autocomplete templates or mapping are missing")
        end
        bool1 = false
    end):catch(
        function(arg1)
            bool1 = true
            SduiLogger.reportError(
                SduiErrors.SduiErrorType.FailedToPrewarmTemplates,
                {
                    message = tostring(arg1),
                    name = SearchAutocompleteSurface
                },
                SearchAutocompleteSurface
            )
            return Promise.reject(arg1)
        end
    )
end
return prewarmSearchAutocompleteTemplates
