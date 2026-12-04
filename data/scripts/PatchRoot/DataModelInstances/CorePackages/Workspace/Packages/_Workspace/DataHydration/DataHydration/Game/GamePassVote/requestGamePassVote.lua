-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:34Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydrationParent = script:FindFirstAncestor("DataHydration").Parent

local Http = require(DataHydrationParent.Http)
local HttpRequest = require(DataHydrationParent.HttpRequest)
local Promise = require(DataHydrationParent.Promise)
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(DataHydrationParent.UrlBuilder).UrlBuilder

local Url = Http.Url

local urlBuilder = UrlBuilder.new({ base = Url.APIS_URL, path = "voting-api/vote/game-pass/{gamePassId}" })

local var1 = HttpRequest.config({
    requestFunction = function(str1: string, str2: string, tbl1)
        return HttpRequest.requestFunctions.RequestInternal(str1, str2, tbl1)
    end,
    maxRetryCount = 0
})

local function requestGamePassVote(gamePassId: string, bool1: boolean?)
    local var2 = urlBuilder({ gamePassId = gamePassId })
    if bool1 ~= nil then
        var2 = `{var2}?vote={tostring(bool1)}`
    end

    return var1(var2, "POST", { postBody = HttpService:JSONEncode({}) }):andThen(function(arg1)
        local responseBody = arg1 and arg1.responseBody
        if type(responseBody) == "table" and responseBody.success == false then
            return Promise.reject({ refused = true, reasonForNotVoteable = responseBody.modalType })
        end

        local model = if type(responseBody) == "table" and responseBody.success == true then responseBody.model else nil
        local var3 = if type(model) == "table" then tonumber(model.upVotes) else nil
        local var4 = if type(model) == "table" then tonumber(model.downVotes) else nil

        if var3 == nil or var4 == nil then
            return Promise.reject({})
        end
        return { upVotes = var3, downVotes = var4 }
    end)
end

return requestGamePassVote
