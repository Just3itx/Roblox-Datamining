-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:11:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent
local scriptParentParent = scriptParent.Parent

local ArgCheck = require(scriptParentParent.ArgCheck)
local AppCommonLib = require(scriptParentParent.AppCommonLib)
local isTenFootInterface = AppCommonLib.isTenFootInterface
local IsVRAppBuild = AppCommonLib.IsVRAppBuild

local AccountSettingsPage = require(scriptParent.AccountSettingsPage)
local WebViewWindow = require(scriptParent.WebViewWindow)

local function supportsWebViews()
    return require(scriptParentParent.UniversalAppPolicy).getAppFeaturePolicies().getWebViewSupport()
end

local function isInApp(): boolean
    return game.GameId == 0
end

local function getPresentation(tbl1)
    local internal = tbl1 and tbl1.internal

    if internal and internal.presentation then
        return internal.presentation
    end

    if (tbl1 and tbl1.isConsole or isTenFootInterface)() then
        return "QrCode"
    end

    if (tbl1 and tbl1.isXR or IsVRAppBuild)() then
        return "ExternalBrowser"
    end

    if (tbl1 and tbl1.supportsWebViews or supportsWebViews)() then
        return "Webview"
    end

    return "QrCode"
end

local function openExternalUrl(str1: string)
    local default = require(scriptParentParent.LinkingProtocol).LinkingProtocol.default
    default:openURL(str1):andThen(function(arg1)
        if arg1 == false then
            default:openURL(str1)
        end
    end)
end

local function openAccountSettings(arg1, tbl1, tbl2)
    ArgCheck.isType(tbl1, "table", "openAccountSettings options")
    local tbl3 = type(tbl1) ~= "table" and {} or tbl1
    ArgCheck.isNonEmptyString(tbl3.surfaceKey, "options.surfaceKey")

    local onClosed = tbl3.onClosed
    local presentation = getPresentation(tbl2)
    if presentation == "QrCode" then
        (tbl2 and tbl2.showQrCode or require(scriptParent.QrCodePresenter).show)(arg1, onClosed)
    elseif presentation == "ExternalBrowser" then
        (tbl2 and tbl2.openExternalUrl or openExternalUrl)(AccountSettingsPage.getUrl(arg1))
    else
        (tbl2 and tbl2.webViewWindow or WebViewWindow.getDefault()).open(
            AccountSettingsPage.getUrl(arg1),
            AccountSettingsPage.getTitle(arg1),
            {
                windowType = if (tbl2 and tbl2.isInApp or isInApp)() then "Fullscreen" else "Dialog",
                onClosed = onClosed
            }
        )
    end
end
return openAccountSettings
