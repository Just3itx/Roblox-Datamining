-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:52:06Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local Localization = require(MomentsParent.Localization)
local MomentsCommon = require(MomentsParent.MomentsCommon)
local MomentsTypes = require(MomentsParent.MomentsTypes)
local Promise = require(MomentsParent.Promise)
local React = require(MomentsParent.React)
local Signals = require(MomentsParent.Signals)
local SignalsReact = require(MomentsParent.SignalsReact)
local UserProfile = require(MomentsParent.DataHydration.UserProfile)

local makeEngagementToastEventFields = require(Moments.Analytics.makeEngagementToastEventFields)
local GetNextToastCoordinator = require(Moments.Engagement.GetNextToastCoordinator)
local GetToastStore = require(Moments.Stores.GetToastStore)
local fetchMomentsByIds = require(Moments.Stores.GetMomentsStore.fetchMomentsByIds)
local openEngagementToastTarget = require(Moments.Engagement.openEngagementToastTarget)
local selectEngagementToastCopy = require(Moments.Engagement.selectEngagementToastCopy)
local shouldShowMomentInFeed = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)

local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local EventNames = MomentsCommon.Analytics.EventNames
local abbreviateCount = Localization.abbreviateCount
local useSignalState = SignalsReact.useSignalState

local FFlagMomentsEngagementDigestToast = require(Moments.Flags.FFlagMomentsEngagementDigestToast)
local FFlagMomentsEngagementToastAnalytics = require(Moments.Flags.FFlagMomentsEngagementToastAnalytics)

local tbl1 = { "comments", "reactionMilestone", "likes" }
if FFlagMomentsEngagementDigestToast then
    table.insert(tbl1, "rollup")
end

local signal = Signals.createSignal(nil)

local tbl2 = ({})

local var1 = nil

local function formatCount(num1: number)
    return abbreviateCount(num1, LocalizationService.RobloxLocaleId)
end

local function formatOrEmpty(tbl3, str1: string?, args): string -- Luacid: Inlined by compiler; 2 call sites recovered
    if tbl3 == nil or str1 == nil then
        return ""
    end
    local success, result = pcall(tbl3.Format, tbl3, str1, args)
    return if success and type(result) == "string" then result else ""
end

local function defaultSchedule(num1: number, func1: (...any) -> (...any))
    local var2 = task.delay(num1, func1)
    return function()
        pcall(task.cancel, var2)
    end
end

local function useWaitTimedOut<T>(arg1: T, func1: (...any) -> (...any)): boolean
    local var2, var3 = React.useState(nil)
    React.useEffect(function()
        if arg1 == nil then
            return nil
        end
        return func1(2, function()
            var3(arg1)
        end)
    end, { arg1, func1 })
    return not (arg1 == nil) and var2 == arg1
end

local function useActorName(arg1)
    local actorUserId = if arg1 == nil or arg1.kind ~= "comments" then nil else arg1.actorUserIds[1]

    local var2 = React.useMemo(function()
        if actorUserId == nil then
            return signal
        end
        return UserProfile.getAndFetchUserNamesByUserIds({ tostring(actorUserId) })
    end, { actorUserId })
    local var3 = useSignalState(var2)

    if actorUserId == nil then
        return nil, true
    end

    local var4 = if var3 == nil then nil else var3.namesByUserId[tostring(actorUserId)]
    local combinedName = if var4 == nil then nil else var4.combinedName
    return combinedName, combinedName ~= nil or not (var3 == nil) and var3.status ~= "NotReady"
end

local function useMomentThumbnail(arg1)
    local feedItemId = if arg1 == nil then nil else arg1.feedItemId
    local var2, var3 = React.useState(nil)
    React.useEffect(function()
        if feedItemId == nil then
            return nil
        end
        local thumbnail = tbl2[feedItemId]
        if thumbnail ~= nil then
            var3({ feedItemId = feedItemId, thumbnail = thumbnail })
            return nil
        end
        local bool1 = true
        Promise.try(fetchMomentsByIds, { feedItemId }, ShareLinkTargetIdType.FeedItemId):andThen(function(arg2)
            for _, moment in arg2.moments do
                if moment.momentId ~= feedItemId and moment.recommendationMetadata.feedItemId ~= feedItemId then
                    continue
                end
                if not shouldShowMomentInFeed(moment) then
                    return nil
                elseif moment.metadata.captureType == Enum.CaptureType.Screenshot and moment.assetId > 0 then
                    local str1 = `rbxthumb://type=Asset&id={moment.assetId}&w=150&h=150`

                    local assetAccessContext = moment.metadata.assetAccessContext
                    if assetAccessContext ~= nil and assetAccessContext ~= "" then
                        return `{str1}&accessContext={HttpService:UrlEncode(assetAccessContext)}`
                    end
                    return str1
                else
                    local universeId = moment.metadata.universeId
                    if universeId ~= nil and universeId > 0 then
                        return `rbxthumb://type=GameIcon&id={universeId}&w=150&h=150`
                    end
                    return nil
                end
            end
            return nil
        end):catch(function()
            return nil
        end):andThen(function(str1: string?)
            if str1 ~= nil then
                tbl2[feedItemId] = str1
            end
            if bool1 then
                var3({ feedItemId = feedItemId, thumbnail = str1 })
            end
        end)
        return function()
            bool1 = false
        end
    end, { feedItemId })

    if feedItemId == nil then
        return nil, true
    elseif var2 ~= nil and var2.feedItemId == feedItemId then
        return var2.thumbnail, true
    end
    return nil, false
