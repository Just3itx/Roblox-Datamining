-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:12:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local AppStorageService = game:GetService("AppStorageService")

local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)

local SpawnEffectTooltipApp = require(script.SpawnEffectTooltipApp)

local num1 = game:DefineFastInt("SpawnEffectTooltipDelaySeconds", 3)

local num2 = game:DefineFastInt("SpawnEffectTooltipMaxPollSeconds", 60)

local function hasSeenTooltip(): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    local success, result = pcall(function(): string
        return AppStorageService:GetItem("HasSeenFirstSpawnEffect")
    end)
    return success and result == "true"
end

local function markTooltipSeen() -- Luacid: Inlined by compiler; 1 call site recovered
    pcall(function()
        AppStorageService:SetItem("HasSeenFirstSpawnEffect", "true")
        AppStorageService:Flush()
    end)
end

local function showToast()
    local spawnEffectTooltip = Instance.new("ScreenGui")
    spawnEffectTooltip.Name = "SpawnEffectTooltip"
    spawnEffectTooltip.ResetOnSpawn = false
    spawnEffectTooltip.DisplayOrder = 10
    spawnEffectTooltip.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    spawnEffectTooltip.Parent = CoreGui

    local root = ReactRoblox.createRoot(spawnEffectTooltip)
    markTooltipSeen()

    root:render(
        React.createElement(Foundation.FoundationProvider, {
            colorMode = Foundation.Enums.ColorMode.Dark
        }, {
            App = React.createElement(SpawnEffectTooltipApp, {
                onDismissed = function()
                    task.defer(function()
                        root:unmount()
                        spawnEffectTooltip:Destroy()
                    end)
                end
            })
        })
    )
end

local function init()
    if not (game:GetEngineFeature("SpawnEffectPlayedSignal") and game:GetEngineFeature("HasSeenFirstSpawnEffect")) then
        return
    end

    local localPlayer = Players.LocalPlayer
    if not localPlayer
        or not game:GetEngineFeature("ReadHasRobloxSubscriptionLua")
        or not localPlayer.HasRobloxSubscription
        or hasSeenTooltip()
    then
        return
    end

    local function hasSpawnEffectPlayed() -- Luacid: Inlined by compiler; 1 call site recovered
        return localPlayer:HasSpawnEffectPlayed()
    end

    task.spawn(function()
        local num3 = 0

        while not hasSpawnEffectPlayed() do
            if num2 <= num3 then
                return
            end
            task.wait(0.5)
            num3 += 0.5
        end

        task.delay(num1, function()
            if not hasSeenTooltip() then
                showToast()
            end
        end)
    end)
end

return init
