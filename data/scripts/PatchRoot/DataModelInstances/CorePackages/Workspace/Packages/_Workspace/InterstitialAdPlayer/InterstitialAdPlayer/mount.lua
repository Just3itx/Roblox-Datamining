-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:32:11Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CoreGui = game:GetService("CoreGui")

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local InterstitialAdPlayerParent = InterstitialAdPlayer.Parent

local Foundation = require(InterstitialAdPlayerParent.Foundation)
local React = require(InterstitialAdPlayerParent.React)
local ReactRoblox = require(InterstitialAdPlayerParent.ReactRoblox)

local AdSession = require(InterstitialAdPlayer.AdSession)
local Environment = require(InterstitialAdPlayer.Environment)
local InterstitialAdPlayerContainer = require(InterstitialAdPlayer.Player.InterstitialAdPlayerContainer)
local Providers = require(InterstitialAdPlayer.Providers)
local _types = require(InterstitialAdPlayer.types)

local function screenGui(screenGui2Name: string, displayOrder: number, screenInsets: Enum.ScreenInsets): ScreenGui -- Luacid: Inlined by compiler; 2 call sites recovered
    local screenGui2 = Instance.new("ScreenGui")
    screenGui2.Name = screenGui2Name
    screenGui2.DisplayOrder = displayOrder
    screenGui2.IgnoreGuiInset = true
    screenGui2.ResetOnSpawn = false
    screenGui2.ScreenInsets = screenInsets
    screenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui2.Parent = CoreGui
    return screenGui2
end

local function OverlayStyleLink(tbl1)
    local styleSheet = Foundation.Hooks.useStyleSheet()
    return ReactRoblox.createPortal(React.createElement("StyleLink", { StyleSheet = styleSheet }), tbl1.overlayGui)
end

local function missingField(config)
    if type(config.video) ~= "string" or config.video == "" then
        return "video"
    end

    if type(config.creativeAssetId) ~= "string" or config.creativeAssetId == "" then
        return "creativeAssetId"
    end
    local trackingData = config.trackingData

    return if type(trackingData) == "table"
        and type(trackingData.encryptedAdTrackingData) == "string"
        and trackingData.encryptedAdTrackingData ~= ""
        and type(trackingData.encryptionMetadata) == "string"
        and trackingData.encryptionMetadata ~= "" then nil else "trackingData"
end

return {
    mount = function(host)
        local var1 = missingField(host.config)
        if var1 then
            warn(`InterstitialAdPlayer: the ad has no valid {var1}, so it doesn't play`)
            host.reportResult(AdSession.Result.Failed, 0)
            host.reportReadyToEnter()
            return function() end
        end

        local screenGui2 = screenGui("InterstitialAdPlayer", 1, Enum.ScreenInsets.DeviceSafeInsets)
        local screenGui3 = screenGui("InterstitialAdOverlay", 2, Enum.ScreenInsets.None)

        local root = ReactRoblox.createRoot(screenGui2)
        root:render(
            React.createElement(Foundation.FoundationProvider, { overlayGui = screenGui3 }, {
                OverlayStyleLink = React.createElement(OverlayStyleLink, { overlayGui = screenGui3 }),
                Providers = React.createElement(
                    Providers,
                    nil,
                    {
                        Player = React.createElement(InterstitialAdPlayerContainer, { host = host, environment = Environment.default() })
                    }
                )
            })
        )
        return function()
            root:unmount()
            screenGui2:Destroy()
            screenGui3:Destroy()
        end
    end
}
