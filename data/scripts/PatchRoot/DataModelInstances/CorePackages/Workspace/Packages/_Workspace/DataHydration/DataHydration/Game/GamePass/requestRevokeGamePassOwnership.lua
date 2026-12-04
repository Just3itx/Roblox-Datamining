-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:27Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydrationParent = script:FindFirstAncestor("DataHydration").Parent

local HttpRequest = require(DataHydrationParent.HttpRequest)
local Promise = require(DataHydrationParent.Promise)
local HttpService = game:GetService("HttpService")

local GamePassUrlBuilder = require(script.Parent.GamePassUrlBuilder)

local var1 = HttpRequest.config({
    requestFunction = function(str1: string, str2: string, tbl1)
        return HttpRequest.requestFunctions.RequestInternal(str1, str2, tbl1)
    end
})

local function isUnreadableSuccess(arg1): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    if type(arg1) ~= "table" then
        return false
    end

    return arg1.HttpError == Enum.HttpError.OK and arg1.StatusCode == nil
end

local function requestRevokeGamePassOwnership(str1: string)
    local revokeOwnershipUrl = GamePassUrlBuilder.buildRevokeOwnershipUrl(str1)
    return var1(revokeOwnershipUrl, "POST", { postBody = HttpService:JSONEncode({}) }):catch(function(arg1)
        if isUnreadableSuccess(arg1) then
            return nil
        end
        return Promise.reject(arg1)
    end)
end

return requestRevokeGamePassOwnership
