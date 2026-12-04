-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:01:27Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local scriptParentParentParent = scriptParentParent.Parent

local React = require(scriptParentParentParent.React)
local Style = require(scriptParentParentParent.Style)

local UiModeBrandThemeContext = Style.UiModeBrandThemeContext

local _AppHeaderBarClassicThemeBackground = require(script.Parent.Parent.Components.AppHeaderBarClassicThemeBackground)

local FFlagAppNavBarPerItemThemeOverride = require(scriptParentParentParent.SharedFlags).FFlagAppNavBarPerItemThemeOverride
local FFlagClassicThemeHeaderGradientFromTokens = require(scriptParentParent.Flags.FFlagClassicThemeHeaderGradientFromTokens)

local tbl1 = {
    Classic_light = {
        centerImage = "rbxasset://textures/ui/LuaApp/graphic/starburst_center_classic_light.png",
        gradientColor = if FFlagClassicThemeHeaderGradientFromTokens then nil else Color3.fromHex("#CDECFF")
    },
    Classic_dark = {
        centerImage = "rbxasset://textures/ui/LuaApp/graphic/starburst_center_classic_dark.png",
        gradientColor = if FFlagClassicThemeHeaderGradientFromTokens then nil else Color3.fromHex("#042349")
    }
}

local function useClassicThemeHeaderBackgroundConfig()
    if not FFlagAppNavBarPerItemThemeOverride then
        return nil
    end

    local var1 = React.useContext(Style.AppearanceContext).theme:lower()

    local foundationThemeName = React.useContext(UiModeBrandThemeContext).foundationThemeName

    return tbl1[`{foundationThemeName}_{var1}`]
end

return useClassicThemeHeaderBackgroundConfig
