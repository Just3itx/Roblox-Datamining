-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:11:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CorePackages = game:GetService("CorePackages")

local FFlagEnablePioneerIGMAccountSection = require(script.Parent.FFlagEnablePioneerIGMAccountSection)
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch

return function(func1: ((...any) -> (...any))?)
    return FFlagEnablePioneerIGMAccountSection and (func1 or isPioneerLaunch)()
end
