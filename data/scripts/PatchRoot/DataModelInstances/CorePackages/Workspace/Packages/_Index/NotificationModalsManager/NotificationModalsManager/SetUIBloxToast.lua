-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:11:24Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local ReactRoblox = require(scriptParentParent.ReactRoblox)
local React = require(scriptParentParent.React)
local UIBlox = require(scriptParentParent.UIBlox)
local FFlagKeepSideSheetOpenBesideMenu = require(scriptParentParent.SharedFlags.FFlagKeepSideSheetOpenBesideMenu)

local Toast = UIBlox.App.Dialog.Toast

local LocalizationService = game:GetService("LocalizationService")
local Localization = require(scriptParentParent.InExperienceLocales).Localization
local LocalizationProvider = require(scriptParentParent.Localization).LocalizationProvider
local StyleProviderWithDefaultTheme = require(scriptParentParent.Style).StyleProviderWithDefaultTheme

local root = nil

local function func1(toastContent)
    return React.createElement(
        LocalizationProvider,
        {
            localization = Localization.new(LocalizationService.RobloxLocaleId)
        },
        {
            StyleProvider = React.createElement(StyleProviderWithDefaultTheme, {}, {
                ToastWrapper = React.createElement(
                    "ScreenGui",
                    {
                        IgnoreGuiInset = true,
                        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                        ResetOnSpawn = false,
                        DisplayOrder = 12
                    },
                    {
                        Toast = React.createElement(Toast, { duration = 3, toastContent = toastContent })
                    }
                )
            })
        }
    )
end

local function func2(tbl1)
    return React.createElement(
        LocalizationProvider,
        {
            localization = Localization.new(LocalizationService.RobloxLocaleId)
        },
        {
            StyleProvider = React.createElement(StyleProviderWithDefaultTheme, {}, {
                ToastWrapper = React.createElement(
                    "ScreenGui",
                    {
                        IgnoreGuiInset = true,
                        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                        ResetOnSpawn = false,
                        DisplayOrder = tbl1.displayOrder or 12
                    },
                    {
                        Toast = React.createElement(Toast, { duration = 3, toastContent = tbl1.toastContent })
                    }
                )
            })
        }
    )
end

return function(toastContent, displayOrder: number?)
    if not root then
        local uiBloxToast = Instance.new("Folder")
        uiBloxToast.Name = "UIBloxToast"
        uiBloxToast.Parent = game:GetService("CoreGui")
        root = ReactRoblox.createRoot(uiBloxToast)
    end

    if not FFlagKeepSideSheetOpenBesideMenu then
        root:render(React.createElement(func1, toastContent))
        return
    end

    root:render(React.createElement(func2, { toastContent = toastContent, displayOrder = displayOrder }))
end
