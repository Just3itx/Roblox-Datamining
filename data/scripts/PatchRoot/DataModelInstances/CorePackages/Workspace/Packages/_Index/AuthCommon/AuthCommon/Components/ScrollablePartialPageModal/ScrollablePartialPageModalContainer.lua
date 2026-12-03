-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:31:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AuthCommonParent = script:FindFirstAncestor("AuthCommon").Parent

local React = require(AuthCommonParent.React)

local ScrollablePartialPageModalView = require(script.Parent.ScrollablePartialPageModalView)
local useScrollablePartialPageModalViewModel = require(script.Parent.useScrollablePartialPageModalViewModel)

local function ScrollablePartialPageModalContainer(arg1)
    local var1 = useScrollablePartialPageModalViewModel(arg1)
    return React.createElement(ScrollablePartialPageModalView, var1)
end

return ScrollablePartialPageModalContainer
