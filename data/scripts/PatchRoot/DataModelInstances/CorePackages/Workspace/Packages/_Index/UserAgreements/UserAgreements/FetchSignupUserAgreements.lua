-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:51:39Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local UserAgreementsParent = script:FindFirstAncestor("UserAgreements").Parent

local Url = require(UserAgreementsParent.Http).Url
local Logger = require(UserAgreementsParent.Loggers).Logger
local logger = Logger.new(Logger, "UserAgreements")

local UserAgreementsCounterNames = require(script.Parent.UserAgreementsCounterNames)

game:DefineFastInt("LuaFetchUpdatedUserAgreementsErrorsThrottling", 10000)

return function(arg1, arg2)
    local url = Url.APIS_URL .. "user-agreements/v1/agreements-resolution-signup/Web"
    return arg1(url, "GET"):andThen(function(arg3)
        if arg3.responseCode == 200 then
            return arg3.responseBody
        end
    end, function(arg3)
        local var2 = logger
        local format = string.format

        local url2 = url
        local status = tostring(arg3.HttpError)
        local isJsonValid = arg3.isJSONValid
        var2:warning(format("Url: %s, Status: %s, isJSONValid: %s", url2, status, tostring(isJsonValid)))

        if not arg2 then
            return
        end

        arg2.Diag:reportCounter(UserAgreementsCounterNames.FetchAgreementsHttpRequestFailure, 1)
        arg2.InfluxDb:reportSeries(
            script.Name,
            {
                url = url,
                statusCode = arg3.StatusCode,
                errorMessage = arg3.Body
            },
            game:GetFastInt("LuaFetchUpdatedUserAgreementsErrorsThrottling")
        )
    end)
end
