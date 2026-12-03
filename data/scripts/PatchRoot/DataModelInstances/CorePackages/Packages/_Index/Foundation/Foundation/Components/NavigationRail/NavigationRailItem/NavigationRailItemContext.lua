-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:50Z
-- Luau bytecode version: 14 | Luau type version: 3
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local _Types = require(Foundation.Components.Types)

return React.createContext({
    backgroundStyle = nil,
    collapseProgress = nil,
    heldWidth = nil,
    isResizing = nil,
    isTargetCollapsed = nil,
    railWidth = nil
})
