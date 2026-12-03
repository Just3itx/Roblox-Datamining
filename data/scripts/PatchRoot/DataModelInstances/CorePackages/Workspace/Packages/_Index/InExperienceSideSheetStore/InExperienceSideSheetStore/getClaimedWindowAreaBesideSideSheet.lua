-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:32:04Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local InExperienceSideSheetStoreParent = InExperienceSideSheetStore.Parent

local _Signals = require(InExperienceSideSheetStoreParent.Signals)

local GetSideSheetStore = require(InExperienceSideSheetStore.Stores.GetSideSheetStore)
local _Types = require(InExperienceSideSheetStore.Types)

return function(integrationId: string, arg1)
    local sideSheetStore = GetSideSheetStore(false)
    if sideSheetStore.getWindowShownBesideSideSheet(arg1) ~= integrationId then
        return nil
    end
    local claimedWindowArea = sideSheetStore.getClaimedWindowArea(arg1)
    return if claimedWindowArea == nil or claimedWindowArea.integrationId ~= integrationId then nil else claimedWindowArea.area
end
