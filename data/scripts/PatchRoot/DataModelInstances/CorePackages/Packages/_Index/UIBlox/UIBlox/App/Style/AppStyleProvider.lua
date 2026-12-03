-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:21:35Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent
local scriptParentParentParent = scriptParent.Parent.Parent
local getTextSizeOffset = require(scriptParentParentParent.Utility.getTextSizeOffset)

local scriptParentParentParentParent = scriptParentParentParent.Parent
local React = require(scriptParentParentParentParent.React)
local Roact = require(scriptParentParentParentParent.Roact)
local Cryo = require(scriptParentParentParentParent.Cryo)

local Foundation = require(scriptParentParentParentParent.Foundation)
local FoundationProvider = Foundation.FoundationProvider

local useTokens = Foundation.Hooks.useTokens
local Object = require(scriptParentParentParentParent.LuauPolyfill).Object

local getThemeFromName = require(scriptParent.Themes.getThemeFromName)
local getFontFromName = require(scriptParent.Fonts.getFontFromName)
local Constants = require(scriptParent.Constants)
local _StyleTypes = require(script.Parent.StyleTypes)
local Tokens = require(script.Parent.Tokens)
local StyleContext = require(scriptParentParentParent.Core.Style.StyleContext)
local Logger = require(scriptParentParentParent.Logger)
local UIBloxConfig = require(scriptParentParentParent.UIBloxConfig)

local getTokens = Tokens.getTokens
local getFoundationTokens = Tokens.getFoundationTokens
local Mappers = Tokens.Mappers
local foundationSurfaceTokensDiffer = require(script.Parent.foundationSurfaceTokensDiffer)

local tbl1 = {
    dark = Foundation.Enums.Theme.Dark,
    light = Foundation.Enums.Theme.Light
}

local tbl2 = {
    themeName = Constants.DefaultThemeName,
    fontName = Constants.DefaultFontName,
    deviceType = Constants.DefaultDeviceType,
    settings = Constants.DefaultSettings
}

local function deriveStyle(deviceType, arg1, num1: number?, arg2)
    local bool1 = arg2.Config ~= nil
    local tokens = getTokens(deviceType, arg1, num1)
    local foundationTokens = getFoundationTokens(deviceType, arg1)
    local var1 = if bool1 then Cryo.Dictionary.join(foundationTokens, arg2) else foundationTokens
    local var2 = Mappers.mapColorTokensToFoundation(tokens, var1)

    local theme = Mappers.mapThemeToFoundation(getThemeFromName(arg1), if bool1 then arg2 else foundationTokens)

    local addFoundationFlatKeys = Mappers.addFoundationFlatKeys

    if not bool1 then
        arg2 = foundationTokens
    end

    return {
        tokens = addFoundationFlatKeys(var2, arg2),
        theme = theme,
        foundationTokens = foundationTokens
    }
end

local var1 = (setmetatable({}, { __mode = "k" }))
local tbl3 = {}

local function getSharedDerivedStyle(deviceType, arg1, num1: number?, arg2)
    local var2 = if arg2.Config == nil then tbl3 else arg2
    local tbl4 = var1[var2]
    if tbl4 == nil then
        tbl4 = {}
        var1[var2] = tbl4
    end
    local str1 = `{arg1}|{deviceType}|{num1}`
    local var3 = tbl4[str1]
    if var3 == nil then
        var3 = deriveStyle(deviceType, arg1, num1, arg2)
        tbl4[str1] = var3
    end
    return var3
end

local function AppStyleProvider(tbl4)
    local var2 = Object.assign({}, tbl2, tbl4.style)
    local var3, var4 = React.useState(var2.themeName)
    local scale = var2.settings and var2.settings.scale
    local textSizeOffset, var6 = React.useState(0)
    local var7 = useTokens()
    local bool1 = var7.Config ~= nil
    local var8 = if UIBloxConfig.shareDerivedStyleTokens then getSharedDerivedStyle(var2.deviceType, var3, scale, var7) else deriveStyle(var2.deviceType, var3, scale, var7)
    local foundationTokens = var8.foundationTokens
    local theme = var8.theme
    local tokens = var8.tokens

    local style = {
        Font = getFontFromName(var2.fontName, tokens),
        Theme = theme,
        Tokens = tokens,
        Settings = var2.settings
            and {
                PreferredTransparency = var2.settings.preferredTransparency,
                ReducedMotion = var2.settings.reducedMotion,
                PreferredTextSize = var2.settings.preferredTextSize,
                Scale = var2.settings.scale
            }
            or Constants.DefaultSettings
    }

    local var9 = React.useRef(false)
    React.useEffect(function()
        var9.current = true
        var4(var2.themeName)
        return function()
            var9.current = false
        end
    end, { var9, var2.themeName, var4 })

    React.useEffect(function()
        local var10, var11 = getTextSizeOffset(tokens.Typography.BodyLarge.Font)
        if var10 then
            var6(var11)
        end
    end, { var2.settings.preferredTextSize })

    local updateTheme = React.useCallback(function(_, arg1)
        if var9.current then
            var4(arg1)
        end
    end, { var9, var4 })

    local themeName = React.useMemo(function()
        if var3:lower() == Constants.ThemeName.Dark:lower() then
            return Constants.ThemeName.Dark
        end

        if var3:lower() == Constants.ThemeName.Light:lower() then
            return Constants.ThemeName.Light
        end

        return Constants.DefaultThemeName
    end, { var3 })

    local element = React.createElement(StyleContext.Provider, {
        value = {
            style = style,
            updateTheme = updateTheme,
            derivedValues = { textSizeOffset = textSizeOffset },
            styleMetadata = {
                ThemeName = themeName,
                HasSurfaceOverrides = if bool1 then foundationSurfaceTokensDiffer(foundationTokens, var7) else false
            }
        }
    }, Roact.oneChild(tbl4.children))

    if bool1 then
        return element
    end

    if _G.ENVIRONMENT ~= "PRODUCTION" and (_G.ENVIRONMENT == "DEVELOPMENT" or _G.__DEV__) then
        local scriptParentParentParent2 = script.Parent.Parent.Parent
        local var12 = scriptParentParentParent2:FindFirstAncestor("Packages") or scriptParentParentParent2:FindFirstAncestor("CorePackages")

        if not (var12
            and var12:FindFirstChild("Dev")
            and var12.Dev:FindFirstChild("JestGlobals")
            and pcall(require, var12.Dev.JestGlobals)) then
            Logger:warning(
                debug.traceback(
                    "FoundationProvider not found. Please ensure that the FoundationProvider is present in the component tree."
                )
            )
        end
    end

    return React.createElement(
        FoundationProvider,
        {
            theme = tbl1[var3:lower()],
            device = var2.deviceType,
            preferences = var2.settings
        },
        element
    )
end

return AppStyleProvider
