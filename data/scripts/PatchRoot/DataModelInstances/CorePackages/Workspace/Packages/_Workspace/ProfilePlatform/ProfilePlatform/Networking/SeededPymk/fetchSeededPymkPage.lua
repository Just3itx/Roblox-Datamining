-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:11:25Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatformParent = script:FindFirstAncestor("ProfilePlatform").Parent

local SduiSharedUtilities = require(ProfilePlatformParent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local FriendRecommendations = require(ProfilePlatformParent.DataHydration.FriendsRecommendations).FriendRecommendations
local UrlBuilder = require(ProfilePlatformParent.UrlBuilder).UrlBuilder
local Url = require(ProfilePlatformParent.Http).Url

local getSeededPymkConfigKey = require(script.Parent.getSeededPymkConfigKey)

local urlBuilder = UrlBuilder.new({
    base = Url.APIS_URL,
    path = "friend-recommendations/v1/seeded-recommendations",
    query = { seedUserId = "{seedUserId}" }
})

local function fetchSeededPymkPage(str1: string, seedUserId: string, surfaceKey: string)
    local configKey = getSeededPymkConfigKey(str1, seedUserId)

    local seededRecommendationsPage = require(ProfilePlatformParent.ServiceContractsProto).apppageplatform.friendrecommendations.seeded_recommendations_page

    local loadTimer = SduiLoadTimer.createLoadTimer("SeededPymk")

    return getSduiApiStore().fetchIfNeeded({
        responseType = SduiResponseType.ProtobufJson,
        url = urlBuilder({ seedUserId = seedUserId }),
        surfaceKey = surfaceKey,
        configKey = configKey,
        loadTimer = loadTimer,
        apiProto = seededRecommendationsPage.SeededRecommendationsResponse,
        allowNoConfigsBuilt = true,
        clearOnEmptyResponse = true,
        replaceOnFetch = true,
        onSuccess = function(_, tbl1)
            local store = FriendRecommendations.getStore(configKey)
            local hydrationData = if tbl1 then tbl1.hydration_data else nil
            local friendRecommendation = if hydrationData then hydrationData.friend_recommendation else nil
            store.replaceFriendRecommendations(
                not friendRecommendation and {} or FriendRecommendations.mapFromProto(friendRecommendation)
            )
            loadTimer.logRefreshComplete()
        end
    })
end

return fetchSeededPymkPage
