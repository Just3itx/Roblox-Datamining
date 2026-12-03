-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:01:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local ChatUIPrimitivesParent = ChatUIPrimitives.Parent
local React = require(ChatUIPrimitivesParent.React)
local Foundation = require(ChatUIPrimitivesParent.Foundation)

local FFlagExpChatIdentityDisplayColor = require(ChatUIPrimitives.Flags.FFlagExpChatIdentityDisplayColor)
local _Types = require(script.Parent.Parent.Types)

local function useIdentityNameStyle(arg1)
    local default = Foundation.Hooks.useTokens().Color.Content.Default
    local var1 = React.useMemo(function()
        return arg1:map(function(arg2)
            return if arg2 and arg2.displayColor then {
                Color3 = arg2.displayColor,
                Transparency = default.Transparency
            } else default
        end)
    end, { arg1, default })
    return if FFlagExpChatIdentityDisplayColor then var1 else nil
end

return useIdentityNameStyle
