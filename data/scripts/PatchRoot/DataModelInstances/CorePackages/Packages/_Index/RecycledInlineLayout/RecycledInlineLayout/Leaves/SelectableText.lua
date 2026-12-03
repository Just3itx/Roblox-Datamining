-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local Foundation = require(RecycledInlineLayoutParent.Foundation)
local React = require(RecycledInlineLayoutParent.React)
local Signals = require(RecycledInlineLayoutParent.Signals)

local Toolkit = require(RecycledInlineLayout.Toolkit)

local TextLeaf = Toolkit.TextLeaf

local function clearSelection(current) -- Luacid: Inlined by compiler; 1 call site recovered
    if current == nil then
        return
    end
    if current:IsFocused() then
        current:ReleaseFocus()
    end
    current.SelectionStart = -1
    current.CursorPosition = -1
end

local SelectableText, definition = Toolkit.defineLeaf({
    name = "SelectableText",
    view = React.memo(function(arg1) -- name: SelectableTextView
        local ref = React.useRef(nil)

        local var2 = Toolkit.Utils.useRecyclingAssignment()
        React.useLayoutEffect(function()
            local var3 = nil
            return Signals.createEffect(function(arg2)
                local var4 = var2(arg2)
                local key = if var4 then var4.key else nil

                if key == nil or var3 ~= nil and key ~= var3 then
                    clearSelection(ref.current)
                end
                var3 = key or var3
            end)
        end, { var2 })

        Toolkit.Utils.useTestId(arg1.testId, { ref })

        local var3 = TextLeaf.styleProps(arg1, Foundation.Hooks.useTokens())
        var3.BackgroundTransparency = 1
        var3.BorderSizePixel = 0
        var3.Size = UDim2.fromScale(1, 1)
        var3.Text = arg1.Text
        var3.TextEditable = false
        var3.ClearTextOnFocus = false
        var3.TextWrapped = false
        var3.RichText = false
        var3.ref = ref
        return React.createElement("TextBox", var3)
    end),
    props = {
        Text = { layout = "split", delivery = "binding" },
        fontStyle = { layout = "measure", delivery = "binding" },
        SplitBy = { layout = "measure", delivery = "binding" },
        textStyle = { layout = "none", delivery = "binding" }
    },
    measure = TextLeaf.measure,
    split = TextLeaf.split,
    canForceSplit = true,
    trimStart = TextLeaf.trimStart,
    trimEnd = TextLeaf.trimEnd
})

return { SelectableText = SelectableText, definition = definition }
