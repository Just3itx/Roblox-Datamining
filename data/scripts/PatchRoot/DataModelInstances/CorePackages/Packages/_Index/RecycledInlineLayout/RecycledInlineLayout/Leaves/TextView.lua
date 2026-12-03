-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local Foundation = require(RecycledInlineLayoutParent.Foundation)
local React = require(RecycledInlineLayoutParent.React)

local RichText = require(RecycledInlineLayout.Utils.RichText)
local TextBase = require(RecycledInlineLayout.Leaves.TextBase)
local useTestId = require(RecycledInlineLayout.Utils.useTestId)

return React.memo(function(arg1) -- name: TextView
    local var1 = TextBase.foundationProps(arg1, Foundation.Hooks.useTokens())
    var1.Size = UDim2.fromScale(1, 1)
    local ref = TextBase.useLineHeight(arg1.fontStyle)
    var1.ref = ref
    useTestId(arg1.testId, { ref })

    local var3 = React.joinBindings({ text = arg1.Text, tags = arg1.EngineTags, markup = arg1.Markup })
    var1.Text = var3:map(function(arg2)
        if arg2.markup ~= nil then
            return arg2.markup
        end
        return RichText.format(arg2.text or "", arg2.tags)
    end)
    var1.RichText = var3:map(function(arg2)
        return arg2.markup ~= nil or RichText.hasTags(arg2.tags)
    end)
    local strokeStyle = arg1.strokeStyle
    var1.children = {
        Stroke = React.createElement("UIStroke", {
            Enabled = strokeStyle:map(function(arg2): boolean
                return arg2 ~= nil
            end),
            Color = strokeStyle:map(function(arg2)
                if arg2 and arg2.Color3 then
                    return arg2.Color3
                end

                return Color3.new(0, 0, 0)
            end),
            Transparency = strokeStyle:map(function(arg2)
                return if arg2 and arg2.Transparency then arg2.Transparency else 0
            end),
            Thickness = arg1.strokeThickness:map(function(num1: number?): number
                return num1 or 1
            end)
        })
    }
    return React.createElement(Foundation.Text, var1)
end)
