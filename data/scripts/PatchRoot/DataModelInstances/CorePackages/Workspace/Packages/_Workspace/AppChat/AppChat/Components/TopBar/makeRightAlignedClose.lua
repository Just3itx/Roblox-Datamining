-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChatParent = script:FindFirstAncestor("AppChat").Parent

local Foundation = require(AppChatParent.Foundation)
local React = require(AppChatParent.React)

local function makeRightAlignedClose(func1: ((...any) -> (...any))?, func2: (...any) -> (...any))
    return function()
        local content = if func1 then func1() else nil

        if not content then
            return func2()
        end

        return React.createElement(Foundation.View, {
            tag = "row align-y-center gap-xsmall auto-xy"
        }, {
            Actions = React.createElement(
                Foundation.View,
                { tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 1 },
                { Content = content }
            ),
            CloseButton = React.createElement(Foundation.View, { tag = "auto-xy", LayoutOrder = 2 }, { Button = func2() })
        })
    end
end
return makeRightAlignedClose
