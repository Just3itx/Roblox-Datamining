-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:21:21Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local HttpService = game:GetService("HttpService")

local VrCommonParent = script:FindFirstAncestor("VrCommon").Parent

local Url = require(VrCommonParent.Http).Url

local function isSameSitePath(input: string): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return string.sub(input, 1, 1) == "/"
        and string.find(string.sub(input, 2, 2), "[/\\]") == nil
        and string.find(input, "[%s%c]") == nil
end

local function buildLoginRedirectUrl(input: string, input2: string, num1: number): string
    if not isSameSitePath(input) then
        error("buildLoginRedirectUrl: returnPath must be a same-site relative path", 2)
    end
    local str1 = table.concat({ `at={HttpService:UrlEncode(input2)}`, `returnUrl={HttpService:UrlEncode(input)}`, `tuid={HttpService:UrlEncode(tostring(num1))}` }, "&")
    return `{Url.WWW_URL}login-redirect/v2?{str1}`
end

return buildLoginRedirectUrl
