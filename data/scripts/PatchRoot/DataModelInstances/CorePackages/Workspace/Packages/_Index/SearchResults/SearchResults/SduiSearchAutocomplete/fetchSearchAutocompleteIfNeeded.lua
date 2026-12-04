-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:38Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local HttpService = game:GetService("HttpService")

local DataStatus = require(SearchResultsParent.DataHydration).DataStatus
local Url = require(SearchResultsParent.Http).Url
local SduiSharedUtilities = require(SearchResultsParent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore

local getSearchAutocompleteConfigKey = require(script.Parent.getSearchAutocompleteConfigKey)
local prewarmSearchAutocompleteTemplates = require(script.Parent.prewarmSearchAutocompleteTemplates)
local SearchAutocompleteInputDataIdentifier = require(script.Parent.SearchAutocompleteInputDataIdentifier)
local SearchAutocompleteSurface = require(script.Parent.SearchAutocompleteSurface)

local function getSearchAutocompleteUrl(input: string): string -- Luacid: Inlined by compiler; 1 call site recovered
    return string.format("%sgames-autocomplete/v2/get-suggestion/%s", Url.APIS_URL, HttpService:UrlEncode(input))
end

local function fetchSearchAutocompleteIfNeeded(str1: string, loadTimer, func1: ((...any) -> (...any))?)
    local configKey = getSearchAutocompleteConfigKey(str1)
    return prewarmSearchAutocompleteTemplates():andThen(function()
        if func1 and not func1() then
            return nil
        end
        local searchAutocomplete = require(SearchResultsParent.ServiceContractsProto).apppageplatform.search.search_autocomplete
        local sduiApiStore = getSduiApiStore()
        local var1, var2 = sduiApiStore.getData(configKey)
        local bool1 = var1.status(false) == DataStatus.Failed

        local bool2 = not (bool1 or var2)
            and not sduiApiStore.isInFlight(configKey)
            and sduiApiStore.getInputData(configKey, SearchAutocompleteInputDataIdentifier) ~= nil

        return sduiApiStore.fetchIfNeeded({
            responseType = SduiResponseType.Protobuf,
            url = getSearchAutocompleteUrl(str1),
            surfaceKey = SearchAutocompleteSurface,
            configKey = configKey,
            loadTimer = loadTimer,
            apiProto = searchAutocomplete.GetSearchAutocompleteResponse,
            parseTemplateEntriesFromResponse = function()
                return {}, {}, {}
            end,
            parseLocalizedLiteralsFromResponse = function()
                return getSduiTemplateStore().getLocalizedLiterals()
            end,
            enableTemplateCache = true,
            isResponseCurrent = function(): boolean
                return getSearchAutocompleteConfigKey(str1) == configKey
            end
        }, bool1):andThen(
            function()
                return bool2
            end
        )
    end)
end
return fetchSearchAutocompleteIfNeeded
