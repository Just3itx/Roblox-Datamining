-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:21:22Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)

local tbl1 = {
    [30] = PurchaseError.VIPServerTooManyFreeServersOnGame,
    [31] = PurchaseError.VIPServerTooManyTotalActiveFreeServers
}

local function parseVIPServerPurchaseError(arg1)
    local errors = if type(arg1) == "table" then arg1.errors else nil
    local code = errors and errors[1] and errors[1].code
    if code then
        arg1 = tbl1[code] or arg1
    end

    return arg1
end

return parseVIPServerPurchaseError
