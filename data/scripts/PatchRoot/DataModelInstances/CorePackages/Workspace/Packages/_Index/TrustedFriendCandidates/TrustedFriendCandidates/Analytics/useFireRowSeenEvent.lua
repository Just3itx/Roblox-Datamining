-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:13Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TrustedFriendCandidatesParent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local React = require(TrustedFriendCandidatesParent.React)

local EventNames = require(script.Parent.EventNames)
local fireAnalyticsEvent = require(script.Parent.fireAnalyticsEvent)

local function fireRowSeenEvent(tbl1)
    if #tbl1 == 0 then
        return
    end

    local str1 = ""
    local str2 = ""
    local str3 = ""
    local str4 = ""
    local str5 = ""

    for _, value in tbl1 do
        str1 ..= value.targetUserId .. ","
        str2 ..= value.absolutePosition .. ","
        str3 ..= (value.contextType or "") .. ","
        str4 ..= (value.friendRequestOriginSource or "") .. ","
        str5 ..= (value.candidateState or "") .. ","
    end

    fireAnalyticsEvent(EventNames.RowSeen, {
        targetUserId = str1,
        absolutePosition = str2,
        contextType = str3,
        friendRequestOriginSource = str4,
        candidateState = str5
    })
end

local function useFireRowSeenEvent()
    local var1 = React.useRef({})

    local var2 = React.useRef({})

    return {
        onRowAnalyticsInfo = React.useCallback(function(info, isReady: boolean)
            var1.current[info.absolutePosition] = { info = info, isReady = isReady }
            if isReady and var2.current[info.targetUserId] == false then
                var2.current[info.targetUserId] = true
                fireRowSeenEvent({ info })
            end
        end, {}),
        sendImpressions = React.useCallback(function(tbl1)
            local tbl2 = {}
            for _, value in tbl1 do
                local var3 = var1.current[value]
                if not var3 or var2.current[var3.info.targetUserId] ~= nil then
                    continue
                end

                var2.current[var3.info.targetUserId] = var3.isReady
                if var3.isReady then
                    table.insert(tbl2, var3.info)
                end
            end

            fireRowSeenEvent(tbl2)
        end, {})
    }
end

return useFireRowSeenEvent
