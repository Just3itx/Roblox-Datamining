-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:44Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")

local ControlState = require(Foundation.Enums.ControlState)
local _Tokens = require(Foundation.Providers.Style.Tokens)
local _Types = require(Foundation.Components.Types)
local blendColors = require(Foundation.Utility.blendColors)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local mapBindable = require(Foundation.Utility.mapBindable)

local function getSolidColor(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    return mapBindable(arg1, function(arg2)
        return {
            Color3 = arg2.Color3,
            Transparency = 0
        }
    end)
end

local function getStateOverlay(arg1, arg2)
    if arg2 ~= ControlState.Hover and arg2 ~= ControlState.Pressed and arg2 ~= ControlState.SelectedPressed then
        return nil
    end
    local stateLayerStyle = getStateLayerStyle(arg1, nil, arg2)

    if stateLayerStyle.Color3 == nil then
        return nil
    end

    return {
        Color3 = stateLayerStyle.Color3,
        Transparency = stateLayerStyle.Transparency or 0
    }
end

local function getBlendedSurface(arg1, stateOverlay) -- Luacid: Inlined by compiler; 1 call site recovered
    return mapBindable(arg1, function(arg2)
        return blendColors(arg2, stateOverlay)
    end)
end

local function getIndicatorRing(arg1, arg2, num1: number?, bool1: boolean, bool2: boolean, arg3)
    if num1 ~= nil and not bool1 then
        return arg2, nil
    end
    if num1 == nil then
        bool2 = false
    end

    local var1 = if bool2 then arg1.Color.Shift.Shift_200 else arg2
    local stateOverlay = getStateOverlay(arg1, arg3)
    if stateOverlay ~= nil then
        var1 = getBlendedSurface(var1, stateOverlay)
    end

    if bool2 then
        return var1, (getSolidColor(arg2))
    end

    return var1, nil
end

return getIndicatorRing
