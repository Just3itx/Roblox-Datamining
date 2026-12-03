-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local React = require(RecycledInlineLayoutParent.React)
local Signals = require(RecycledInlineLayoutParent.Signals)
local SignalsReact = require(RecycledInlineLayoutParent.SignalsReact)
local ViewRecyclerReact = require(RecycledInlineLayoutParent.ViewRecyclerReact)

local ReportSizeContext = require(RecycledInlineLayout.Adapter.ReportSizeContext)
local Reactive = require(RecycledInlineLayout.Utils.Reactive)
local _Types = require(RecycledInlineLayout.Types)
local pools = require(RecycledInlineLayout.Definitions.pools)
local useTestId = require(RecycledInlineLayout.Utils.useTestId)

local tbl1 = ({})

local function warnStateBinding(kind: string, str1: string) -- Luacid: Inlined by compiler; 3 call sites recovered
    local str2 = `{kind}.{str1}`
    if not tbl1[str2] then
        tbl1[str2] = true
        warn(
            `RecycledInlineLayout: {str2} is delivered as state, which doesn't follow a Binding; pass a plain value or a Signal`
        )
    end
end

local function readState(prop, arg1) -- Luacid: Inlined by compiler; 4 call sites recovered
    if Reactive.isBinding(prop) then
        return prop:getValue()
    elseif Reactive.isSignal(prop) then
        return prop(arg1)
    end
    return prop
end

local function sameState(tbl2, tbl3)
    if tbl2.specs ~= tbl3.specs then
        return false
    end

    for k, spec in tbl2.specs do
        if spec.delivery == "state" and not spec.equals(readState(tbl2.props[k], false), readState(tbl3.props[k], false)) then
            return false
        end
    end
    return true
end

local function createWiring(bool1: boolean, arg1)
    local viewProps = {}
    local tbl3 = ({})
    local tbl4 = ({})
    local tbl5 = ({})
    local setSpanState = nil
    local reportSize = nil
    local var1 = nil
    local var2 = nil

    local function bindingFor(str1: string) -- Luacid: Inlined by compiler; 4 call sites recovered
        if tbl3[str1] == nil then
            local var3, var4 = React.createBinding(nil)
            viewProps[str1] = var3
            tbl3[str1] = var4
        end
        return tbl3[str1]
    end

    local function callbackFor(str1: string) -- Luacid: Inlined by compiler; 2 call sites recovered
        if viewProps[str1] ~= nil then
            return
        end

        viewProps[str1] = function(...)
            local var3 = tbl5[str1]
            if var3 ~= nil then
                return var3(...)
            end
            return nil
        end
    end

    if arg1 ~= nil then
        for value, value2 in arg1 do
            if value2.delivery == "binding" then
                bindingFor(value)
            elseif value2.delivery == "callback" then
                callbackFor(value)
            end
        end
    end

    local function forward(str1: string, raw, callback: (...any) -> (...any), subscribed: boolean)
        local var3 = tbl4[str1]
        if var3 ~= nil and var3.raw == raw and (var3.subscribed or not subscribed) then
            return
        end
        if var3 ~= nil and var3.disconnect ~= nil then
            var3.disconnect()
        end
        local effect = nil
        if Reactive.isBinding(raw) then
            callback(raw:getValue())
            if subscribed then
                effect = React.__subscribeToBinding(raw, callback)
            end
        elseif Reactive.isSignal(raw) then
            if subscribed then
                effect = Signals.createEffect(function(arg2)
                    callback(raw(arg2))
                end)
            else
                callback(raw(false))
            end
        else
            callback(raw)
        end
        tbl4[str1] = { raw = raw, disconnect = effect, subscribed = subscribed }
    end

    local getReporter = bool1 and function(vector2: Vector2)
        var2 = vector2
        if reportSize ~= nil then
            reportSize(vector2)
        end
    end or nil

    return {
        viewProps = viewProps,
        assign = function(tbl6, bool2: boolean)
            local var4 = var1
            var1 = tbl6
            reportSize = tbl6.reportSize
            for k, spec in tbl6.specs do
                local prop = tbl6.props[k]
                if spec.delivery == "binding" then
                    forward(k, prop, bindingFor(k), bool2)
                elseif spec.delivery == "callback" then
                    tbl5[k] = prop
                    callbackFor(k)
                end
            end

            if arg1 ~= nil then
                for value, value2 in arg1 do
                    if tbl6.specs[value] ~= nil then
                        continue
                    end

                    if value2.delivery == "binding" then
                        forward(value, nil, bindingFor(value), bool2)
                    elseif value2.delivery == "callback" then
                        tbl5[value] = nil
                    end
                end
            end

            if tbl6.rows ~= nil then
                forward("rows", tbl6.rows, bindingFor("rows"), bool2)
            end

            if tbl6.reportSize ~= nil and var2 ~= nil and var4 ~= nil and var4.reportSize ~= tbl6.reportSize and sameState(var4, tbl6) then
                tbl6.reportSize(var2)
            end
            local spanState = tbl6.spanState
            if spanState == nil then
                return
            end

            local spanState2 = viewProps.spanState
            if spanState2 == nil then
                spanState2 = {}
                viewProps.spanState = spanState2
            end
            for value, value2 in spanState do
                local str1 = `spanState.{value}`
                local var5 = tbl3[str1]
                if var5 == nil then
                    local var6
                    var6, var5 = React.createBinding(value2(false))
                    spanState2[value] = var6
                    tbl3[str1] = var5
                end

                forward(str1, value2, var5, bool2)
            end
            setSpanState = tbl6.setSpanState
            if viewProps.setSpanState ~= nil then
                return
            end

            function viewProps.setSpanState(str1: string, arg2)
                if setSpanState ~= nil then
                    setSpanState(str1, arg2)
                end
            end
        end,
        disconnectAll = function()
            reportSize = nil
            if tbl3.testId ~= nil then
                tbl3.testId(nil)
            end
            for _, value in tbl4 do
                if value.disconnect ~= nil then
                    value.disconnect()
                end
            end
            table.clear(tbl4)
        end,
        getReporter = function()
            return getReporter
        end
    }
