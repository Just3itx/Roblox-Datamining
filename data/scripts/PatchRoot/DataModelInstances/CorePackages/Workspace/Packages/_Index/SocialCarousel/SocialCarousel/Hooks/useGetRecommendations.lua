-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:41:43Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialCarouselParent = script:FindFirstAncestor("SocialCarousel").Parent
local React = require(SocialCarouselParent.React)
local Cryo = require(SocialCarouselParent.Cryo)
local DataHydration = require(SocialCarouselParent.DataHydration)
local Signals = require(SocialCarouselParent.Signals)
local SignalsReact = require(SocialCarouselParent.SignalsReact)

local FriendsRecommendations = require(SocialCarouselParent.DataHydration.FriendsRecommendations)
local FriendsRecommendationsStore = FriendsRecommendations.FriendsRecommendationsStore
local DataSource = FriendsRecommendations.Enums.DataSource

local var1 = DataHydration.Friends.FriendsStore.get()
local tbl1 = { skipFetch = true }

return function(_: string)
    local var2 = React.useMemo(function()
        return Signals.createComputed(function(arg1)
            local var2 = FriendsRecommendationsStore.get().getFriendsRecommendations(DataSource.HomepageFriendsCarousel, tbl1).data(arg1)
            local data = var2 and var2.data or {}

            return Cryo.List.map(data, function(arg2)
                local id = arg2.id
                local friendshipStatus = var1.GetFriendshipStatus(id, tbl1)
                local var3 = if friendshipStatus then friendshipStatus.data(arg1) else nil
                return {
                    id = id,
                    mutualFriendsCount = arg2.contextProps.mutualFriendsCount,
                    contextType = arg2.contextProps.contextType,
                    rank = arg2.rank,
                    hasIncomingFriendRequest = arg2.hasIncomingFriendRequest,
                    isFriendWithUser = if var3 then var3 == Enum.FriendStatus.Friend else false,
                    hasPendingFriendRequest = if var3 then var3 == Enum.FriendStatus.FriendRequestSent else false,
                    canSendFriendRequest = not var3 or var3 == Enum.FriendStatus.NotFriend
                }
            end)
        end)
    end, {})

    return SignalsReact.useSignalState(var2) or {}
end
