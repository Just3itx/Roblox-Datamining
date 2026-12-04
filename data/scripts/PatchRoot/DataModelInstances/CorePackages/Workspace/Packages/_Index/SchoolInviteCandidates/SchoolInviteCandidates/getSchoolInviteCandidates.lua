-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:01:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent
local scriptParentParent = scriptParent.Parent

local HttpClient = require(scriptParentParent.HttpClient)
local UrlBase = require(scriptParentParent.UrlBuilder).UrlBase

local _Types = require(scriptParent.Types)

local url = `{UrlBase.APIS}/school-verification-api/v1/school-verification/invite-candidates`

local function getSchoolInviteCandidates(network)
    local var1 = HttpClient.fetch({
        method = "GET",
        url = url,
        analyticsKey = "school-verification.get-invite-candidates",
        network = network,
        decode = function(arg1)
            if type(arg1) ~= "table" then
                error("invite-candidates response is not an object")
            end
            local result = {}
            for _, value in arg1.data do
                table.insert(result, { userId = tostring(value.userId), invited = value.invited })
            end
            return result
        end
    })

    return HttpClient.asPromise(var1)
end

return getSchoolInviteCandidates
