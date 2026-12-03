-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local Foundation = require(MomentsParent.Foundation)
local MomentsCommon = require(MomentsParent.MomentsCommon)
local React = require(MomentsParent.React)
local SignalsReact = require(MomentsParent.SignalsReact)

local FoundationProvider = Foundation.FoundationProvider
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local Toast = Foundation.Toast
local View = Foundation.View

local ColorMode = Foundation.Enums.ColorMode

local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useScreenSize = MomentsCommon.Hooks.useScreenSize
local useStatusBarHeight = MomentsCommon.Hooks.useStatusBarHeight
local useTokens = Foundation.Hooks.useTokens

local SwipeableToastContainer = require(Moments.Components.SwipeableToast.SwipeableToastContainer)
local ThumbnailToast = require(Moments.Components.ThumbnailToast)
local GetToastStore = require(Moments.Stores.GetToastStore)
local _createToastStore = require(Moments.Stores.GetToastStore.createToastStore)

local Constants = require(Moments.Constants)
local momentLayout = require(Moments.Components.Feed.Items.Moment.momentLayout)
local useScreenBottomInset = require(Moments.Hooks.useScreenBottomInset)
local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local FFlagMomentsEngagementToastSwipe = require(Moments.Flags.FFlagMomentsEngagementToastSwipe)
local FFlagMomentsPostFeedback = require(MomentsParent.SharedFlags).FFlagMomentsPostFeedback

local function ToastItem(tbl1)
    local entry = tbl1.entry
    local onDismiss = tbl1.onDismiss

    React.useEffect(function()
        local var1 = task.delay(entry.data.duration or 3, function()
            onDismiss(entry.id)
        end)
        return function()
            task.cancel(var1)
        end
    end, { entry.id, entry.data.duration, onDismiss })

    if entry.data.variant == "snackbar" then
        return React.createElement(Snackbar_DEPRECATED, { title = entry.data.title, LayoutOrder = entry.id })
    end

    local thumbnail = entry.data.thumbnail
    if thumbnail ~= nil and thumbnail ~= "" then
        return React.createElement(ThumbnailToast, {
            title = entry.data.title,
            text = entry.data.text,
            thumbnail = thumbnail,
            actions = entry.data.actions,
            LayoutOrder = entry.id,
            width = tbl1.toastWidth
        })
    end

    local tbl2

    if entry.data.actions == nil then
        tbl2 = nil
    else
        tbl2 = {}
        for _, action in entry.data.actions do
            table.insert(tbl2, { text = action.text, onActivated = action.onActivated })
        end
    end

    return React.createElement(Toast, {
        title = entry.data.title,
        text = if entry.data.text == "" then nil else entry.data.text,
        actions = tbl2,
        LayoutOrder = entry.id,
        width = tbl1.toastWidth
    })
end

local function BottomToastStack(tbl1)
    local var1 = useDeviceInsets()
    local var2 = useTokens()

    local var3 = useScreenBottomInset()

    local offset = var3 + momentLayout.getInfoBottomGap(var2, var3, var1.bottom) + var2.Padding.Large - var2.Padding.Medium

    return React.createElement(View, {
        tag = "position-bottom-center anchor-bottom-center size-full-0 auto-y",
        ZIndex = Constants.ZIndex.Toasts,
        padding = {
            bottom = UDim.new(0, offset),
            left = UDim.new(0, var1.left + var2.Padding.Large),
            right = UDim.new(0, var1.right + var2.Padding.Large)
        }
    }, {
        DarkScope = React.createElement(
            FoundationProvider,
            {
                colorMode = ColorMode.Dark
            },
            {
                Stack = React.createElement(View, { tag = "col align-x-center gap-small size-full-0 auto-y" }, tbl1.children)
            }
        )
    })
end

local function BelowHeaderToastStack(tbl1)
    local var1 = useDeviceInsets()
    local var2 = useTokens()
    local var3 = useStatusBarHeight() + var2.Size.Size_1400

    return React.createElement(View, {
        tag = "col gap-small position-top-center anchor-top-center auto-xy",
        ZIndex = Constants.ZIndex.Toasts,
        padding = {
            top = UDim.new(0, var3 + var2.Padding.Small),
            left = UDim.new(0, var1.left + var2.Padding.Large),
            right = UDim.new(0, var1.right + var2.Padding.Large)
        }
    }, tbl1.children)
end

local function PlacedToastStacks(tbl1)
    local var1 = useDeviceInsets()
    local var2 = useTokens()

    local tbl2 = {}
    local children = {}
    local tbl3 = {}
    local bool1 = false
    local bool2 = false
    for _, entry in tbl1.toasts do
        local element = React.createElement(ToastItem, { entry = entry, onDismiss = tbl1.onDismiss, toastWidth = tbl1.toastWidth })

        if entry.data.placement == "bottom" then
            local id = entry.id
            children["Toast_" .. tostring(id)] = element
            bool1 = true
        elseif entry.data.placement == "belowHeader" then
            local id = entry.id
            tbl3["Toast_" .. tostring(id)] = element
            bool2 = true
        else
            local id = entry.id
            tbl2["Toast_" .. tostring(id)] = element
        end
    end

    return React.createElement(React.Fragment, nil, {
        Top = React.createElement(View, {
            tag = "col gap-small position-top-center anchor-top-center auto-xy",
            ZIndex = Constants.ZIndex.Toasts,
            padding = {
                top = UDim.new(0, var1.top + var2.Padding.Large),
                left = UDim.new(0, var1.left + var2.Padding.Large),
                right = UDim.new(0, var1.right + var2.Padding.Large)
            }
        }, tbl2),
        Bottom = if bool1 then React.createElement(BottomToastStack, { children = children }) else nil,
        BelowHeader = if bool2 then React.createElement(BelowHeaderToastStack, { children = tbl3 }) else nil
    })
