-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:21:22Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local HttpService = game:GetService("HttpService")

local function buildWebTaskUri(input: string): string
    return `ovrweb://webtask?uri={HttpService:UrlEncode(input)}`
end

return buildWebTaskUri
