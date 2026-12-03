-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:41:18Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local scriptParentParentParent = scriptParentParent.Parent
local dependencies = require(scriptParentParent.dependencies)

local NetworkingFriends = dependencies.NetworkingFriends
local NetworkingAliases = dependencies.NetworkingAliases
local Promise = dependencies.Promise
local Dash = dependencies.Dash

local EventNames = require(scriptParentParent.Analytics).EventNames
local Analytics = require(scriptParentParent.Analytics).Analytics
local FetchNames = require(scriptParentParent.Analytics.FetchNames)

local RetrievalStatus = require(scriptParentParentParent.UIBlox).App.Loading.Enum.RetrievalStatus

local UserSorts = require(scriptParentParent.Common.UserSorts)

local Timers = require(scriptParentParentParent.SocialLuaAnalytics).Analytics.Timing.Timers

local var1 = dependencies.logger:new("FriendsCarousel/" .. script.Name)

local num1 = 0

return function(tbl1)
    return function(arg1)
        local uid = tostring(arg1:getState().LocalUserId)

        local fireAnalyticsEvent = Analytics({ infoForAllEvents = { uid = uid } }).fireAnalyticsEvent

        local var2 = Timers()
        local var3 = var2.start()

        return arg1:dispatch(NetworkingFriends.GetFriendsFromUserId.API(uid, { userSort = UserSorts.StatusFrequents })):andThen(
            function(arg2)
                local data = arg2.responseBody.data
                local dataLen = data and #data or 0
                num1 = if tbl1 and tbl1.refresh then num1 + 1 else num1
                local var4 = not data and {} or Dash.map(data, function(arg3)
                    return arg3.id
                end)

                local loadingTime = var2.stop(var3)

                fireAnalyticsEvent(
                    EventNames.FriendsEndpointLoadingTime,
                    {
                        status = RetrievalStatus.Done.rawValue(),
                        loadingTime = loadingTime,
                        fetch = FetchNames.OldAllFriends
                    }
                )
                arg1:dispatch(NetworkingAliases.GetTagsFromUserIds.API(var4)):andThen(function()
                    return Promise.resolve()
                end):catch(function(arg3)
                    var1:info(`GetTagsFromUserIds failed: {arg3}`)
                end)

                if fireAnalyticsEvent then
                    fireAnalyticsEvent(EventNames.CarouselLoadedWithUsers, {
                        friendCount = dataLen,
                        recommendationCount = 0,
                        recommendationLimit = true,
                        refreshCount = num1,
                        fetchedRecommendations = false
                    })
                end

                return Promise.resolve(data)
            end
        )
    end
end
