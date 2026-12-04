-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:31:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InterstitialAdPlayerParent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local Foundation = require(InterstitialAdPlayerParent.Foundation)
local React = require(InterstitialAdPlayerParent.React)
local ReactOtter = require(InterstitialAdPlayerParent.ReactOtter)

local Icon = Foundation.Icon
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences

local tbl1 = { frequency = 4, dampingRatio = 1 }
local tbl2 = {
    duration = 0.15,
    easingStyle = Enum.EasingStyle.Quad
}

local function PlaybackToggleIndicator(tbl3)
    local var1 = useTokens()
    local reducedMotion = usePreferences().reducedMotion
    local var2, var3 = React.useState(false)
    local var4, var5 = ReactOtter.useAnimatedBinding(0)

    React.useEffect(function()
        if tbl3.toggleCount == 0 then
            return
        end

        var3(true)
        local var6 = if reducedMotion then ReactOtter.instant(1) else ReactOtter.spring(1, tbl1)
        var5(var6)
        local var7 = task.delay(0.8, function()
            local var7 = if reducedMotion then ReactOtter.instant(0) else ReactOtter.ease(0, tbl2)
            var5(var7)
        end)
        local var8 = task.delay(0.9500000000000001, function()
            var3(false)
        end)
        return function()
            task.cancel(var7)
            task.cancel(var8)
        end
    end, { tbl3.toggleCount, reducedMotion })

    if not var2 then
        return nil
    end

    return React.createElement(View, {
        tag = "position-center-center anchor-center-center",
        Size = UDim2.fromOffset(64, 64),
        scale = var4:map(function(num1: number): number
            return num1 * 0.25 + 0.75
        end),
        ZIndex = 3
    }, {
        Circle = React.createElement(View, {
            tag = "row align-x-center align-y-center size-full radius-circle clip bg-over-media-0",
            GroupTransparency = var4:map(function(num1: number): number
                return 1 - num1
            end)
        }, {
            Glyph = React.createElement(Icon, {
                name = if tbl3.isPlaying then "pause-large" else "play-large",
                size = IconSize.Large,
                style = var1.Color.Content.Emphasis
            })
        })
    })
end

return PlaybackToggleIndicator
