-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:38Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent
local DataHydration = require(GroupsParent.DataHydration)
local SduiSharedUtilities = require(GroupsParent.SduiSharedUtilities)

local tbl1 = ({})
local getRefreshCount, var2 = require(GroupsParent.Signals).createSignal(0)
local tbl2 = ({})

local function readCount() -- Luacid: Inlined by compiler; 2 call sites recovered
    return DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
end

return {
    isOutdated = function(str1: string): boolean
        local var3 = tbl1[str1]
        return not (var3 == nil) and var3 ~= readCount()
    end,
    countForRequest = function(str1: string)
        if SduiSharedUtilities.getSduiApiStore().isInFlight(str1) then
            return nil
        end

        return (readCount())
    end,
    markFetched = function(str1: string, num1: number?)
        if num1 ~= nil then
            tbl1[str1] = num1
        end
    end,
    getRefreshCount = getRefreshCount,
    markRefreshed = function()
        var2(getRefreshCount(false) + 1)
    end,
    missedRefresh = function(str1: string): boolean
        local var3 = tbl2[str1]
        return not (var3 == nil) and var3 ~= getRefreshCount(false)
    end,
    countForLoad = function(str1: string)
        if tbl2[str1] == nil then
            tbl2[str1] = -1
        end
        if SduiSharedUtilities.getSduiApiStore().isInFlight(str1) then
            return nil
        end

        return (getRefreshCount(false))
    end,
    markLoaded = function(str1: string, num1: number?)
        if num1 ~= nil then
            tbl2[str1] = num1
        end
    end,
    resetForTests = function()
        table.clear(tbl1)
        table.clear(tbl2)
        var2(0)
    end
}
