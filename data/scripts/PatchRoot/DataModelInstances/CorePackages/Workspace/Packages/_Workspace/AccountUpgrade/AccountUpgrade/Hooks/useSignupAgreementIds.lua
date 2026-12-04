-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:21:44Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local AccountUpgradeParent = AccountUpgrade.Parent

local React = require(AccountUpgradeParent.React)
local Promise = require(AccountUpgradeParent.Promise)
local FetchSignupUserAgreements = require(AccountUpgradeParent.UserAgreements).FetchSignupUserAgreements
local useRoactService = require(AccountUpgradeParent.RobloxAppHooks).useRoactService
local RoactNetworking = require(AccountUpgradeParent.RoactServiceTags).RoactNetworking
local RoactAnalytics = require(AccountUpgradeParent.RoactServiceTags).RoactAnalytics
local var1 = require(AccountUpgrade.Flags.FIntAccountUpgradeAgreementIdsSubmitWaitMs) / 1000

local function toAgreementIds(tbl1)
    if tbl1 == nil then
        return nil
    end
    local tbl2 = {}
    for _, value in tbl1 do
        local id = value.id
        if type(id) == "string" and id ~= "" then
            table.insert(tbl2, id)
        end
    end

    return if #tbl2 == 0 then nil else tbl2
end

local function resolveNil()
    return nil
end

local function useSignupAgreementIds(bool1: boolean): boolean
    local var2 = useRoactService(RoactNetworking)
    local var3 = useRoactService(RoactAnalytics)
    local var4 = React.useRef(nil)

    local var5 = React.useCallback(function()
        if not bool1 then
            return Promise.resolve(nil)
        end
        local current = var4.current or Promise.try(FetchSignupUserAgreements, var2, var3):andThen(toAgreementIds):catch(resolveNil)
        if var4.current == nil then
            var4.current = current
            current:andThen(function(tbl1)
                if tbl1 == nil then
                    var4.current = nil
                end
            end)
        end

        return Promise.new(function(callback)
            current:andThen(callback)
            Promise.delay(var1):andThen(function()
                callback(nil)
            end)
        end)
    end, { bool1, var2, var3 })

    React.useEffect(function()
        if bool1 then
            var5()
        end
    end, { bool1, var5 })

    return var5
end

return useSignupAgreementIds
