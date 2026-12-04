-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:18Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local IXPService = game:GetService("IXPService")

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local AppChatPerfExperimentation = require(AppChatParent.SocialExperiments).AppChatPerfExperimentation
local AppPage = require(AppChatParent.RobloxAppEnums).AppPage
local CoreGui = require(AppChatParent.ReactFocusNavigation).EngineInterface.CoreGui
local FocusNavigationService = require(AppChatParent.ReactFocusNavigation).FocusNavigationService
local Cryo = require(AppChatParent.Cryo)
local React = require(AppChatParent.React)
local ReactOtter = require(AppChatParent.ReactOtter)
local SharedFlags = require(AppChatParent.SharedFlags)
local Signal = require(AppChatParent.AppCommonLib).Signal
local Signals = require(AppChatParent.Signals)
local SocialCarousel = require(AppChatParent.SocialCarousel)
local SocialExperiments = require(AppChatParent.SocialExperiments)
local Foundation = require(AppChatParent.Foundation)
local ViewRecycler = require(AppChatParent.ViewRecycler)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local FFlagAppChatConversationListViewRecyclerConsoleProps = require(AppChat.Flags.FFlagAppChatConversationListViewRecyclerConsoleProps)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)

local FFlagFriendsChatUseViewRecyclerConversationList = require(AppChat.Flags.FFlagFriendsChatUseViewRecyclerConversationList)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local createScrollIntervalTracker = require(AppChat.Telemetry.createScrollIntervalTracker)

local Constants = SocialCarousel.Constants
local Enums = SocialCarousel.Enums

local SquadQuickStartExperimentation = SocialExperiments.SquadQuickStartExperimentation

local ConversationListItemKind = require(script.Parent.ConversationListItemKind)
local ConversationListViewRecyclerItems = require(script.Parent.ConversationListViewRecyclerItems)
local _ConversationListTrailingItems = require(script.Parent.ConversationListTrailingItems)
local ConversationRowLookup = require(script.Parent.ConversationRowLookup)
local num1 = game:DefineFastInt("AppChatChatLandingInitialFetchLimit", 5)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway

local num2 = game:DefineFastInt("AppChatChatLandingInitialFetchMinimumConversations", 30)

local FFlagAppChatRemoveConversationListDividerIxpEnabled = require(AppChat.Flags.FFlagAppChatRemoveConversationListDividerIxpEnabled)

local FStringAppChatRemoveConversationListDividerIxpLayer = require(AppChat.Flags.FStringAppChatRemoveConversationListDividerIxpLayer)

local num3 = game:DefineFastInt("AppChatPerfChatLandingPaginationOnStartReachedUnits", 1)

local num4 = game:DefineFastInt("AppChatPerfChatLandingPaginationOnEndReachedUnits", 10)

local PartyPageCarouselExperimentation = require(AppChatParent.SocialExperiments).PartyPageCarouselExperimentation

local var1 = require(script.Parent.Logger):new(script.Name)

local num5 = game:DefineFastInt("AppChatConversationListScrollBarIdleHideMs", 1500) / 1000
local tbl1 = {
    dampingRatio = 1,
    frequency = 2,
    restingVelocityLimit = 0.1,
    restingPositionLimit = 0.1
}

local function noop() end

local tbl2 = {
    entryHeight = 64,
    itemList = {},
    Size = UDim2.fromScale(1, 1),
    LayoutOrder = 1,
    onScrollUpdate = noop,
    navigateToConversationFromUserId = noop,
    navigateToQuickStartSquadInviteFriends = noop,
    navigateToSquadLobby = noop,
    fireConversationImpressionEvent = noop,
    fireConversationClickedEvent = noop,
    showHeaderEntries = true,
    rowProps = {}
}

