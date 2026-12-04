-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:41Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local function getSearchAutocompleteConfigKey(input: string): string
    return string.format(
        "SearchAutocomplete-%s-%s",
        HttpService:UrlEncode(LocalizationService.RobloxLocaleId),
        HttpService:UrlEncode(input)
    )
end

return getSearchAutocompleteConfigKey
