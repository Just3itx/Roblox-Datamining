-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:02:32Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local IntegrationIds = InExperienceSideSheet.Constants.IntegrationIds
local GameInviteModalManager = require(CorePackages.Workspace.Packages.GameInvite).GameInviteModalManager
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)

local Service = require(Chrome.Service)

return function()
    InExperienceSideSheet.registerInGameMenuPeoplePageActions.registerCloseWindowShownBesideSideSheet(function()
        local windowShownBesideSideSheet = InExperienceSideSheet.getWindowShownBesideSideSheet(false)
        if windowShownBesideSideSheet == nil then
            return
        end

        InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
        if windowShownBesideSideSheet == IntegrationIds.InviteFriends then
            GameInviteModalManager:closeModal()
            return
        end

        if windowShownBesideSideSheet == IntegrationIds.ConnectDropdown then
            if InExperienceAppChatModal:getVisible() then
                InExperienceAppChatModal.default:setVisible(false)
            end
        elseif Service:integrations()[windowShownBesideSideSheet] ~= nil and Service:isWindowOpen(windowShownBesideSideSheet) then
            Service:toggleWindow(windowShownBesideSideSheet)
        end
    end)
end
