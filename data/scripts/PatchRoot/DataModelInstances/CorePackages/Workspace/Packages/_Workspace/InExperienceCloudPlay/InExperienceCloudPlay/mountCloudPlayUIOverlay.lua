-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local InExperienceCloudPlayParent = InExperienceCloudPlay.Parent

local Foundation = require(InExperienceCloudPlayParent.Foundation)
local Localization = require(InExperienceCloudPlayParent.InExperienceLocales).Localization
local LocalizationProvider = require(InExperienceCloudPlayParent.Localization).LocalizationProvider
local React = require(InExperienceCloudPlayParent.React)
local ReactRoblox = require(InExperienceCloudPlayParent.ReactRoblox)
local TransientUIOverlay = require(InExperienceCloudPlayParent.TransientUIOverlay)
local RestyleTimeLimitSnackbar = require(InExperienceCloudPlay.Components.RestyleTimeLimitSnackbar)
local showUnsuccessfulJoinSnackbar = require(InExperienceCloudPlay.showUnsuccessfulJoinSnackbar)

local displayOrder = game:DefineFastInt("CloudPlayUIOverlayDisplayOrder", 6)

local function mountCloudPlayUIOverlay()
    local inExperienceCloudPlay = Instance.new("Folder")
    inExperienceCloudPlay.Name = "InExperienceCloudPlay"
    inExperienceCloudPlay.Parent = CoreGui

    local localization = Localization.new(LocalizationService.RobloxLocaleId)
    local root = ReactRoblox.createRoot(inExperienceCloudPlay)
    root:render(
        React.createElement(LocalizationProvider, { localization = localization }, {
            Foundation = React.createElement(Foundation.FoundationProvider, {
                colorMode = Foundation.Enums.ColorMode.Dark
            }, {
                OverlayScreen = React.createElement(TransientUIOverlay.OverlayScreen, { displayOrder = displayOrder }),
                RestyleTimeLimitSnackbar = React.createElement(RestyleTimeLimitSnackbar)
            })
        })
    )
    showUnsuccessfulJoinSnackbar(localization)

    return root
end

return mountCloudPlayUIOverlay
