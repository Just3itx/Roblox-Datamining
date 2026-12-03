-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:22:07Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FoundationParent = script:FindFirstAncestor("Foundation").Parent

local React = require(FoundationParent.React)

local function SizeAnchor()
    return React.createElement("Frame", { Size = UDim2.new(), BackgroundTransparency = 1 })
end

return SizeAnchor
