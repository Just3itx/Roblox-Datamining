-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:21:24Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local HttpService = game:GetService("HttpService")

local VrCommonParent = script:FindFirstAncestor("VrCommon").Parent

local HttpClient = require(VrCommonParent.HttpClient)
local _LuauPolyfill = require(VrCommonParent.LuauPolyfill)
local Url = require(VrCommonParent.Http).Url

local function getClientAssertion(networkImpl)
    return HttpClient.asPromise(
        HttpClient.createRequest({
            networkImpl = networkImpl,
            method = "GET",
            url = `{Url.AUTH_URL}v1/client-assertion/`,
            analyticsKey = "auth.client-assertion",
            decode = HttpClient.decodeJson(function(arg1)
                return if typeof(arg1) == "table" then arg1.clientAssertion else nil
            end),
            headers = {}
        })
    )
end

local function decodeTicket(arg1)
    local _, var1, var2 = HttpClient.decodeJson(function(): boolean
        return true
    end)(arg1)
    if var1 ~= nil then
        return nil, var1, var2
    end

    local rbxAuthenticationTicket = if arg1.headers then arg1.headers["rbx-authentication-ticket"] else nil

    if typeof(rbxAuthenticationTicket) ~= "string" or rbxAuthenticationTicket == "" then
        return nil, "missing authentication ticket", arg1.statusCode
    end
    return rbxAuthenticationTicket, nil, nil
end

local function fetchAuthTicket(arg1)
    local networkImpl = arg1 or HttpClient.createRequestInternalNetwork()
    return getClientAssertion(networkImpl):catch(function()
        return nil
    end):andThen(function(clientAssertion: string?)
        return HttpClient.asPromise(
            HttpClient.createRequest({
                networkImpl = networkImpl,
                method = "POST",
                url = `{Url.AUTH_URL}v1/authentication-ticket/`,
                body = if clientAssertion then HttpService:JSONEncode({ clientAssertion = clientAssertion }) else "{}",
                encode = HttpClient.encodeRaw("application/json"),
                analyticsKey = "auth.authentication-ticket",
                decode = decodeTicket,
                headers = {}
            })
        )
    end)
end
return fetchAuthTicket
