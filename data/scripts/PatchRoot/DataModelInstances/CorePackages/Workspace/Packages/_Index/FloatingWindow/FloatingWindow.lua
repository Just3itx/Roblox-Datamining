-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local Behaviors = require(script.Behaviors)
local Corner = require(script.Corner)
local Edge = require(script.Edge)
local PlacementKind = require(script.PlacementKind)
local _Types = require(script.Types)
return {
    Behaviors = Behaviors,
    Corner = Corner,
    Edge = Edge,
    PlacementKind = PlacementKind,
    Window = require(script.Window),
    ["jest.config"] = script["jest.config"]
}
