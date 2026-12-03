-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local Foundation = require(MomentsParent.Foundation)
local React = require(MomentsParent.React)

local useFeed = require(Moments.Components.Feed.FeedContext).useFeed
local MomentOverlayInsetContext = require(Moments.Components.Feed.Items.Moment.MomentOverlayInsetContext)
local MomentUnavailableView = require(script.Parent.MomentUnavailableView)
local useIsPagerItemActive = require(Moments.Components.VerticalPager).useIsPagerItemActive
local FFlagMomentsFeedAboveNavBar = require(Moments.Flags.FFlagMomentsFeedAboveNavBar)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)

local usePreferences = Foundation.Hooks.usePreferences

local function MomentUnavailableItem(tbl1)
    local var1 = useFeed()
    local reducedMotion = usePreferences().reducedMotion
    local var2 = MomentOverlayInsetContext.useMomentOverlayInset()
    local bottomInsetRatio = if FFlagMomentsHideNavBarOnScroll then MomentOverlayInsetContext.useMomentOverlayInsetRatio() else nil
    local var4 = if FFlagMomentsFeedAboveNavBar then 0 else var2

    if bottomInsetRatio ~= nil then
        var4 = var2
    end

    local var5 = useIsPagerItemActive()

    local scrollToNext = var1.scrollToNext
    local onNext = React.useCallback(function()
        if scrollToNext ~= nil then
            scrollToNext()
        end
    end, { scrollToNext })

    return React.createElement(MomentUnavailableView, {
        LayoutOrder = tbl1.LayoutOrder,
        isModerated = tbl1.isModerated,
        onNext = onNext,
        animate = var1.isActiveFeed and var1.isPlaybackActive and var5 and not reducedMotion,
        bottomInset = var4,
        bottomInsetRatio = bottomInsetRatio
    })
end

return MomentUnavailableItem
