-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:12:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Settings = CoreGui:WaitForChild("RobloxGui").Modules.Settings
local Utility = require(Settings.Utility)
local Theme = require(Settings.Theme)
local onAccountManagementButtonActivated = require(Settings.onAccountManagementButtonActivated)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local uDim2 = UDim2.new(0.6, -10, 0, 35)
local uDim2_2 = UDim2.new(0.4, 10, 0.5, 0)

return function(arg1, arg2, arg3, arg4)
    local var1, var2, var3 = Utility:MakeStyledButton(
        "AccountManagementButton",
        RobloxTranslator:FormatByKey("CommonUI.Messages.Action.View"),
        uDim2,
        function()
            onAccountManagementButtonActivated(arg3, arg4)
        end,
        arg1
    )

    var2.Font = Theme.font(Enum.Font.SourceSans)
    var1.Size = uDim2
    var1.AnchorPoint = Vector2.new(0, 0.5)
    var1.Position = uDim2_2

    arg1.AccountManagementFrame = Utility:AddNewRowObject(
        arg1,
        RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AccountManagement"),
        var1,
        nil,
        nil,
        RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AccountManagementDescription")
    )
    arg1.AccountManagementFrame.LayoutOrder = arg2.AccountManagementFrame
    var3(arg1.AccountManagementFrame)

    return arg1.AccountManagementFrame, var1
end
