-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:41:19Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local LocalizationService = game:GetService("LocalizationService")

local InterstitialAdPlayerParent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local FocusNavigationUtils = require(InterstitialAdPlayerParent.FocusNavigationUtils)
local InExperienceLocales = require(InterstitialAdPlayerParent.InExperienceLocales)
local Localization = require(InterstitialAdPlayerParent.Localization)
local React = require(InterstitialAdPlayerParent.React)
local ReactFocusNavigation = require(InterstitialAdPlayerParent.ReactFocusNavigation)

local function Providers(tbl1)
    local localization = React.useState(function()
        return InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
    end)
    local value = React.useState(function()
        return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
    end)
    React.useEffect(function()
        return function()
            value:teardown()
        end
    end, { value })

    return React.createElement(Localization.LocalizationProvider, { localization = localization }, {
        FocusNavigation = React.createElement(
            ReactFocusNavigation.FocusNavigationContext.Provider,
            { value = value },
            {
                Surfaces = React.createElement(FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider, nil, tbl1.children)
            }
        )
    })
end

return Providers
