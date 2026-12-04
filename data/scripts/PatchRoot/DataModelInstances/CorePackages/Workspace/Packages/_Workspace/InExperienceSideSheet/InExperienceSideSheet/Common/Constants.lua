-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:11:35Z
-- Luau bytecode version: 14 | Luau type version: 3
local InExperienceSideSheetParent = script:FindFirstAncestor("InExperienceSideSheet").Parent

local Constants = require(InExperienceSideSheetParent.InExperienceSideSheetStore.Constants)

return {
    TweenDuration = 0.35,
    MenuScreenMargin = 20,
    NominalSideSheetWidth = 320,
    MinMenuWidthBesideSideSheet = 200,
    SideSheetDisplayOrder = Constants.SideSheetDisplayOrder,
    WindowBesideSideSheetDisplayOrder = Constants.WindowBesideSideSheetDisplayOrder,
    PurchasePromptDisplayOrder = Constants.PurchasePromptDisplayOrder,
    PurchasePromptTooltipDisplayOrder = Constants.PurchasePromptTooltipDisplayOrder,
    IntegrationIds = Constants.IntegrationIds,
    LocalizationKeys = {
        QuitButton = "Feature.SettingsHub.Label.QuitButton",
        QuitConfirmation = "Feature.SettingsHub.Label.QuitConfirmation",
        LogoutButton = "Feature.SettingsHub.Label.LogoutButton",
        LogoutConfirmation = "Feature.SettingsHub.Label.LogoutConfirmation",
        Resume = "InGame.HelpMenu.Resume"
    },
    SessionActionButtonNames = { SwitchServer = "SwitchServerButton" }
}
