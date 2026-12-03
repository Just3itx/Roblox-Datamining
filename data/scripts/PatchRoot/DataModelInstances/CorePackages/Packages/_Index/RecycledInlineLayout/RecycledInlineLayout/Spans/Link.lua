-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local Foundation = require(RecycledInlineLayoutParent.Foundation)
local React = require(RecycledInlineLayoutParent.React)

local Toolkit = require(RecycledInlineLayout.Toolkit)

local var1 = Toolkit.defineDecoration({
    name = "LinkDecoration",
    view = React.memo(function(arg1) -- name: LinkDecorationView
        local setSpanState = arg1.setSpanState
        local hover = Foundation.Hooks.useTokens().Color.State.Hover

        local var1 = React.useRef(0)

        local var2 = React.useCallback(function()
            local var2 = var1
            var2.current += 1
            setSpanState("hovered", true)
        end, { setSpanState })
        local var3 = React.useCallback(function()
            local var3 = var1
            var3.current = math.max(var1.current - 1, 0)
            setSpanState("hovered", var1.current > 0)
        end, { setSpanState })

        local current = React.useRef({}).current
        for i = #current + 1, arg1.rowCapacity or 1 do
            current[i] = React.createRef()
        end
        Toolkit.Utils.useTestId(arg1.testId, current, arg1.rows:map(function(tbl1): number
            return if tbl1 then #tbl1 else 0
        end))

        local backgroundTransparency = arg1.spanState.hovered:map(function(arg2)
            return if arg2 then hover.Transparency else 1
        end)
        local tbl1 = ({})
        for i = 1, arg1.rowCapacity or 1 do
            local var5 = arg1.rows:map(function(tbl2)
                return tbl2 and tbl2[i]
            end)
            local str1 = `Row{i}`

            tbl1[str1] = React.createElement("TextButton", {
                ref = current[i],
                Text = "",
                AutoButtonColor = false,
                BorderSizePixel = 0,
                BackgroundColor3 = hover.Color3,
                BackgroundTransparency = backgroundTransparency,
                Visible = var5:map(function(arg2): boolean
                    return arg2 ~= nil
                end),
                Position = var5:map(function(arg2): UDim2
                    if arg2 then
                        return UDim2.fromOffset(arg2.position.X, arg2.position.Y)
                    end

                    return UDim2.new()
                end),
                Size = var5:map(function(arg2): UDim2
                    if arg2 then
                        return UDim2.fromOffset(arg2.size.X, arg2.size.Y)
                    end

                    return UDim2.new()
                end),
                [React.Event.Activated] = arg1.onActivated,
                [React.Event.MouseEnter] = var2,
                [React.Event.MouseLeave] = var3
            })
        end
        return React.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, tbl1)
    end)
})
local Link, definition = Toolkit.defineSpan({
    name = "Link",
    props = {
        onActivated = { layout = "none", delivery = "callback" },
        textStyle = { layout = "none", delivery = "binding" }
    },
    inherit = { "textStyle" },
    state = { hovered = false },
    decoration = var1
})

return { Link = Link, LinkDecoration = var1, definition = definition }
