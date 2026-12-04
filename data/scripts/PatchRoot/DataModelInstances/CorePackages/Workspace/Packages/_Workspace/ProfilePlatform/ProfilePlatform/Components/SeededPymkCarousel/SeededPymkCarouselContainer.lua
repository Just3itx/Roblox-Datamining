-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:01:58Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local ProfilePlatformParent = ProfilePlatform.Parent

local React = require(ProfilePlatformParent.React)
local AppPage = require(ProfilePlatformParent.RobloxAppEnums).AppPage
local Contexts = require(ProfilePlatformParent.SocialLuaAnalytics).Analytics.Enums.Contexts

local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useProfileScrollContext = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local SeededPymkCarousel = require(script.Parent.SeededPymkCarousel)

local analyticsSurface = {
    context = Contexts.PlayerProfile,
    source = "ProfilePYMKCarousel"
}

return React.memo(function(tbl2) -- name: SeededPymkCarouselContainer
    local var1 = useProfileWrapperContext()
    local var2 = useProfileAnalyticsContext()
    local var3 = useProfileScrollContext()
    local profileSessionId = var1.profileSessionId

    if profileSessionId == nil then
        return nil
    end

    return React.createElement(SeededPymkCarousel, {
        profileSessionId = profileSessionId,
        seedUserId = var1.profileId,
        appPage = AppPage.ProfilePlatform,
        analyticsSurface = analyticsSurface,
        onRecommendationsShown = var3.requestFullView,
        scrollViewPositionChangedSignal = var2.scrollViewPositionChangedSignal,
        layoutOrder = tbl2.layoutOrder
    })
end)
