-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:21:38Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local scriptParentParentParentParentParent = scriptParentParent.Parent.Parent.Parent
local Foundation = require(scriptParentParentParentParentParent.Foundation)
local RbxDesignFoundationsV1 = require(scriptParentParentParentParentParent.RbxDesignFoundationsV1)
local Constants = require(scriptParentParent.Constants)

local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device

local function createFoundationTokens(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    return function(num1: number)
        return Foundation.Utility.getTokens(arg1, Device.Desktop, num1)
    end
end

return {
    GetTokenGenerators = function(arg1)
        local var1 = arg1:lower()

        if var1 == Constants.ThemeName.Dark:lower() then
            return RbxDesignFoundationsV1.tokens.Common.Builder.Dark
        end

        if var1 == Constants.ThemeName.Light:lower() then
            return RbxDesignFoundationsV1.tokens.Common.Builder.Light
        end

        return nil
    end,
    GetFoundationTokens = function(arg1)
        local var1 = arg1:lower()

        if var1 == Constants.ThemeName.Dark:lower() then
            return createFoundationTokens(ColorMode.Dark)
        elseif var1 == Constants.ThemeName.Light:lower() then
            return createFoundationTokens(ColorMode.Light)
        end
        return nil
    end
}
