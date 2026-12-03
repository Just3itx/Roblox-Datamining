-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:11:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CorePackages = game:GetService("CorePackages")

local AccountSettingsEntryPoints = require(CorePackages.Workspace.Packages.AccountSettingsEntryPoints)

return function(callback: ((...any) -> (...any))?, tbl1)
    (tbl1 and tbl1.openAccountSettings or AccountSettingsEntryPoints.openAccountSettings)(
        AccountSettingsEntryPoints.Page.AccountDataDeactivationAndDeletion,
        { surfaceKey = "InExperienceSettings" }
    )

    if callback then
        callback("account_management", "", "pressed")
    end
end
