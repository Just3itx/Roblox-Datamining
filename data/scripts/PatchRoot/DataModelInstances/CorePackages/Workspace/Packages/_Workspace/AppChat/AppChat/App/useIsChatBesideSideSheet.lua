-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:31:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChatParent = script:FindFirstAncestor("AppChat").Parent

local useSignalState = require(AppChatParent.SignalsReact).useSignalState
local FFlagKeepSideSheetOpenBesideMenu = require(AppChatParent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu

local function useIsChatBesideSideSheet(): boolean
    if not FFlagKeepSideSheetOpenBesideMenu then
        return false
    end

    local connectDropdown = require(AppChatParent.InExperienceSideSheetStore.Constants).IntegrationIds.ConnectDropdown

    local getWindowShownBesideSideSheet = require(AppChatParent.InExperienceSideSheetStore.windowShownBesideSideSheet).getWindowShownBesideSideSheet

    return useSignalState(getWindowShownBesideSideSheet) == connectDropdown
end

return useIsChatBesideSideSheet
