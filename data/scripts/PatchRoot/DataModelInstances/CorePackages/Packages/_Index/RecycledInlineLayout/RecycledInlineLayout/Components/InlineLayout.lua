-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:22Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local Foundation = require(RecycledInlineLayoutParent.Foundation)
local React = require(RecycledInlineLayoutParent.React)
local Signals = require(RecycledInlineLayoutParent.Signals)

local RunService = game:GetService("RunService")
local ViewRecyclerReact = require(RecycledInlineLayoutParent.ViewRecyclerReact)

local Reactive = require(RecycledInlineLayout.Utils.Reactive)
local _Types = require(RecycledInlineLayout.Types)
local ViewTypes = require(RecycledInlineLayout.Adapter.ViewTypes)
local flatten = require(RecycledInlineLayout.Layout.flatten)
local layout = require(RecycledInlineLayout.Layout.layout)
local measureText = require(RecycledInlineLayout.Measure.measureText)
local uiScale = require(RecycledInlineLayout.Utils.uiScale)
local Reconcile = require(RecycledInlineLayout.Layout.Reconcile)
local warnOnce = require(RecycledInlineLayout.Utils.warnOnce)

local var1 = table.freeze({})

local function createSpanStore(definition)
    local getters = ({})
    local tbl2 = ({})
    for value, value2 in definition.state do
        local var2, var3 = Signals.createSignal(value2)
        getters[value] = var2
        tbl2[value] = var3
    end
    return {
        getters = getters,
        set = function(str1: string, arg1)
            local var2 = tbl2[str1]
            assert(var2 ~= nil, `{definition.name} has no Span state "{str1}"`)
            var2(arg1)
        end
    }
end