local function getAutoLoadNextRequestKey(itemList: boolean): string -- Luacid: Inlined by compiler; 1 call site recovered
    local id = if itemList[1] == nil then nil else itemList[1].id
    local id2 = if itemList[#itemList] == nil then nil else itemList[#itemList].id
    return `{#itemList}:{tostring(id)}:{tostring(id2)}`
end

local function buildConversationItems(itemList, get)
    local var2 = table.create(#itemList)
    for value, value2 in itemList do
        var2[value] = ConversationListViewRecyclerItems.conversation(value2.id, get)
    end
    return var2
end

local function buildTrailingItems(trailingItems, get)
    local var2 = table.create(#trailingItems)
    for k, trailingItem in trailingItems do
        if trailingItem.kind == ConversationListItemKind.SuggestedUser then
            trailingItem = ConversationListViewRecyclerItems.suggestedUser(trailingItem, get)
        end

        var2[k] = trailingItem
    end

    return var2
end

local function concatItems<T>(tbl3: {T}, tbl4: {T}): {T}
    local var2 = table.create(#tbl3 + #tbl4)
    table.move(tbl3, 1, #tbl3, 1, var2)
    table.move(tbl4, 1, #tbl4, #tbl3 + 1, var2)
    return var2
end

local function usePresentationSignal(arg1)
    local var2 = React.useState(function()
        local get, set = Signals.createSignal(arg1)
        return { get = get, set = set }
    end)

    React.useLayoutEffect(function()
        var2.set(arg1)
    end, { var2, arg1 })

    return var2.get
end

local function useListHandle(handleRef, arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    React.useEffect(function()
        if handleRef == nil then
            return nil
        end
        handleRef.current = {
            findRow = function(str1: string)
                if arg1 == nil then
                    return nil
                end
                return ConversationRowLookup.findVisibleRow(arg1, str1)
            end,
            getConversationId = function(arg2)
                if arg1 == nil or not arg2:IsDescendantOf(arg1) then
                    return nil
                end
                return ConversationRowLookup.getConversationId(arg2)
            end,
            onRowReused = ConversationRowLookup.onConversationChanged
        }
        return function()
            handleRef.current = nil
        end
    end, { handleRef, arg1 })
end

local function usePagination(arg1, itemList: boolean)
    local var2 = React.useRef(0)
    local var3 = React.useRef(nil)
    local var4 = React.useRef(false)
    local current = React.useMemo(function(): string
        return getAutoLoadNextRequestKey(itemList)
    end, { itemList })

    local bool1 = not (arg1.loadNext == nil) and not (arg1.isLoadingNext or arg1.oldestConversationIsFetched)

    React.useEffect(function()
        if var4.current and not arg1.isLoadingNext then
            var3.current = nil
        end
        var4.current = arg1.isLoadingNext == true
    end, { arg1.isLoadingNext })

    local var6 = React.useCallback(function(): boolean
        if not bool1 or var3.current == current then
            return false
        end

        var3.current = current
        arg1.loadNext()
        return true
    end, { bool1, current, arg1.loadNext })

    React.useEffect(function()
        if not bool1 or not (var2.current < num1) or not (#itemList < num2) then
            return
        end
        local var5 = var2.current + 1
        if var6() then
            var2.current = var5
            var1:info(
                "Loading more conversations because the list (count: {} out of {}) is not enough (attempt {} out of {})",
                #itemList,
                num2,
                var2.current,
                num1
            )
        end
    end, { itemList, bool1, var6 })

    local var7 = React.useCallback(function()
        if var6() then
            var1:debug("ViewRecycler onEndReached - Loading more conversations")
        end
    end, { var6 })

    return bool1, var6, React.useCallback(function()
        if arg1.loadPrevious ~= nil and not arg1.isLoadingPrevious then
            var1:debug("ViewRecycler onStartReached - Loading previous conversations")
            arg1.loadPrevious()
        end
    end, { arg1.loadPrevious, arg1.isLoadingPrevious }), var7
end

local function useUnderfillPagination(arg1)
    local var2 = React.useRef(0)
    local var3 = React.useRef(0)
    local var4 = React.useCallback(function()
        if var3.current > 0 and var2.current > 0 and var3.current <= var2.current and arg1() then
            var1:info("Loading more conversations because ViewRecycler content does not fill the viewport")
        end
    end, { arg1 })

    return React.useCallback(function(arg2)
        var2.current = arg2.Y
        var4()
    end, { var4 }), (React.useCallback(function(current)
        var3.current = current
        var4()
    end, { var4 }))
end

local function useScrollTracking<T>(callback: T, callback2: T)
    local var2 = React.useMemo(function()
        return Signal.new()
    end, {})
    local var3 = React.useRef(nil)
    local var4, var5 = React.useState(nil)

    local var6 = React.useCallback(function(y: number?)
        if FFlagAppChatPerfTracking and var3.current then
            var3.current.onScrollTick()
        end
        if callback2 ~= nil then
            callback2()
        end

        var2:fire()
        callback({ CanvasPosition = Vector2.new(0, y) })
    end, { var2, callback, callback2 })

    local var7 = React.useCallback(function(arg1)
        var5(arg1)
    end, {})

    React.useEffect(function()
        local var8 = var4
        if var8 == nil then
            return nil
        end

        var8.Selectable = false
        if FFlagAppChatPerfTracking then
            var3.current = createScrollIntervalTracker(AppChatPerfTracker.Events.ScrollConversationList, var8)
        end

        return function()
            if var3.current then
                var3.current.cleanup()
                var3.current = nil
            end
        end
    end, { var4 })

    return var2, var7, var6, var4
end

local var2 = table.freeze({
    recordMeasurementAndShouldUpdateEstimates = function(_: number): boolean
        return false
    end
})

local function useMeasuredLayout(estimatedItemLength, bool1: boolean)
    local var3 = React.useMemo(function()
        return ViewRecycler.Layout.measured(
            {
                estimatedItemLength = estimatedItemLength,
                estimationPolicy = if bool1 then var2 else nil
            }
        )
    end, { bool1, if bool1 then estimatedItemLength else 0 })

    React.useEffect(function()
        return function()
            var3.destroy()
        end
    end, { var3 })

    return var3
end

local function useConversationListScrollbar(bool1: boolean, scrollbarThickness, scrollBarImageColor3)
    local var3 = React.useRef(nil)
    local var4, var5 = ReactOtter.useAnimatedBinding(1)

    local var6 = React.useCallback(function()
        if not bool1 then
            return
        end
        if var3.current ~= nil then
            pcall(task.cancel, var3.current)
            var3.current = nil
        end

        var5(ReactOtter.instant(0))
        var3.current = task.delay(num5, function()
            var3.current = nil
            var5(ReactOtter.spring(1, tbl1))
        end)
    end, { bool1, var5 })

    React.useEffect(function()
        return function()
            if var3.current ~= nil then
                pcall(task.cancel, var3.current)
                var3.current = nil
            end
        end
    end, {})

    local tbl3 = {
        ScrollBarThickness = bool1 and (scrollbarThickness or 8) or 0,
        ScrollBarImageColor3 = 0,
        ScrollBarImageTransparency = 0
    }

    if not bool1 then
        scrollBarImageColor3 = nil
    end

    tbl3.ScrollBarImageColor3 = scrollBarImageColor3
    if not bool1 then
        var4 = nil
    end

    tbl3.ScrollBarImageTransparency = var4

    return tbl3, var6
end

local function useListData<T>(arg1: T, arg2: T)
    local items = React.useMemo(function()
        return (concatItems(arg1, arg2))
    end, { arg1, arg2 })

    return React.useMemo(function()
        return {
            items = items,
            getItemKey = ConversationListViewRecyclerItems.getItemKey
        }
    end, { items }), items
end

local function useCanvasBottomPadding<T>(arg1: T, canvasBottomPadding: T, none: T) -- Luacid: Inlined by compiler; 1 call site recovered
    return React.useMemo(function()
        if canvasBottomPadding == nil or canvasBottomPadding <= 0 then
            return arg1
        end
        return (concatItems(arg1, { ConversationListViewRecyclerItems.canvasBottomPadding(canvasBottomPadding, none) }))
    end, { arg1, canvasBottomPadding, none })
end

local function useLegacyListRef(listRef, bool1: boolean, callback)
    local _nativeRef = React.useMemo(function(): {current: nil}?
        return if bool1 then { current = nil } else nil
    end, { bool1 })

    React.useLayoutEffect(function()
        if listRef == nil then
            return nil
        end
        local getNativeScrollRef = _nativeRef ~= nil and { _nativeRef = _nativeRef } or nil
        listRef.current = {
            _listRef = {
                _scrollRef = {
                    getNativeScrollRef = function()
                        return getNativeScrollRef
                    end
                }
            }
        }
        return function()
            listRef.current = nil
        end
    end, { listRef, _nativeRef })

    return React.useCallback(function(current)
        if _nativeRef ~= nil then
            _nativeRef.current = current
        end
        callback(current)
    end, { _nativeRef, callback })
end

return React.memo(function(arg1) -- name: ConversationListViewRecycler
    local var3 = Cryo.Dictionary.join(tbl2, arg1)
    local entryHeight = var3.entryHeight
    local itemList = var3.itemList
    local size = var3.Size
    local layoutOrder = var3.LayoutOrder
    local onScrollUpdate = var3.onScrollUpdate
    local navigateToConversationFromUserId = var3.navigateToConversationFromUserId
    local navigateToQuickStartSquadInviteFriends = var3.navigateToQuickStartSquadInviteFriends
    local navigateToSquadLobby = var3.navigateToSquadLobby
    local fireConversationImpressionEvent = var3.fireConversationImpressionEvent
    local fireConversationClickedEvent = var3.fireConversationClickedEvent
    local showHeaderEntries = var3.showHeaderEntries
    local rowProps = var3.rowProps
    local var4 = useTokens()
    local bool1, var5, var6, var7 = usePagination(var3, itemList)
    local onViewportChanged, onContentLengthChanged = useUnderfillPagination(var5)
    local tbl3, var10 = useConversationListScrollbar(
        var3.showScrollbarOnScroll == true,
        var3.scrollbarThickness,
        var4.Color.Content.Emphasis.Color3
    )

    local scrollViewPositionChangedSignal, var12, onScrollOffsetChanged, var14 = useScrollTracking(onScrollUpdate, var10)
    useListHandle(var3.handleRef, var14)

    React.useEffect(function()
        if not FFlagFriendsChatUseViewRecyclerConversationList or var3.shouldLogPerfExposure ~= false then
            AppChatPerfExperimentation.logExposure()
        end
        if var3.shouldLogHeaderEntryExposures == false then
            return
        end

        PartyPageCarouselExperimentation.logExposure()
        if SquadQuickStartExperimentation.isLogExposureEnabled then
            SquadQuickStartExperimentation.logExposure()
        end

        if FFlagAppChatRemoveConversationListDividerIxpEnabled then
            IXPService:LogFlagLinkedUserLayerExposure(FStringAppChatRemoveConversationListDividerIxpLayer)
        end
    end, {})

    React.useEffect(function()
        local focusNavigationService = FocusNavigationService.new(CoreGui)
        return function()
            focusNavigationService:teardown()
        end
    end, {})

    local isSquadEnabled = var3.canAccessParty == true
    local isPartyQuickStartEnabled = var3.isPartyQuickStartEnabled
    local var15 = React.useMemo(function()
        return {
            appPage = AppPage.Chat,
            impressionTag = if var3.isInExperience then Constants.ANALYTICS.SRC.PARTY_PAGE_IN_EXP else Constants.ANALYTICS.SRC.PARTY_PAGE_UA,
            scrollViewPositionChangedSignal = scrollViewPositionChangedSignal,
            sortId = 0,
            sortIndex = 1
        }
    end, { var3.isInExperience, scrollViewPositionChangedSignal })

    local onActivated = React.useCallback(function(arg2)
        navigateToConversationFromUserId(arg2.id)
    end, { navigateToConversationFromUserId })

    local var17 = React.useMemo(function()
        return {
            {
                tileGroup = Enums.TileGroup.StartSquad,
                onActivated = navigateToQuickStartSquadInviteFriends
            },
            {
                tileGroup = Enums.TileGroup.FriendsList,
                onActivated = onActivated
            }
        }
    end, { navigateToQuickStartSquadInviteFriends, onActivated })

    local var18 = React.useMemo(function()
        return {
            entryHeight = entryHeight,
            isSquadEnabled = isSquadEnabled,
            isWideMode = var3.isWideMode,
            onActivated = var3.onActivated,
            onSquadJoinButtonActivated = navigateToSquadLobby,
            fireImpressionEvent = fireConversationImpressionEvent,
            fireClickEvent = fireConversationClickedEvent,
            showBackground = rowProps.showBackground,
            localUserId = var3.localUserId,
            isDebugEnabled = var3.isDebugEnabled == true,
            markRows = var3.handleRef ~= nil
        }
    end, {
        entryHeight,
        isSquadEnabled,
        var3.isWideMode,
        var3.onActivated,
        navigateToSquadLobby,
        fireConversationImpressionEvent,
        fireConversationClickedEvent,
        rowProps.showBackground,
        var3.localUserId,
        var3.isDebugEnabled,
        var3.handleRef
    })

    local get = usePresentationSignal(var18)

    local bool3 = var3.filterText == "" or var3.filterText == nil
    local var19 = showHeaderEntries and bool3
    local partyPageCarouselEnabled = PartyPageCarouselExperimentation.getPartyPageCarouselEnabled()
    local var20 = React.useMemo(function()
        local result = {}
        if FFlagAppIaScrollAway and var3.canvasTopPadding ~= nil and var3.canvasTopPadding > 0 then
            table.insert(result, ConversationListViewRecyclerItems.canvasTopPadding(var3.canvasTopPadding, var4.Color.None))
        end
        if var19 then
            table.insert(result, ConversationListViewRecyclerItems.chatLandingModal())
            if isPartyQuickStartEnabled and partyPageCarouselEnabled and (var3.isWideMode or not var3.isInExperience) then
                table.insert(result, ConversationListViewRecyclerItems.socialCarousel(var17, var3.isInExperience, var15))
            elseif isPartyQuickStartEnabled and not partyPageCarouselEnabled then
                table.insert(result, ConversationListViewRecyclerItems.quickStart(entryHeight))
            end
            if var3.showGroupsLink == true then
                table.insert(result, ConversationListViewRecyclerItems.groupLink(entryHeight))
            end
        end
        return result
    end, {
        var19,
        isPartyQuickStartEnabled,
        partyPageCarouselEnabled,
        var3.isWideMode,
        var3.isInExperience,
        var3.showGroupsLink,
        var3.canvasTopPadding,
        var4.Color.None,
        var17,
        var15,
        entryHeight
    })

    local var21 = React.useMemo(function()
        return (buildConversationItems(itemList, get))
    end, { itemList, get })
    local var22 = React.useMemo(function()
        return {
            renderSuggestedUser = var3.renderSuggestedUser
        }
    end, { var3.renderSuggestedUser })
    local get2 = usePresentationSignal(var22)
    local trailingItems = var3.trailingItems
    local var23 = React.useMemo(function()
        if trailingItems == nil or #trailingItems == 0 then
            return nil
        end
        return (buildTrailingItems(trailingItems, get2))
    end, { trailingItems, get2 })
    local var24 = React.useMemo(function()
        if var23 == nil then
            return var21
        end
        return (concatItems(var21, var23))
    end, { var21, var23 })

    if FFlagAppChatConversationListViewRecyclerConsoleProps then
        var24 = useCanvasBottomPadding(var24, var3.canvasBottomPadding, var4.Color.None)
    end
    local var25, var26 = useListData(var20, var24)

    if FFlagAppChatConversationListViewRecyclerConsoleProps then
        var12 = useLegacyListRef(var3.listRef, #var26 > 0, var12)
    end
    local layout = useMeasuredLayout(entryHeight, var3.renderSuggestedUser ~= nil)

    if #var26 == 0 then
        return React.createElement(
            View,
            {
                Size = size,
                backgroundStyle = var4.Color.None,
                BorderSizePixel = 0,
                LayoutOrder = layoutOrder
            }
        )
    end
    local createElement = React.createElement
    local var28 = View
    local tbl4 = {
        Size = size,
        backgroundStyle = var4.Color.None,
        BorderSizePixel = 0,
        LayoutOrder = layoutOrder
    }
    local tbl5 = { List = 0 }
    local createElement2 = React.createElement
    local virtualList = ViewRecycler.VirtualList
    local tbl6 = {
        data = var25,
        layout = layout,
        overscan = 2,
        axis = ViewRecycler.Axis.Y,
        itemType = ConversationListViewRecyclerItems.getItemType,
        scrollingFrameRef = var12,
        onViewportChanged = onViewportChanged,
        onContentLengthChanged = onContentLengthChanged,
        onScrollOffsetChanged = onScrollOffsetChanged,
        onStartReached = 0,
        onEndReached = 0,
        startReachedThreshold = 0,
        endReachedThreshold = 0,
        autoScrollOnChange = 0,
        autoScrollThreshold = 33,
        scrollingFrameProps = 0
    }

    if var3.loadPrevious == nil or var3.isLoadingPrevious then
        var6 = nil
    end

    tbl6.onStartReached = var6
    if not bool1 then
        var7 = nil
    end

    tbl6.onEndReached = var7
    tbl6.startReachedThreshold = entryHeight * num3
    tbl6.endReachedThreshold = entryHeight * num4
    tbl6.autoScrollOnChange = ViewRecycler.AutoScrollPolicy.WhenAtStart

    tbl6.scrollingFrameProps = {
        Name = "RCTScrollView",
        BackgroundTransparency = 1,
        ScrollBarThickness = tbl3.ScrollBarThickness,
        ScrollBarImageColor3 = tbl3.ScrollBarImageColor3,
        ScrollBarImageTransparency = tbl3.ScrollBarImageTransparency,
        BorderSizePixel = 0,
        ScrollingEnabled = if FFlagAppChatConversationListViewRecyclerConsoleProps then var3.scrollEnabled ~= false else nil
    }
    tbl5.List = createElement2(virtualList, tbl6)
    return createElement(var28, tbl4, tbl5)
end)
