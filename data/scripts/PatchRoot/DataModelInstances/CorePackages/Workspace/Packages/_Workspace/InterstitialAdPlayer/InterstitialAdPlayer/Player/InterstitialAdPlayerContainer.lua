-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:41:14Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local InterstitialAdPlayerParent = InterstitialAdPlayer.Parent

local React = require(InterstitialAdPlayerParent.React)

local InterstitialAdPlayerView = require(InterstitialAdPlayer.Player.InterstitialAdPlayerView)
local useInterstitialAdPlayerViewModel = require(InterstitialAdPlayer.Player.useInterstitialAdPlayerViewModel)

local function InterstitialAdPlayerContainer(arg1)
    local var1 = useInterstitialAdPlayerViewModel(arg1)
    return React.createElement(InterstitialAdPlayerView, var1)
end

return InterstitialAdPlayerContainer
