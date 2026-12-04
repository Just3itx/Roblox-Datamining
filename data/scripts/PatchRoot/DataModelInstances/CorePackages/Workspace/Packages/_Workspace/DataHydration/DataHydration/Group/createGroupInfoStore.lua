-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:37Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydration = script:FindFirstAncestor("DataHydration")
local DataHydrationParent = DataHydration.Parent
local Promise = require(DataHydrationParent.Promise)
local Signals = require(DataHydrationParent.Signals)
local FFlagEnableGroupSidebarSdui = require(DataHydrationParent.SharedFlags).FFlagEnableGroupSidebarSdui

local createDataCache = require(DataHydration.createDataCache)
local _DataHydrationTypes = require(DataHydration.DataHydrationTypes)
local _GroupInfoStoreTypes = require(script.Parent.GroupInfoStoreTypes)
local createDataResolver = require(DataHydration.createDataResolver)

local function createGroupInfoStore()
    local cache = createDataCache()
    local dataResolver = createDataResolver({
        cache = cache,
        fetchFn = function(_)
            return Promise.resolve({})
        end
    })

    local signal = nil
    local var1 = nil
    if FFlagEnableGroupSidebarSdui then
        signal, var1 = Signals.createSignal(0)
    end

    local function notifyMembershipChanged()
        var1(signal(false) + 1)
    end

    local tbl1 = {
        getGroupInfo = dataResolver.getCachedItem,
        getGroupInfos = dataResolver.getCachedItems,
        updateGroupInfo = cache.updateItem,
        updateGroupInfos = cache.updateItems,
        membershipChangeCount = if FFlagEnableGroupSidebarSdui then signal else nil,
        notifyMembershipChanged = 0,
        clear = 0,
        dispose = 0
    }

    if not FFlagEnableGroupSidebarSdui then
        notifyMembershipChanged = nil
    end

    tbl1.notifyMembershipChanged = notifyMembershipChanged

    tbl1.clear = dataResolver.clear
    tbl1.dispose = dataResolver.dispose
    return tbl1
end

return createGroupInfoStore
