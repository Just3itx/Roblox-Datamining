-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TrustedFriendCandidates = script:FindFirstAncestor("TrustedFriendCandidates")
local TrustedFriendCandidatesParent = TrustedFriendCandidates.Parent

local React = require(TrustedFriendCandidatesParent.React)
local SignalsReact = require(TrustedFriendCandidatesParent.SignalsReact)
local DataHydration = require(TrustedFriendCandidatesParent.DataHydration)
local ProfileInsightsStore = require(TrustedFriendCandidatesParent.DataHydration.ProfileInsights).ProfileInsightsStore
local UserList = require(TrustedFriendCandidatesParent.UserList)
local useLocalization = require(TrustedFriendCandidatesParent.Localization).Hooks.useLocalization
local useGetPresenceByUserId = require(TrustedFriendCandidatesParent.FriendsCommon).Hooks.useGetPresenceByUserId
local ContextualInfoTypes = require(TrustedFriendCandidatesParent.SocialCommon).Enums.ContextualInfoTypes

local EventNames = require(TrustedFriendCandidates.Analytics.EventNames)
local fireAnalyticsEvent = require(TrustedFriendCandidates.Analytics.fireAnalyticsEvent)
local _useFireRowSeenEvent = require(TrustedFriendCandidates.Analytics.useFireRowSeenEvent)
local getCandidateContextText = require(script.Parent.getCandidateContextText)
local readCandidateProfileInsight = require(script.Parent.readCandidateProfileInsight)

local FFlagFriendsLandingRefreshKeepsFilter = require(TrustedFriendCandidatesParent.SharedFlags).FFlagFriendsLandingRefreshKeepsFilter

local DataStatus = DataHydration.DataStatus
local TrustedConnectionStatus = DataHydration.TrustedConnections.TrustedConnectionsEnums.TrustedConnectionStatus
local TrustedConnectionsStore = DataHydration.TrustedConnections.TrustedConnectionsStore
local ButtonTypes = UserList.Enums.ButtonTypes

local tbl1 = { contextualInfo = true }

local function noop() end

local function useTrustedFriendCandidateRowViewModel(tbl2)
    local id = tbl2.entity.id
    local onAddPress = tbl2.onAddPress
    local onAcceptPress = tbl2.onAcceptPress

    local var1 = React.useMemo(function()
        if FFlagFriendsLandingRefreshKeepsFilter then
            return readCandidateProfileInsight(id)
        end
        return ProfileInsightsStore.get().GetProfileInsight(id, { rankingStrategy = "tf_candidates" })
    end, { id })
    local var2 = SignalsReact.useSignalState(var1.data)
    local var3 = SignalsReact.useSignalState(var1.status)

    local var4 = TrustedConnectionsStore.get().getStatus(id)
    local candidateState = SignalsReact.useSignalState(var4.data)
    local var6 = SignalsReact.useSignalState(var4.status)

    local var7 = useGetPresenceByUserId(id)

    local mutualFriendsLen = var2 and var2.mutualFriends and #var2.mutualFriends or 0
    local var8 = useLocalization({
        singularMutualConnection = "Feature.Friends.Label.MutualFriendTitle",
        mutualConnections = {
            "Feature.Friends.Label.MutualFriendsTitle",
            numConnections = mutualFriendsLen
        },
        fromQrCode = "Feature.Friends.Description.FromQrCode",
        fromContacts = "Feature.Friends.Description.FromContacts",
        fromSearch = "Feature.PlayerSearchResults.Label.FromSearch"
    })

    local singularMutualConnection = var8.singularMutualConnection
    local mutualConnections = var8.mutualConnections
    local fromQrCode = var8.fromQrCode
    local fromContacts = var8.fromContacts
    local fromSearch = var8.fromSearch
    local text, contextType = React.useMemo(function()
        return getCandidateContextText(var2, {
            singularMutualConnection = singularMutualConnection,
            mutualConnections = mutualConnections,
            fromQrCode = fromQrCode,
            fromContacts = fromContacts,
            fromSearch = fromSearch
        })
    end, {
        var2,
        singularMutualConnection,
        mutualConnections,
        fromQrCode,
        fromContacts,
        fromSearch
    })

    local contextualInfo = React.useMemo(function(): {text: any}?
        return if text then { text = text } else nil
    end, { text })

    local absolutePosition = tbl2.absolutePosition
    local var12 = React.useMemo(function()
        return {
            targetUserId = id,
            absolutePosition = absolutePosition,
            contextType = contextType,
            friendRequestOriginSource = if contextType == ContextualInfoTypes.FriendRequestOrigin and var2 then var2.friendRequestOriginSource else nil,
            candidateState = candidateState
        }
    end, {
        id,
        absolutePosition,
        var2,
        contextType,
        candidateState
    })

    local bool1 = not (var3 == DataStatus.NotReady) and var6 ~= DataStatus.NotReady
    local onAnalyticsInfo = tbl2.onAnalyticsInfo
    React.useEffect(function()
        onAnalyticsInfo(var12, bool1)
    end, { onAnalyticsInfo, var12, bool1 })

    return {
        primaryCta = React.useMemo(function()
            if candidateState == TrustedConnectionStatus.RequestReceived then
                return {
                    type = ButtonTypes.Accept,
                    onActivated = function()
                        fireAnalyticsEvent(EventNames.AcceptClicked, var12)
                        onAcceptPress(id)
                    end
                }
            end

            if candidateState == TrustedConnectionStatus.RequestSent then
                return {
                    type = ButtonTypes.Pending,
                    isDisabled = true,
                    onActivated = noop
                }
            end

            if candidateState == nil then
                return {
                    type = ButtonTypes.Add,
                    isDisabled = true,
                    isLoading = true,
                    onActivated = noop
                }
            end

            return {
                type = ButtonTypes.Add,
                onActivated = function()
                    fireAnalyticsEvent(EventNames.AddClicked, var12)
                    onAddPress(id, function()
                        TrustedConnectionsStore.get().refetchStatus(id)
                    end)
                end
            }
        end, {
            id,
            candidateState,
            onAddPress,
            onAcceptPress,
            var12
        }),
        contextualInfo = contextualInfo,
        loadingState = if var3 == DataStatus.NotReady then tbl1 else nil,
        presence = if var7 then var7.userPresenceType else nil
    }
end

return useTrustedFriendCandidateRowViewModel
