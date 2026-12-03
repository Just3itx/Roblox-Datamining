-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:37Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local React = require(MomentsParent.React)
local Signals = require(MomentsParent.Signals)
local SignalsReact = require(MomentsParent.SignalsReact)
local MomentsCommon = require(MomentsParent.MomentsCommon)

local useSignalState = SignalsReact.useSignalState

local _FeedTypes = require(script.Parent.FeedTypes)
local immersiveChromeMachine = require(script.Parent.immersiveChromeMachine)
local GetImmersiveChromeStore = require(Moments.Stores.GetImmersiveChromeStore)
local _navBarChromeAdapter = require(Moments.Utils.navBarChromeAdapter)
local GetFIntMomentsImmersiveHideAfterAdvances = require(Moments.Flags.GetFIntMomentsImmersiveHideAfterAdvances)
local GetFIntMomentsImmersiveShownDwellMs = require(Moments.Flags.GetFIntMomentsImmersiveShownDwellMs)
local GetFIntMomentsImmersiveHiddenCooldownMs = require(Moments.Flags.GetFIntMomentsImmersiveHiddenCooldownMs)
local GetFFlagMomentsPersistHeaderOnProfilePeek = require(Moments.Flags.GetFFlagMomentsPersistHeaderOnProfilePeek)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)

local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent

local function defaultFireEvent(bool1: boolean, trigger, num1: number)
    local var1 = if bool1 then EventNames.MomentsChromeRestored else EventNames.MomentsChromeAutoHidden
    fireAnalyticsEvent(var1, { trigger = trigger, index = tostring(num1) })
end

local function useImmersiveChrome(tbl1)
    local pager = tbl1.pager
    local active = tbl1.active
    local getActiveIsPlaying = tbl1.getActiveIsPlaying
    local getIsScrolling = tbl1.getIsScrolling
    local inputAllowed = tbl1.inputAllowed
    local reducedMotion = tbl1.reducedMotion
    local bool1 = tbl1.coveringOverlay == true
    local navBarChrome = if FFlagMomentsHideNavBarOnScroll then tbl1.navBarChrome else nil
    local getDragTravel = if FFlagMomentsHideNavBarOnScroll then tbl1.getDragTravel else nil

    local var1 = React.useMemo(function()
        return tbl1.store or GetImmersiveChromeStore(false)
    end, {})

    local current = tbl1.featureEnabledOverride == nil or tbl1.featureEnabledOverride

    local var3 = React.useRef(1)
    local var4 = React.useRef(current)
    var4.current = current
    local var5 = React.useRef(tbl1.fireEvent or defaultFireEvent)
    var5.current = tbl1.fireEvent or defaultFireEvent

    local var6 = nil
    local var7 = nil
    if FFlagMomentsHideNavBarOnScroll then
        var6 = React.useRef(navBarChrome)

        var7 = React.useRef(false)
    end
    if var6 ~= nil then
        var6.current = navBarChrome
    end

    local var8 = React.useMemo(function()
        local var8 = tbl1.config
            or {
                hideAfterAdvances = tbl1.hideAfterAdvances or GetFIntMomentsImmersiveHideAfterAdvances(),
                shownDwellMs = GetFIntMomentsImmersiveShownDwellMs(),
                hiddenCooldownMs = GetFIntMomentsImmersiveHiddenCooldownMs()
            }
        if navBarChrome ~= nil then
            var8 = table.clone(var8)
            var8.hideAwayFromPausedItem = true
        end
        local now = tbl1.now or function(): number
            return os.clock() * 1000
        end
        return immersiveChromeMachine(var8, {
            now = now,
            setChromeVisible = function(bool2: boolean, arg1)
                var1.setChromeVisible(bool2)
                local current = if var6 == nil then nil else var6.current

                if current ~= nil and (bool2 or arg1 ~= "force") then
                    current.setVisible(bool2)
                end
                if var4.current then
                    var5.current(bool2, arg1, var3.current)
                end
            end
        })
    end, {})

    React.useEffect(function()
        return (Signals.createEffect(function(arg1)
            local count = pager.getCount(arg1)
            local currentIndex = pager.getCurrentIndex(arg1)
            local activeIsPlaying = getActiveIsPlaying(arg1)
            local isScrolling = getIsScrolling(arg1)
            var3.current = currentIndex

            var8.setCount(count)
            var8.onActiveUpdate(currentIndex, activeIsPlaying, isScrolling)

            if var7 == nil or not var7.current or isScrolling then
                return
            end

            var7.current = false
            local current = if var6 == nil then nil else var6.current

            if current ~= nil and var8.isVisible() then
                current.setVisible(true)
            end
        end))
    end, {
        pager,
        getActiveIsPlaying,
        getIsScrolling,
        var8
    })

    local var9 = useSignalState(var1.getOverlayCovering)

    local fFlagMomentsPersistHeaderOnProfilePeek = GetFFlagMomentsPersistHeaderOnProfilePeek()
    local var10 = if fFlagMomentsPersistHeaderOnProfilePeek then bool1 else var9 or bool1
    local var11 = React.useRef(false)

    React.useEffect(function()
        if fFlagMomentsPersistHeaderOnProfilePeek then
            if var9 and not active then
                var11.current = true
            elseif active then
                var11.current = false
            end
        end

        local bool2 = not active and not (fFlagMomentsPersistHeaderOnProfilePeek and var11.current)

        local var12 = bool2 or navBarChrome == nil and (not inputAllowed or reducedMotion) or not current
        local setForceShow = var8.setForceShow
        var12 = var12 and not (var9 or bool1)
        setForceShow(var12)
        var8.setForceHide(var10)
    end, {
        active,
        inputAllowed,
        reducedMotion,
        current,
        var9,
        bool1,
        var10,
        fFlagMomentsPersistHeaderOnProfilePeek,
        navBarChrome,
        var8
    })

    React.useEffect(function()
        var1.setRevealHandler(var8.reveal)
        return function()
            var1.setRevealHandler(nil)
        end
    end, { var1, var8 })

    React.useEffect(function()
        return function()
            var1.setChromeVisible(true)
        end
    end, { var1 })

    if not FFlagMomentsHideNavBarOnScroll then
        return
    end

    React.useEffect(function()
        if navBarChrome == nil or getDragTravel == nil then
            return nil
        end
        local bool2 = false
        local bool3 = false
        local y = 0
        return Signals.createEffect(function(arg1)
            local dragTravel = getDragTravel(arg1)
            if dragTravel == Vector2.zero then
                bool2 = false
                bool3 = false
                return
            end

            if not bool2 then
                local num1 = math.abs(dragTravel.X)
                local num2 = math.abs(dragTravel.Y)
                if num1 <= 10 and num2 <= 10 then
                    return
                end
                bool2 = true
                bool3 = dragTravel.Y < 0 and num1 < num2 and var8.willHideOnNextAdvance()
                y = dragTravel.Y
            elseif bool3 then
                local var12 = dragTravel.Y - y
                y = dragTravel.Y
                if var12 ~= 0 then
                    if var7 ~= nil then
                        var7.current = true
                    end
                    navBarChrome.followDrag(var12)
                end
            end
        end)
    end, { navBarChrome, getDragTravel, var8 })

    local var12 = React.useRef(active)

    React.useEffect(function()
        local current = var12.current
        var12.current = active
        if navBarChrome ~= nil and active and not current then
            var8.reveal()
        end
    end, { active, navBarChrome, var8 })

    React.useEffect(function(): (() -> ())?
        return if navBarChrome == nil then nil else function()
            navBarChrome.dispose()
        end
    end, { navBarChrome })
end

return useImmersiveChrome
