-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:01:50Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent
local scriptParentParent = scriptParent.Parent

local DataHydration = require(scriptParentParent.DataHydration)
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver

local getSchoolInviteCandidates = require(scriptParent.getSchoolInviteCandidates)
local _Types = require(scriptParent.Types)

local function createInviteCandidatesStore()
    local cache = createDataCache()
    local dataResolver = createDataResolver({
        cache = cache,
        supportsMultiGet = false,
        replaceItems = true,
        fetchFn = function(_: string, _)
            return getSchoolInviteCandidates()
        end,
        queueProcessDelaySec = 0
    })

    return {
        getInviteCandidates = function(str1: string)
            return dataResolver.getAndFetchItem(str1)
        end,
        clear = dataResolver.clear,
        dispose = dataResolver.dispose
    }
end

return createInviteCandidatesStore
