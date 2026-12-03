-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:16Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local React = require(MomentsParent.React)
local _Signals = require(MomentsParent.Signals)
local Foundation = require(MomentsParent.Foundation)
local MomentsCommon = require(MomentsParent.MomentsCommon)

local _FeedTypes = require(script.Parent.FeedTypes)
local useImmersiveChrome = require(script.Parent.useImmersiveChrome)
local navBarChromeAdapter = require(Moments.Utils.navBarChromeAdapter)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local usePreferredInput = require(Moments.Hooks.usePreferredInput)
local _VerticalPager = require(Moments.Components.VerticalPager)

local MediaPreloadProvider = MomentsCommon.Media.MediaPreloadProvider
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local FormFactor = MomentsCommon.Enums.FormFactor
local usePreferences = Foundation.Hooks.usePreferences

local function ImmersiveChromeController(tbl1)
    local pager = tbl1.pager
    local var1 = MediaPreloadProvider.useMediaControllerProvider()
    local var2 = usePreferredInput()
    local var3 = useFormFactor()
    local reducedMotion = usePreferences().reducedMotion
    local inputAllowed = var2 == Enum.PreferredInput.Touch and var3 == FormFactor.MobilePortrait

    local getActiveIsPlaying = React.useMemo(function()
        return function(arg1)
            if var1 == nil then
                return true
            end
            local currentItem = pager.getCurrentItem(arg1)
            if currentItem == nil or currentItem.kind ~= "moment" then
                return true
            end
            local momentId = currentItem.moment.momentId
            local var4 = var1.getControllerMap(arg1)[momentId]
            return var4 == nil or var4.getState(arg1).isPlaying
        end
    end, { pager, var1 })

    local getIsScrolling = React.useMemo(function()
        return function(arg1): boolean
            local current = tbl1.controllerRef.current
            return not (current == nil) and current.getScrollState(arg1) ~= "Idle"
        end
    end, { tbl1.controllerRef })

    local hideAppNavBarAfterSwipes = tbl1.hideAppNavBarAfterSwipes
    local var6, var7

    if FFlagMomentsHideNavBarOnScroll then
        var6 = React.useMemo(function()
            return function(arg1)
                local current = tbl1.controllerRef.current
                local getDragTravel = if current == nil then nil else current.getDragTravel

                if getDragTravel == nil then
                    return Vector2.zero
                end
                return getDragTravel(arg1)
            end
        end, { tbl1.controllerRef })

        var7 = React.useMemo(function()
            if hideAppNavBarAfterSwipes ~= nil then
                return (navBarChromeAdapter())
            end

            return nil
        end, { hideAppNavBarAfterSwipes ~= nil })
    else
        var7 = nil
        var6 = nil
    end

    local var8 = useImmersiveChrome
    local tbl2 = {
        pager = pager,
        active = tbl1.active,
        getActiveIsPlaying = getActiveIsPlaying,
        getIsScrolling = getIsScrolling,
        inputAllowed = inputAllowed,
        reducedMotion = reducedMotion,
        coveringOverlay = tbl1.coveringOverlay,
        navBarChrome = var7,
        getDragTravel = 0,
        hideAfterAdvances = 0
    }

    if var7 == nil then
        var6 = nil
    end

    tbl2.getDragTravel = var6
    tbl2.hideAfterAdvances = if var7 == nil or hideAppNavBarAfterSwipes == nil then nil else not (hideAppNavBarAfterSwipes > 0) and math.huge or hideAppNavBarAfterSwipes
    var8(tbl2)

    return nil
end

return ImmersiveChromeController
