-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:41:42Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local SocialCarouselParent = SocialCarousel.Parent

local React = require(SocialCarouselParent.React)
local DataHydration = require(SocialCarouselParent.DataHydration)
local _FriendsRequests = require(SocialCarouselParent.DataHydration.FriendsRequests)

local useCarouselVisibility = require(SocialCarousel.Hooks.useCarouselVisibility)
local useFriendRequestPollTrigger = require(SocialCarousel.Hooks.useFriendRequestPollTrigger)
local var1 = if require(SocialCarouselParent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers then DataHydration.Presence.PresenceStore.get() else nil

local function useFriendRequestPresencePolling(current, arg1, arg2, tbl1)
    local var2 = useCarouselVisibility(#current > 0, tbl1)

    local var3 = React.useRef(current)
    var3.current = current
    local var4 = React.useCallback(function()
        for _, value in var3.current do
            var1.RefreshPresenceByUserId(tostring(value.id))
        end
    end, {})

    useFriendRequestPollTrigger(var2, var4, arg1, arg2)
end

return useFriendRequestPresencePolling