local function createLayoutController(inputs, arg1, callback: (...any) -> (...any))
    local var2, setWidth = Signals.createSignal(0)
    local var4, var5 = Signals.createSignal(0)
    local tbl1 = ({})
    local tbl2 = ({})
    local tbl3 = ({})

    local tbl4 = ({})

    local tbl5 = ({})
    local tbl6 = ({})

    local tbl7 = ({})
    local tbl8 = ({})
    local tbl9 = {}
    local tbl10 = {}
    local var6, var7 = Signals.createSignal(0)
    local bool1 = false

    local var8 = nil

    local function sameLayoutProps(props, props2, arg2)
        for k, prop in props do
            if prop.layout ~= "none" and not prop.equals(props2[k], arg2[k]) then
                return false
            end
        end
        return true
    end

    local function reportedSize(str1: string, arg2) -- Luacid: Inlined by compiler; 2 call sites recovered
        local var9 = tbl7[str1]
        local var10 = tbl9[str1]
        return if var9 == nil or var10 == nil or not sameLayoutProps(var10.definition.props, var9.props, arg2) then nil else var9.size
    end

    local function scheduleRelayout() -- Luacid: Inlined by compiler; 2 call sites recovered
        if bool1 then
            return
        end
        bool1 = true
        task.defer(function()
            bool1 = false
            var7(function(arg2): number
                return arg2 + 1
            end)
        end)
    end

    local function reporterFor(leafKey: string) -- Luacid: Inlined by compiler; 1 call site recovered
        local func1 = tbl8[leafKey]
        if func1 == nil then
            func1 = function(vector2: Vector2)
                local var9 = tbl9[leafKey]
                if var9 == nil then
                    return
                end
                local var10 = reportedSize(leafKey, var9.props)
                tbl7[leafKey] = {
                    size = vector2,
                    props = var9.props
                }

                if var10 == vector2 or var10 == nil and tbl10[leafKey] == vector2 then
                    return
                end

                scheduleRelayout()
            end

            tbl8[leafKey] = func1
        end
        return func1
    end

    local function syncSubscriptions(tbl11)
        for value in tbl11 do
            if tbl1[value] ~= nil then
                continue
            end

            tbl1[value] = React.__subscribeToBinding(value, function()
                var5(function(arg2): number
                    return arg2 + 1
                end)
            end)
        end

        for value, value2 in tbl1 do
            if not tbl11[value] then
                value2()
                tbl1[value] = nil
            end
        end
    end

    local function trampolineFor(str1: string) -- Luacid: Inlined by compiler; 1 call site recovered
        local func1 = tbl6[str1]
        if func1 == nil then
            func1 = function(...)
                local var9 = tbl5[str1]
                if var9 ~= nil then
                    return var9(...)
                end
                return nil
            end
            tbl6[str1] = func1
        end
        return func1
    end

    local function withTrampolines(str1: string, props, props2)
        local var9 = nil
        for k, prop in props do
            if prop.delivery == "callback" and props2[k] ~= nil then
                var9 = var9 or table.clone(props2)
                var9[k] = trampolineFor(`{str1}\000{k}`)
            end
        end
        return var9 or props2
    end

    local function recordCallbacks(tbl11)
        local tbl12 = ({})
        local function record(key: string, props, props2)
            for k, prop in props do
                if prop.delivery == "callback" then
                    local str1 = `{key}\000{k}`
                    tbl5[str1] = props2[k]
                    tbl12[str1] = true
                end
            end
        end
        for _, value in tbl11 do
            if value.type ~= "Leaf" then
                continue
            end
            record(value.key, value.definition.props, value.props)
            for _, span in value.spans do
                record(span.key, span.definition.props, span.props)
            end
        end

        for value in tbl5 do
            if not tbl12[value] then
                tbl5[value] = nil
                tbl6[value] = nil
            end
        end
    end

    local function rowsFor(key: string, rows, tbl11)
        tbl11[key] = true
        local tbl12 = tbl4[key]
        if tbl12 == nil then
            local binding, set = React.createBinding(rows)
            tbl12 = { binding = binding, set = set, capacity = 0 }
            tbl4[key] = tbl12
        else
            tbl12.set(rows)
        end
        local capacity = tbl12.capacity
        local rowsLen = #rows
        tbl12.capacity = math.max(capacity, rowsLen)
        return tbl12
    end

    local function spanStoreFor(span, tbl11) -- Luacid: Inlined by compiler; 1 call site recovered
        tbl11[span.key] = true
        local var9 = tbl2[span.key]
        if var9 == nil then
            var9 = createSpanStore(span.definition)
            tbl2[span.key] = var9
        end
        return var9
    end

    local function sameProps(specs, props, props2) -- Luacid: Inlined by compiler; 1 call site recovered
        for k, spec in specs do
            if not spec.equals(props[k], props2[k]) then
                return false
            end
        end
        return true
    end

    local function cachedItem(key: string, arg2, tbl11)
        tbl11[key] = true
        local var9 = tbl3[key]

        if var9 ~= nil
            and var9.specs == arg2.specs
            and var9.spanState == arg2.spanState
            and var9.rows == arg2.rows
            and var9.rowCapacity == arg2.rowCapacity
            and var9.reportSize == arg2.reportSize
            and sameProps(arg2.specs, var9.props, arg2.props)
        then
            return var9
        end
        tbl3[key] = arg2
        return arg2
    end

    local function toSlots(arg2)
        local var9 = table.create(#arg2.fragments + #arg2.decorations)
        local tbl11 = {}
        local tbl12 = {}
        local tbl13 = {}
        for _, decoration in arg2.decorations do
            local var10 = spanStoreFor(decoration.span, tbl12)
            local var11 = rowsFor(decoration.key, decoration.rows, tbl13)
            local span = decoration.span
            local tbl14 = {
                key = decoration.key,
                viewType = ViewTypes.getViewType(decoration.definition),
                item = cachedItem(decoration.key, {
                    key = decoration.key,
                    kind = decoration.definition.name,
                    specs = span.definition.props,
                    props = withTrampolines(span.key, span.definition.props, span.props),
                    spanState = var10.getters,
                    setSpanState = var10.set,
                    rows = var11.binding,
                    rowCapacity = var11.capacity,
                    diagnostics = inputs.emit
                }, tbl11),
                position = decoration.position,
                size = decoration.size,
                zIndex = 1
            }
            table.insert(var9, tbl14)
        end

        for _, fragment in arg2.fragments do
            local tbl14 = {
                key = fragment.key,
                viewType = ViewTypes.getViewType(fragment.definition),
                item = cachedItem(fragment.key, {
                    key = fragment.key,
                    kind = fragment.definition.name,
                    specs = fragment.definition.props,
                    props = withTrampolines(fragment.leafKey, fragment.definition.props, fragment.props),
                    reportSize = if fragment.definition.split == nil and tbl9[fragment.leafKey] ~= nil then reporterFor(fragment.leafKey) else nil,
                    diagnostics = inputs.emit
                }, tbl11),
                position = fragment.position,
                size = fragment.size,
                zIndex = 2
            }
            table.insert(var9, tbl14)
        end

        for value in tbl3 do
            if not tbl11[value] then
                tbl3[value] = nil
            end
        end
        for value in tbl2 do
            if not tbl12[value] then
                tbl2[value] = nil
            end
        end
        for value in tbl4 do
            if not tbl13[value] then
                tbl4[value] = nil
            end
        end
        return var9
    end

    return {
        run = function(arg2, num1: number, tokens)
            local var9 = inputs.elements(arg2)
            local var10 = inputs.sizing(arg2)
            local var11 = inputs.alignment(arg2)
            local var12 = inputs.padding(arg2)
            var4(arg2)
            local reportVersion = var6(arg2)

            local tbl11 = ({})
            local items = flatten(var9, function(arg3) -- name: read
                if Reactive.isBinding(arg3) then
                    tbl11[arg3] = true
                    return arg3:getValue()
                elseif Reactive.isSignal(arg3) then
                    return arg3(arg2)
                else
                    return arg3
                end
            end)

            table.clear(tbl9)
            for _, value in items do
                if value.type == "Leaf" then
                    tbl9[value.key] = value
                end
            end
            for value in tbl7 do
                if tbl9[value] == nil then
                    tbl7[value] = nil
                end
            end
            for value in tbl8 do
                if tbl9[value] == nil then
                    tbl8[value] = nil
                end
            end

            local var15

            if var10.fit then
                local maxWidth = var10.maxWidth

                if Reactive.isBinding(maxWidth) then
                    tbl11[maxWidth] = true
                    maxWidth = maxWidth:getValue()
                elseif Reactive.isSignal(maxWidth) then
                    maxWidth = maxWidth(arg2)
                end

                var15 = maxWidth or 0
            else
                var15 = var2(arg2)
            end

            syncSubscriptions(tbl11)
            if var15 <= 0 then
                return
            end

            if var12 then
                num1 = var12.Offset
            end

            local bool2

            if var8 == nil then
                bool2 = false
            elseif var8.width == var15 then
                bool2 = true
            else
                bool2 = not var8.result.wrapped

                if bool2 then
                    if var8.result.naturalWidth <= var15 then
                        bool2 = var10.fit or var11 == nil or var11 == Enum.HorizontalAlignment.Left
                    else
                        bool2 = false
                    end
                end
            end

            if var8 == nil then
                bool2 = false
            elseif bool2 then
                if var8.fit == var10.fit and var8.mergeText == var10.mergeText and var8.alignment == var11 and var8.padding == num1 then
                    bool2 = var8.reportVersion == reportVersion
                else
                    bool2 = false
                end
            end

            recordCallbacks(items)
            if bool2 and Reconcile.sameContent(var8.items, items) then
                var8.items = items
                var8.width = var15
                return
            end

            local var16

            if bool2 and not (var10.mergeText or Reconcile.needsRelayout(var8.items, items)) then
                var16 = Reconcile.rebind(var8.result, items)
            else
                var16 = layout(
                    items,
                    var15,
                    {
                        HorizontalAlignment = var11,
                        VerticalPadding = num1,
                        fitContent = var10.fit,
                        mergeText = var10.mergeText
                    },
                    {
                        measureText = inputs.latest.measureText,
                        tokens = tokens,
                        reportedSize = reportedSize
                    }
                )
                inputs.emit({ type = "layoutPass" })
                table.clear(tbl10)
                for _, fragment in var16.fragments do
                    tbl10[fragment.leafKey] = fragment.size
                end
            end

            arg1.sync((toSlots(var16)))
            callback({ fit = var10.fit, width = var16.contentWidth, height = var16.height })
            var8 = {
                items = items,
                result = var16,
                width = var15,
                fit = var10.fit,
                mergeText = var10.mergeText,
                alignment = var11,
                padding = num1,
                reportVersion = reportVersion
            }
        end,
        setWidth = setWidth,
        destroy = function()
            for _, value in tbl1 do
                value()
            end
            table.clear(tbl1)
        end
    }
end

local function offsetWidth(arg1) -- Luacid: Inlined by compiler; 3 call sites recovered
    local var2 = uiScale(arg1)

    if var2 == 0 then
        return 0
    end

    return arg1.AbsoluteSize.X / var2
end

local var2 = React.memo(function(tbl1) -- name: InlineLayoutHost
    local inputs = tbl1.inputs
    local var2 = Foundation.Hooks.useTokens()
    local ref = React.useRef(nil)
    local var4 = ViewRecyclerReact.useRectPlacement(ref)
    local var5, var6 = React.useBinding({ fit = false, width = 0, height = 0 })
    local var7 = React.useRef(nil)
    local small = var2.Gap.Small

    React.useLayoutEffect(function()
        local layoutController = createLayoutController(inputs, var4, var6)
        var7.current = layoutController
        local current = ref.current
        local var8 = nil
        if current ~= nil then
            local var9 = offsetWidth(current)
            layoutController.setWidth(var9)

            if var9 == 0 and not (current:IsDescendantOf(game) or inputs.sizing(false).fit) then
                local num1 = 0
                local connection = nil
                connection = RunService.Heartbeat:Connect(function()
                    local var10 = offsetWidth(current)
                    if current:IsDescendantOf(game) then
                        num1 += 1
                    end
                    if var10 > 0 or num1 > 60 then
                        connection:Disconnect()
                        var8 = nil
                        layoutController.setWidth(var10)
                    end
                end)
                var8 = connection
            end
        end
        local effect = Signals.createEffect(function(arg1)
            layoutController.run(arg1, small, var2)
        end)
        return function()
            if var8 ~= nil then
                var8:Disconnect()
            end
            effect()
            layoutController.destroy()
            var7.current = nil
        end
    end, {
        inputs,
        var4,
        small,
        var2
    })
    React.useLayoutEffect(function()
        inputs.emit({ type = "hostRender" })
    end)

    local var8 = React.useCallback(function(arg1)
        local current = var7.current
        if current ~= nil then
            current.setWidth((offsetWidth(arg1)))
        end
    end, {})

    return React.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = var5:map(function(tbl2)
            if not tbl2.fit then
                return UDim2.new(1, 0, 0, tbl2.height)
            end

            return UDim2.fromOffset(math.ceil(tbl2.width), tbl2.height)
        end),
        ref = ref,
        [React.Change.AbsoluteSize] = var8
    })
