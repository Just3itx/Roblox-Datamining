-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:51:50Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Shared = require(script.Parent.Parent.Shared)
local Colors = require(script.Parent.Colors)

return function(scale)
    local var1 = Shared.Tokens(scale)
    local var2 = Shared.Typography(scale)
    return {
        Assets = {
            App = { BackgroundImage = "themes/halloween2026_app_background" },
            TopBar = { CenterImage = nil },
            Wordmark = {
                Height = 20 * scale,
                Image = "themes/default_top_bar_wordmark",
                Tinted = true
            }
        },
        Color = Shared.withExtended(Colors.Dark()),
        Config = {
            ColorMode = { Name = "Dark", IsDark = "true", IsLight = "false" },
            Text = {
                Font = "rbxasset://fonts/families/BuilderSans.json",
                Interval = 5.04 * scale,
                InverseScale = 50 / 63,
                NominalScale = 1.26,
                Scale = scale
            },
            Theme = {
                Name = "Halloween2026",
                Text = {
                    Font = "rbxasset://fonts/families/BuilderSans.json",
                    FontWeight = {
                        FontWeight_300 = "Light",
                        FontWeight_400 = "Regular",
                        FontWeight_500 = "Medium",
                        FontWeight_600 = "SemiBold",
                        FontWeight_700 = "Bold",
                        FontWeight_800 = "ExtraBold"
                    },
                    NominalScale = 1.26
                },
                IsClassic = "false",
                IsDefault = "false",
                IsFoundation = "false",
                IsKids = "false",
                IsUIBlox = "false"
            },
            UI = { Interval = 4, Scale = scale, StrokeBase = 1 }
        },
        DarkMode = Colors.Dark(),
        Ease = var1.Ease,
        FontSize = var2.FontSize,
        FontWeight = var2.FontWeight,
        Gap = var1.Gap,
        Gutter = var1.Gutter,
        IconSize = var1.IconSize,
        InputSize = var1.InputSize,
        Inverse = Colors.Light(),
        LetterSpacing = var1.LetterSpacing,
        LightMode = Colors.Light(),
        LineHeight = var2.LineHeight,
        Margin = var1.Margin,
        Padding = var1.Padding,
        Platform = var1.Platform,
        Radius = var1.Radius,
        Size = var1.Size,
        Stroke = var1.Stroke,
        Time = var1.Time,
        ToggleSize = var1.ToggleSize,
        Typography = var2.Typography
    }
end
