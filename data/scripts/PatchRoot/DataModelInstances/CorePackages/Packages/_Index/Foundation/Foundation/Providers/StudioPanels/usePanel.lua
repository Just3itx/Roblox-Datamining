-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:41:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)
local ReactUtils = require(FoundationParent.ReactUtils)

local Flags = require(Foundation.Utility.Flags)
local _StudioUri = require(Foundation.Utility.Plugin.StudioUri)

local _Types = require(script.Parent.Types)

local function usePanel(tbl1)
    local var1 = React.useRef(nil)
    local var2 = ReactUtils.useRefToState({
        anchorUri = tbl1.anchorUri,
        position = tbl1.position,
        depth = tbl1.depth,
        parentPopoverId = tbl1.parentPopoverId,
        isFocusable = if Flags.FoundationPopoverPluginFocusable then tbl1.isFocusable else nil,
        initialSize = if Flags.FoundationPopoverPluginPoolReclaim then tbl1.initialSize else nil
    })

    local var3 = React.useRef(tbl1.onClose)
    var3.current = tbl1.onClose

    local var4 = React.useRef(tbl1.registerPanelAsync)
    var4.current = tbl1.registerPanelAsync
    local var5 = if Flags.FoundationPopoverPluginSettleRenders then React.useRef(nil) else nil
    local var6

    if Flags.FoundationPopoverPluginSettleRenders then
        local var7, var8 = React.useState(false)

        local var9 = React.useCallback(function()
            var8(true)
            var3.current()
        end, {})

        local var10, var11 = React.useState(nil)
        local var12 = tbl1.isOpen and not var7
        React.useEffect(function()
            if not var12 then
                if var1.current then
                    var1.current()
                    var1.current = nil
                end
                var5.current = nil
                var11(nil)
                return nil
            end

            local current = var2.current
            local var13 = task.spawn(function()
                local success, result, result2 = pcall(
                    var4.current,
                    current.anchorUri,
                    current.position,
                    var9,
                    current.depth,
                    current.parentPopoverId,
                    if Flags.FoundationPopoverPluginFocusable then current.isFocusable else nil,
                    if Flags.FoundationPopoverPluginPoolReclaim then current.initialSize else nil
                )

                if not success then
                    var11(nil)
                    return
                end
                var1.current = result2
                var5.current = {
                    anchorUri = current.anchorUri,
                    position = current.position
                }
                var11(result)
            end)
            return function()
                task.cancel(var13)
            end
        end, { var12 })

        if not var7 then
            var6 = var10
        else
            var6 = nil
        end
        React.useEffect(function()
            if not tbl1.isOpen then
                var8(false)
            end
        end, { tbl1.isOpen })
    else
        local var7, var8 = React.useState(false)

        local var9 = React.useCallback(function()
            var8(true)
            var3.current()
        end, {})

        local var10 = ReactUtils.useAsync(function()
            if not tbl1.isOpen or var7 then
                if var1.current then
                    var1.current()
                    var1.current = nil
                end

                return nil
            end

            local var10, current = var4.current(
                var2.current.anchorUri,
                var2.current.position,
                var9,
                var2.current.depth,
                var2.current.parentPopoverId,
                if Flags.FoundationPopoverPluginFocusable then var2.current.isFocusable else nil,
                if Flags.FoundationPopoverPluginPoolReclaim then var2.current.initialSize else nil
            )

            var1.current = current
            return var10
        end, { tbl1.isOpen, var2, var7 })

        if not var7 and var10.status == "ok" then
            var6 = var10.value
        else
            var6 = nil
        end
        React.useEffect(function()
            if not tbl1.isOpen then
                var8(false)
            end
        end, { tbl1.isOpen })
    end

    if Flags.FoundationPopoverPluginSettleRenders then
        React.useEffect(function()
            if not var6 then
                return nil
            end

            local current = var5.current
            if current and current.anchorUri == tbl1.anchorUri and current.position == tbl1.position then
                return nil
            end
            var5.current = {
                anchorUri = tbl1.anchorUri,
                position = tbl1.position
            }

            local var7 = task.spawn(function()
                var6.updateAsync({
                    targetWidgetUri = tbl1.anchorUri,
                    targetAnchorPoint = tbl1.position.targetAnchorPoint,
                    subjectAnchorPoint = tbl1.position.subjectAnchorPoint,
                    offset = tbl1.position.offset
                })
            end)
            return function()
                task.cancel(var7)
            end
        end, { var6, tbl1.anchorUri, tbl1.position })
    else
        ReactUtils.useAsync(function()
            if var6 then
                var6.updateAsync({
                    targetWidgetUri = tbl1.anchorUri,
                    targetAnchorPoint = tbl1.position.targetAnchorPoint,
                    subjectAnchorPoint = tbl1.position.subjectAnchorPoint,
                    offset = tbl1.position.offset
                })
            end

            return nil
        end, { var6, tbl1.anchorUri, tbl1.position })
    end

    React.useEffect(function()
        return function()
            if var1.current then
                var1.current()
            end
        end
    end, {})

    return var6
end

return usePanel