end

local function noop() end

local function SwipeToastCard(tbl1)
    local data = tbl1.entry.data
    if data.variant == "snackbar" then
        return React.createElement(Snackbar_DEPRECATED, { title = data.title })
    end

    local tbl2

    if data.actions == nil then
        tbl2 = nil
    else
        tbl2 = {}
        for _, action in data.actions do
            table.insert(tbl2, { text = action.text, onActivated = if tbl1.isExiting then noop else action.onActivated })
        end
    end

    local thumbnail = data.thumbnail
    if thumbnail ~= nil and thumbnail ~= "" then
        return React.createElement(
            ThumbnailToast,
            {
                title = data.title,
                text = data.text,
                thumbnail = thumbnail,
                actions = tbl2,
                width = tbl1.toastWidth
            }
        )
    end

    local tbl3

    if tbl2 == nil then
        tbl3 = nil
    else
        tbl3 = {}
        for _, value in tbl2 do
            table.insert(tbl3, { text = value.text, onActivated = value.onActivated })
        end
    end

    return React.createElement(
        Toast,
        {
            title = data.title,
            text = if data.text == "" then nil else data.text,
            actions = tbl3,
            width = tbl1.toastWidth
        }
    )
end

local function SwipeToastLayer(tbl1)
    local var1 = useTokens()
    local restTop = useStatusBarHeight() + var1.Size.Size_1400 + var1.Padding.Small
    local hostSize, var4 = React.useState(Vector2.zero)
    local var5 = React.useRef({})
    local _, var6 = React.useState(0)

    local tbl2 = {}
    for _, value in tbl1.entries do
        tbl2[value.id] = true
    end
    local tbl3 = {}
    for _, value in var5.current do
        tbl3[value.id] = true
    end
    for _, value in tbl1.entries do
        if not tbl3[value.id] then
            table.insert(var5.current, value)
        end
    end

    local var7 = React.useCallback(function(id: number)
        local current = {}
        for _, value in var5.current do
            if value.id ~= id then
                table.insert(current, value)
            end
        end
        var5.current = current
        var6(function(num1: number): number
            return num1 + 1
        end)
    end, {})

    local var8 = React.useCallback(function(arg1)
        var4(arg1.AbsoluteSize)
    end, {})

    local tbl4 = ({})
    if hostSize.X > 0 then
        for _, entry in var5.current do
            local id = entry.id
            local isExiting = not tbl2[id]
            local str1 = "Toast_" .. tostring(id)
            local createElement = React.createElement
            local var9 = SwipeableToastContainer
            local tbl5 = {
                card = React.createElement(SwipeToastCard, { entry = entry, toastWidth = tbl1.toastWidth, isExiting = isExiting }),
                width = tbl1.toastWidth.Offset,
                hostSize = hostSize,
                restTop = restTop,
                duration = entry.data.duration or 3,
                isExiting = isExiting,
                onDismiss = 0,
                onExited = 0
            }

            function tbl5.onDismiss()
                tbl1.onDismiss(id)
            end
            function tbl5.onExited()
                var7(id)
            end

            tbl4[str1] = createElement(var9, tbl5)
        end
    end

    return React.createElement("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = Constants.ZIndex.Toasts,
        [React.Change.AbsoluteSize] = var8
    }, tbl4)
end

local function SwipeToastOverlay(tbl1)
    local toasts = {}
    local entries = {}
    for _, toast in tbl1.toasts do
        table.insert(if toast.data.placement == "belowHeader" then entries else toasts, toast)
    end

    return React.createElement(React.Fragment, nil, {
        Stacks = if #toasts > 0 then React.createElement(PlacedToastStacks, { toasts = toasts, onDismiss = tbl1.onDismiss, toastWidth = tbl1.toastWidth }) else nil,
        SwipeLayer = React.createElement(SwipeToastLayer, { entries = entries, onDismiss = tbl1.onDismiss, toastWidth = tbl1.toastWidth })
    })
end

local function ToastOverlay()
    local toastStore = GetToastStore(false)
    local toasts = SignalsReact.useSignalState(toastStore.getToasts)
    local var2 = useDeviceInsets()
    local var3 = useScreenSize()
    local var4 = useTokens()

    local onDismiss = React.useCallback(function(num1: number)
        toastStore.dismissToast(num1)
    end, { toastStore.dismissToast })

    if FFlagMomentsEngagementToasts and FFlagMomentsEngagementToastSwipe then
        return React.createElement(
            SwipeToastOverlay,
            {
                toasts = toasts,
                onDismiss = onDismiss,
                toastWidth = UDim.new(0, math.min(400, var3.X - 40))
            }
        )
    end
    if #toasts == 0 then
        return nil
    end

    local uDim = UDim.new(0, math.min(400, var3.X - 40))

    if FFlagMomentsPostFeedback or FFlagMomentsEngagementToasts then
        return React.createElement(PlacedToastStacks, { toasts = toasts, onDismiss = onDismiss, toastWidth = uDim })
    end

    local tbl1 = {}
    for _, entry in toasts do
        local id = entry.id
        tbl1["Toast_" .. tostring(id)] = React.createElement(ToastItem, { entry = entry, onDismiss = onDismiss, toastWidth = uDim })
    end

    return React.createElement(View, {
        tag = "col gap-small position-top-center anchor-top-center auto-xy",
        ZIndex = Constants.ZIndex.Toasts,
        padding = {
            top = UDim.new(0, var2.top + var4.Padding.Large),
            left = UDim.new(0, var2.left + var4.Padding.Large),
            right = UDim.new(0, var2.right + var4.Padding.Large)
        }
    }, tbl1)
end

return ToastOverlay
