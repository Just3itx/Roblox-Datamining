-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local LocalizationService = game:GetService("LocalizationService")

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local InExperienceCloudPlayParent = InExperienceCloudPlay.Parent

local Foundation = require(InExperienceCloudPlayParent.Foundation)
local InExperienceLocales = require(InExperienceCloudPlayParent.InExperienceLocales)
local TransientUIOverlay = require(InExperienceCloudPlayParent.TransientUIOverlay)
local CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)
local FFlagLuaAppCloudClientRobloxRealityNameParam = require(InExperienceCloudPlay.Flags.FFlagLuaAppCloudClientRobloxRealityNameParam)
local FStringLuaAppCloudClientRobloxRealityName = require(InExperienceCloudPlay.Flags.FStringLuaAppCloudClientRobloxRealityName)

local num1 = game:DefineFastInt("CloudPlayUnsupportedFeatureSnackbarSeconds", 4)

local tbl1 = {
    Captures = "Feature.CloudClient.Label.CaptureUnavailableCloudPlay",
    SelfView = "Feature.CloudClient.Label.SelfViewUnavailableCloudPlay"
}

local tbl2 = {
    Captures = "Feature.CloudClient.Label.CaptureUnavailableRobloxReality",
    SelfView = "Feature.CloudClient.Label.SelfViewUnavailableRobloxReality"
}

local tbl3 = {
    Captures = "Feature.CloudClient.Label.CaptureUnavailableRobloxRealityV2",
    SelfView = "Feature.CloudClient.Label.SelfViewUnavailableRobloxRealityV2"
}

local tbl4 = { Captures = "capture", SelfView = "self_view" }

local function showUnsupportedFeatureSnackbar(str1: string)
    local cloudClientService = getCloudClientService()
    local tbl5 = if cloudClientService and cloudClientService.IsRobloxRealityEnvironment then tbl2 else tbl1
    local localization = InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)

    TransientUIOverlay.displaySnackbar({
        kind = "snackbar",
        title = if FFlagLuaAppCloudClientRobloxRealityNameParam and tbl5 == tbl2 then localization:Format(tbl3[str1], { productName = FStringLuaAppCloudClientRobloxRealityName }) else localization:Format(tbl5[str1]),
        icon = Foundation.Enums.IconName.TriangleExclamation
    }, num1)
    CloudPlayTelemetry.logUnsupportedFeatureShown(tbl4[str1])
end

return showUnsupportedFeatureSnackbar
