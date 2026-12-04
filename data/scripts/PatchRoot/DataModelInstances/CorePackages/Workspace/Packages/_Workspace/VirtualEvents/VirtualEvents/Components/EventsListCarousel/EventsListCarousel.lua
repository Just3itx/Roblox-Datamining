-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:11:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local HttpService = game:GetService("HttpService")
local VirtualEvents = script:FindFirstAncestor("VirtualEvents")

local _GraphQLServer = require(VirtualEvents.Parent.GraphQLServer)
local React = require(VirtualEvents.Parent.React)
local Responsive = require(VirtualEvents.Parent.Responsive)
local CollectionViews = require(VirtualEvents.Parent.CollectionViews)
local sortEventsByStartDate = require(VirtualEvents.Common.sortEventsByStartDate)
local useGetGameTileHeight = require(VirtualEvents.Parent.GameCollections).useGetGameTileHeight
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local Style = require(VirtualEvents.Parent.Style)
local useTextSizeOffset = require(VirtualEvents.Parent.UIBlox).Core.Style.useTextSizeOffset
local useDesignTokens = Style.useDesignTokens

local FrameBoundsImpressionsTracker = require(VirtualEvents.Parent.Impressions).FrameBoundsImpressionsTracker

local CollectionCarousel = CollectionViews.CollectionCarousel
local useCollectionImpressionsSignal = CollectionViews.useCollectionImpressionsSignal
local DiscoveryEventErrorLogger = require(VirtualEvents.Parent.DiscoveryUtils).DiscoveryEventErrorLogger

local EventTile = require(script.Parent.EventTile)

local useCallback = React.useCallback
local useEffect = React.useEffect

local FFlagLuaAppSduiEventDetailsEnabled = require(VirtualEvents.Parent.SharedFlags).FFlagLuaAppSduiEventDetailsEnabled

return function(tbl1)
    local var1 = useTextSizeOffset()
    local var2 = useDesignTokens()
    local disableButtons = Responsive.usePreferredInput() == Responsive.Input.Directional

    local impressionsTag = React.useMemo(function(): string
        return `EventsListCarousel_{tbl1.universeId}{HttpService:GenerateGUID()}`
    end, { tbl1.universeId })

    local surface200 = if tbl1.peekViewFormat then var2.Color.Surface.Surface_200 else nil

    local renderItem = useCallback(function(event, layoutOrder: number, uDim2: UDim2, _: number?)
        return React.createElement(EventTile, {
            Event = event,
            DefaultThumbnail = tbl1.defaultThumbnail,
            backgroundStyle = surface200,
            onJoinEvent = tbl1.onJoinEvent,
            onRsvpChanged = tbl1.onRsvpChanged,
            onTileActivated = tbl1.onTileActivated,
            impressionsTag = impressionsTag,
            layoutOrder = layoutOrder,
            size = uDim2,
            disableButtons = disableButtons,
            suppressRsvpReminderToastBecauseEventDetailsFocused = if FFlagLuaAppSduiEventDetailsEnabled then tbl1.suppressRsvpReminderToastBecauseEventDetailsFocused else nil
        }), event.id
    end, {
        tbl1.defaultThumbnail,
        tbl1.onJoinEvent,
        tbl1.onRsvpChanged,
        tbl1.onTileActivated,
        if FFlagLuaAppSduiEventDetailsEnabled then tbl1.suppressRsvpReminderToastBecauseEventDetailsFocused else nil,
        impressionsTag,
        disableButtons,
        surface200
    })

    local getItemHeight = useGetGameTileHeight(
        false,
        "Event",
        true,
        false,
        false,
        var1,
        if disableButtons then 0 else var2.Size.Size_700 + var2.Size.Size_200
    )

    local var6 = useLocalization({ title = "Feature.VirtualEvents.EventsListTitle" })

    local items = sortEventsByStartDate(tbl1.virtualEvents)
    local var8 = React.useRef({})
    local sendImpressions = useCallback(function(arg1)
        for _, index in arg1 do
            local var9 = items[index]

            if var9 == nil then
                DiscoveryEventErrorLogger.reportError(
                    "EventsListCarouselNilViewedEvent",
                    `Viewed event at index {index} was nil when sending Event Tile impressions with referral source {tbl1.referralSource}`,
                    {
                        index = index,
                        referralSource = tbl1.referralSource
                    }
                )
            elseif not var8.current[var9.id] then
                var8.current[var9.id] = true
                tbl1.onEventImpression(var9)
            end
        end
    end, { tbl1.onEventImpression, items, tbl1.referralSource })

    local var10 = React.useRef(nil)
    local scrollViewPositionChangedSignal, var12 = useCollectionImpressionsSignal()
    local dataUpdatedTimestamp, var14 = React.useState(os.clock())
    useEffect(function()
        var14(os.clock())
    end, { tbl1.virtualEvents })

    if #tbl1.virtualEvents == 0 then
        return nil
    end

    return React.createElement("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        ClipsDescendants = not tbl1.peekViewFormat,
        LayoutOrder = tbl1.layoutOrder
    }, {
        EventsCarousel = React.createElement(CollectionCarousel, {
            scrollingFrameRef = var10,
            title = var6.title,
            hideHeaderButton = true,
            items = items,
            renderItem = renderItem,
            getItemHeight = getItemHeight,
            onViewableItemsChanged = var12,
            onChangeCanvasPosition = var12,
            numColumns = if tbl1.peekViewFormat then 1 else 2,
            columnGap = var2.Size.Size_300,
            fractionalItemAmount = 0.33,
            sideMargin = 0
        }),
        FrameBoundsImpressionsTracker = React.createElement(FrameBoundsImpressionsTracker, {
            pageContext = tbl1.referralSource,
            parentRef = var10,
            impressionsTag = impressionsTag,
            scrollViewPositionChangedSignal = scrollViewPositionChangedSignal,
            sendImpressions = sendImpressions,
            dataUpdatedTimestamp = dataUpdatedTimestamp
        })
    })
end