end)

local function poolKind(itemViewType) -- Luacid: Inlined by compiler; 1 call site recovered
    return ViewTypes.getName(itemViewType) or "unknown"
end

local function InlineLayout(tbl1)
    local elements = tbl1.elements
    if tbl1.Elements ~= nil then
        warnOnce("RecycledInlineLayout: InlineLayout ignores `Elements`, the old InlineLayout's prop; pass `elements`")
    elseif elements == nil then
        warnOnce("RecycledInlineLayout: InlineLayout has no `elements`, so it shows nothing")
    end
    local var3 = elements or var1
    local inputs = React.useState(function()
        local var4, setElements = Signals.createSignal(var3)
        local alignment, setAlignment = Signals.createSignal(tbl1.HorizontalAlignment)
        local padding, setPadding = Signals.createSignal(tbl1.VerticalPadding)
        local sizing, setSizing = Signals.createSignal(
            {
                fit = tbl1.width == "fit",
                maxWidth = tbl1.maxWidth,
                mergeText = tbl1.mergeText == true
            },
            function(tbl2, tbl3): boolean
                return tbl2.fit == tbl3.fit and tbl2.maxWidth == tbl3.maxWidth and tbl2.mergeText == tbl3.mergeText
            end
        )
        local latest = {
            diagnostics = tbl1.__diagnostics,
            measureText = tbl1.__measureText or measureText
        }

        return {
            elements = var4,
            setElements = setElements,
            alignment = alignment,
            setAlignment = setAlignment,
            padding = padding,
            setPadding = setPadding,
            sizing = sizing,
            setSizing = setSizing,
            latest = latest,
            emit = function(tbl3)
                local diagnostics = latest.diagnostics
                if diagnostics ~= nil then
                    diagnostics(tbl3)
                end
            end
        }
    end)

    inputs.latest.diagnostics = tbl1.__diagnostics
    React.useLayoutEffect(function()
        inputs.latest.measureText = tbl1.__measureText or measureText
        inputs.setAlignment(tbl1.HorizontalAlignment)
        inputs.setPadding(tbl1.VerticalPadding)
        inputs.setSizing({ fit = tbl1.width == "fit", maxWidth = tbl1.maxWidth, mergeText = tbl1.mergeText == true })
        inputs.setElements(var3)
    end)

    local diagnostics = React.useCallback(function(arg1)
        if arg1.kind ~= "poolChanged" then
            return
        end

        inputs.emit({ type = "pool", action = arg1.action, kind = poolKind(arg1.itemViewType) })
    end, {})

    local maxPoolSize = tbl1.maxPoolSize or 8

    return (React.useMemo(function()
        return React.createElement(
            ViewRecyclerReact.RecyclingScope,
            { maxPoolSize = maxPoolSize, diagnostics = diagnostics },
            {
                Host = React.createElement(var2, { inputs = inputs })
            }
        )
    end, { inputs, maxPoolSize, diagnostics }))
end

return InlineLayout
