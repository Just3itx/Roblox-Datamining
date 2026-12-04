-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent
local scriptParentParent = scriptParent.Parent

local React = require(scriptParentParent.React)
local CoreGuiCommon = require(scriptParentParent.CoreGuiCommon)
local HelpPageContainer = require(scriptParent.Components.HelpPageContainer)
local KeybindContextProvider = require(scriptParent.Context.KeybindContextProvider)
local FFlagHelpPageGamepadScroll = require(scriptParent.Flags.FFlagHelpPageGamepadScroll)
local useGamepadStickScroll = CoreGuiCommon.Hooks.useGamepadStickScroll

local function _createPageView(tbl1)
    if FFlagHelpPageGamepadScroll then
        local scrollingFrameRef = React.useRef(tbl1.scrollingFrame)
        useGamepadStickScroll(
            {
                actionName = "RbxHelpPageGamepadStickScroll",
                scrollingFrameRef = scrollingFrameRef,
                enabled = true
            }
        )
    end

    return React.createElement(KeybindContextProvider, nil, { HelpPageContainer = React.createElement(HelpPageContainer) })
end

return _createPageView
