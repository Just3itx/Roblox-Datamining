-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T19:52:14Z
-- Luau bytecode version: 14 | Luau type version: 3
local CorePackages = game:GetService("CorePackages")

local CoreScriptsInitializer = require(CorePackages.Workspace.Packages.CoreScriptsInitializer)
require(CorePackages.Packages.UIBlox).init(CoreScriptsInitializer.UIBloxInGameConfig)

local InterstitialAdPlayer = require(CorePackages.Workspace.Packages.InterstitialAdPlayer)

local ad, userId, finished, visibilityChanged, experience, screenOrientationRequested = ...

InterstitialAdPlayer.mount(
    InterstitialAdPlayer.createEngineHost({
        ad = ad,
        userId = userId,
        experience = experience,
        finished = finished,
        visibilityChanged = visibilityChanged,
        screenOrientationRequested = screenOrientationRequested
    })
)