end

local function isState(specs, str1: string): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    local spec = specs[str1]
    return not (spec == nil) and spec.delivery == "state"
end

local function stateEquals(tbl2, arg1)
    if tbl2 == nil or arg1 == nil or tbl2.values.rowCapacity ~= arg1.values.rowCapacity then
        return false
    end
    for k, spec in tbl2.specs do
        if spec.delivery == "state" and not (isState(arg1.specs, k) and spec.equals(tbl2.values[k], arg1.values[k])) then
            return false
        end
    end
    for k, spec in arg1.specs do
        if spec.delivery == "state" and not isState(tbl2.specs, k) then
            return false
        end
    end
    return true
end

local function createViewType(view, bool1: boolean, arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    local bool2 = typeof(view) == "string"

    return ViewRecyclerReact.createRecyclableView(function(tbl2) -- name: RecycledViewHost
        local itemSignal = tbl2.itemSignal
        local var1 = React.useState(function()
            local wiring = createWiring(bool1, arg1)

            wiring.assign(itemSignal(false), false)
            return wiring
        end)

        local var2 = React.useMemo(function()
            return Signals.createComputed(function(arg2)
                local var2 = itemSignal(arg2)
                local values = {}
                for k, spec in var2.specs do
                    if spec.delivery ~= "state" then
                        continue
                    end

                    local prop = var2.props[k]
                    if spec.layout == "none" and Reactive.isBinding(prop) then
                        warnStateBinding(var2.kind, k)
                    end
                    values[k] = readState(prop, arg2)
                end

                values.rowCapacity = var2.rowCapacity
                return {
                    specs = var2.specs,
                    values = values
                }
            end, stateEquals)
        end, { itemSignal })
        local var3 = SignalsReact.useSignalState(var2)

        local var4 = ViewRecyclerReact.useRecyclingAssignment()
        React.useLayoutEffect(function()
            local effect = Signals.createEffect(function(arg2)
                if var4(arg2) == nil then
                    var1.disconnectAll()
                    return
                end
                var1.assign(itemSignal(arg2), true)
            end)

            return function()
                effect()
                var1.disconnectAll()
            end
        end, { itemSignal, var4 })

        React.useLayoutEffect(function()
            local var5 = itemSignal(false)
            if var5.diagnostics == nil then
                return
            end

            var5.diagnostics({ type = "viewRender", kind = var5.kind, key = var5.key })
        end)

        local var5 = table.clone(var1.viewProps)
        for value, value2 in var3.values do
            var5[value] = value2
        end
        local ref = React.useRef(nil)
        if bool2 then
            useTestId(var5.testId, { ref })
            var5.testId = nil
            var5.ref = ref
        end
        return React.createElement(
            ReportSizeContext.Provider,
            {
                value = var1.getReporter() or false
            },
            {
                View = React.createElement(view, var5)
            }
        )
    end)
end

local var1 = (setmetatable({}, { __mode = "k" }))
local var2 = (setmetatable({}, { __mode = "k" }))

return {
    getViewType = function(arg1)
        local var3 = if arg1.pool == nil then arg1 else arg1.pool
        local var4 = var1[var3]
        if var4 == nil then
            local var5 = if arg1.pool == nil then nil else pools.get(arg1.pool)

            if var5 ~= nil then
                var4 = createViewType(var5.view, var5.atomic, var5.specs)
                var2[var4] = table.concat(var5.names, "+")
            else
                local view = arg1.view
                local bool1 = not (arg1.measure == nil) and arg1.split == nil
                var4 = createViewType(view, bool1, nil)
                var2[var4] = arg1.name
            end
            var1[var3] = var4
        end
        return var4
    end,
    getName = function(arg1)
        return var2[arg1]
    end
}