end

local function watchEntry(id: number, callback: (...any) -> (...any)) -- Luacid: Inlined by compiler; 1 call site recovered
    local toastStore = GetToastStore(false)
    local bool1 = false
    return Signals.createEffect(function(arg1)
        for _, value in toastStore.getToasts(arg1) do
            if value.id == id then
                return
            end
        end
        if not bool1 then
            bool1 = true
            callback()
        end
    end)
end

local function EngagementToastPresenter(tbl3)
    local nextToastCoordinator = GetNextToastCoordinator(false)

    React.useEffect(function()
        return nextToastCoordinator.registerKinds(tbl1)
    end, { nextToastCoordinator })

    local toast = useSignalState(nextToastCoordinator.getCurrentToast)
    local var3, bool1 = useActorName(toast)
    local thumbnail, bool2 = useMomentThumbnail(toast)
    local bool3 = useWaitTimedOut(toast, tbl3.schedule or defaultSchedule) or bool1 and bool2

    local var5 = React.useContext(Localization.LocalizationRoactContext)

    React.useEffect(function()
        if toast == nil or not bool3 or var1 ~= nil and var1.toast == toast then
            return
        end
        local var6 = selectEngagementToastCopy(toast, var3, formatCount)
        local title = if var6 == nil then "" else formatOrEmpty(var5, var6.titleKey, var6.args)
        local text = if var6 == nil then "" else formatOrEmpty(var5, var6.textKey, var6.args)
        if title == "" or text == "" then
            nextToastCoordinator.toastClosed()
            return
        end

        local toastStore = GetToastStore(false)
        local engagementToastEventFields = if FFlagMomentsEngagementToastAnalytics then makeEngagementToastEventFields(toast, nextToastCoordinator.getCurrentToastTrigger()) else nil
        local str3 = nil
        local var7 = nil
        local triggerToast = toastStore.triggerToast
        local tbl4 = {
            title = title,
            text = text,
            thumbnail = thumbnail,
            placement = "belowHeader",
            duration = 7,
            actions = 0
        }

        local tbl5 = { text = 0, onActivated = 0 }
        local var8 = var5
        local var9

        if var8 == nil then
            var9 = ""
        else
            local success, result = pcall(var8.Format, var8, "CommonUI.Messages.Action.Dismiss", nil)
            var9 = if success then if type(result) ~= "string" then "" else result else ""
        end

        tbl5.text = var9
        function tbl5.onActivated()
            if FFlagMomentsEngagementToastAnalytics then
                str3 = "button"
            end
            toastStore.dismissToast(var7)
        end

        local tbl6 = { text = 0, onActivated = 0 }
        local var10 = var5
        local var11

        if var10 == nil then
            var11 = ""
        else
            local success, result = pcall(var10.Format, var10, "Feature.Moments.Action.View", nil)
            var11 = if success then if type(result) ~= "string" then "" else result else ""
        end

        tbl6.text = var11
        function tbl6.onActivated()
            if FFlagMomentsEngagementToastAnalytics then
                str3 = "tap"
            end
            if FFlagMomentsEngagementToastAnalytics and engagementToastEventFields ~= nil then
                MomentsCommon.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastTapped, engagementToastEventFields)
            end

            openEngagementToastTarget(toast)
            toastStore.dismissToast(var7)
        end

        tbl4.actions = { tbl5, tbl6 }
        var7 = triggerToast(tbl4)

        local tbl7 = {
            toast = toast,
            stopWatching = function() end
        }
        var1 = tbl7
        tbl7.stopWatching = watchEntry(var7, function()
            if var1 == tbl7 then
                var1 = nil
            end
            if FFlagMomentsEngagementToastAnalytics and engagementToastEventFields ~= nil and str3 ~= "tap" then
                local var12 = table.clone(engagementToastEventFields)
                var12.dismissMethod = if str3 == "button" then "button" else "noAction"
                MomentsCommon.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastDismissed, var12)
            end
            nextToastCoordinator.toastClosed()
        end)

        if FFlagMomentsEngagementToastAnalytics and engagementToastEventFields ~= nil then
            MomentsCommon.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastShown, engagementToastEventFields)
            MomentsCommon.Analytics.reportMomentsEngagementToastShown(toast.kind)
        end
    end, {
        nextToastCoordinator,
        var5,
        toast,
        bool3,
        var3,
        thumbnail
    })
    return nil
end

return EngagementToastPresenter
