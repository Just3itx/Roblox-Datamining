-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:24Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TrustedFriendCandidates = script:FindFirstAncestor("TrustedFriendCandidates")
local TrustedFriendCandidatesParent = TrustedFriendCandidates.Parent
local AppCommonLib = require(TrustedFriendCandidatesParent.AppCommonLib)
local React = require(TrustedFriendCandidatesParent.React)
local SignalsReact = require(TrustedFriendCandidatesParent.SignalsReact)
local DataHydration = require(TrustedFriendCandidatesParent.DataHydration)
local UserList = require(TrustedFriendCandidatesParent.UserList)
local useLocalization = require(TrustedFriendCandidatesParent.Localization).Hooks.useLocalization

local EventNames = require(TrustedFriendCandidates.Analytics.EventNames)
local TrustedFriendCandidateRow = require(TrustedFriendCandidates.Components.TrustedFriendCandidateRow)
local readCandidateProfileInsight = require(TrustedFriendCandidates.Components.TrustedFriendCandidateRow.readCandidateProfileInsight)
local fireAnalyticsEvent = require(TrustedFriendCandidates.Analytics.fireAnalyticsEvent)
local useFireRowSeenEvent = require(TrustedFriendCandidates.Analytics.useFireRowSeenEvent)
local _TrustedFriendCandidatesSectionView = require(script.Parent.TrustedFriendCandidatesSectionView)

local TrustedConnectionsStore = DataHydration.TrustedConnections.TrustedConnectionsStore

local FFlagFriendsLandingRefreshKeepsFilter = require(TrustedFriendCandidatesParent.SharedFlags).FFlagFriendsLandingRefreshKeepsFilter

local User = UserList.Enums.EntityType.User

local function useTrustedFriendCandidatesSectionViewModel(tbl1)
    local var1 = React.useMemo(function()
        return TrustedConnectionsStore.get().getTrustedFriendCandidates({ forceFetch = true })
    end, {})
    local var2 = SignalsReact.useSignalState(var1.data)

    local var3 = useLocalization({ title = "Feature.Friends.Title.AddMoreTrustedFriends" })

    local entities = React.useMemo(function()
        local result = {}
        if var2 then
            for _, value in var2.candidates do
                table.insert(result, { id = value.id, type = User })
            end
        end
        return result
    end, { var2 })

    local hasMore = if var2 then var2.hasMore else false
    local containerRef = React.useRef(nil)

    local var6 = React.useRef(AppCommonLib.Signal.new())
    local onLayoutChanged = React.useCallback(function()
        var6.current:fire()
    end, {})

    local dataUpdatedTimestamp = React.useMemo(function(): number
        return os.clock()
    end, { entities })

    local var9 = useFireRowSeenEvent()
    local onRowAnalyticsInfo = var9.onRowAnalyticsInfo
    local sendImpressions = var9.sendImpressions

    local var10 = React.useRef(false)
    local var4 = React.useCallback(function(tbl2)
        if not var10.current then
            var10.current = true
            fireAnalyticsEvent(EventNames.SectionSeen)
        end
        sendImpressions(tbl2)
    end, { sendImpressions })

    local refreshSignal = tbl1.refreshSignal
    local useEffect = React.useEffect

    local function func1()
        if not refreshSignal then
            return
        end

        local connection = refreshSignal:connect(FFlagFriendsLandingRefreshKeepsFilter and function()
            TrustedConnectionsStore.get().refetchTrustedFriendCandidates()

            for _, value in entities do
                readCandidateProfileInsight(value.id)
            end
        end or TrustedConnectionsStore.get().refetchTrustedFriendCandidates)
        return function()
            connection:disconnect()
        end
    end

    local var12 = if FFlagFriendsLandingRefreshKeepsFilter then entities else nil
    useEffect(func1, { refreshSignal, var12 })

    local onAddPress = tbl1.onAddPress
    local onAcceptPress = tbl1.onAcceptPress
    local renderRow = React.useCallback(function(createRow, entity, absolutePosition: number)
        return React.createElement(TrustedFriendCandidateRow, {
            createRow = createRow,
            entity = entity,
            absolutePosition = absolutePosition,
            impressionsTag = "TRUSTED_FRIEND_CANDIDATES_ROW_IMPRESSIONS",
            onAnalyticsInfo = onRowAnalyticsInfo,
            onAddPress = onAddPress,
            onAcceptPress = onAcceptPress
        })
    end, { onAddPress, onAcceptPress, onRowAnalyticsInfo })

    return {
        isVisible = #entities > 0,
        title = var3.title,
        entities = entities,
        hasMore = hasMore,
        onLoadMore = TrustedConnectionsStore.get().loadMoreTrustedFriendCandidates,
        renderRow = renderRow,
        onRowSelected = tbl1.onRowSelected,
        layoutOrder = tbl1.layoutOrder,
        containerRef = containerRef,
        onLayoutChanged = onLayoutChanged,
        impressions = {
            pageContext = tbl1.pageContext,
            dataUpdatedTimestamp = dataUpdatedTimestamp,
            impressionsTag = "TRUSTED_FRIEND_CANDIDATES_ROW_IMPRESSIONS",
            sendImpressions = var4,
            scrollViewPositionChangedSignal = var6.current
        }
    }
end

return useTrustedFriendCandidatesSectionViewModel
