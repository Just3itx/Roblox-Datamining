-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:38Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")

local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local doesMenuPageCloseSideSheet = require(InExperienceSideSheet.Utils.doesMenuPageCloseSideSheet)

return function(tbl1)
    registerInGameMenuPeoplePageActions.registerCloseMenuShownBesideSideSheet(function()
        if not tbl1:GetVisibility() then
            return
        end

        local sideSheetConfigStore = GetSideSheetConfigStore(false)
        local sideSheetVisibility = getSideSheetVisibility(false)

        if sideSheetVisibility then
            if not getHasRoomForPeoplePage() then
                return
            end
        elseif not sideSheetConfigStore.getIsMenuShownBesideSideSheet(false) then
            return
        end

        local pages = tbl1.Pages
        local currentPage = if pages then pages.CurrentPage else nil
        local pageName = if currentPage then currentPage.Page.Name else nil
        sideSheetConfigStore.setIsMenuShownBesideSideSheet(false)
        if doesMenuPageCloseSideSheet(pageName) then
            return
        end

        sideSheetConfigStore.setDidSideSheetOpenWithPeoplePage(false)
        if sideSheetVisibility then
            tbl1:ReplaceWithWindowBesideSideSheet()
            return
        end

        tbl1:CloseForSideSheet()
    end)
end
