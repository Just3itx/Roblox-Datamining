-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:32:10Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local InExperienceSideSheetStoreParent = InExperienceSideSheetStore.Parent

local Signals = require(InExperienceSideSheetStoreParent.Signals)
local FFlagKeepSideSheetOpenBesideMenu = require(InExperienceSideSheetStoreParent.SharedFlags.FFlagKeepSideSheetOpenBesideMenu)

local _Types = require(InExperienceSideSheetStore.Types)

local function isSameClaimedWindowArea(arg1, arg2): boolean
    if arg1 == nil or arg2 == nil then
        return arg1 == arg2
    end
    return arg1.integrationId == arg2.integrationId
        and arg1.area.position == arg2.area.position
        and arg1.area.size == arg2.area.size
end

local function createSideSheetStore()
    local getWindowShownBesideSideSheet, var2 = Signals.createSignal(nil)

    local getClaimedWindowArea, setClaimedWindowArea = Signals.createSignal(nil, isSameClaimedWindowArea)

    return {
        getWindowShownBesideSideSheet = getWindowShownBesideSideSheet,
        setWindowShownBesideSideSheet = function(arg1)
            if FFlagKeepSideSheetOpenBesideMenu then
                var2(arg1)
            end
        end,
        getClaimedWindowArea = getClaimedWindowArea,
        setClaimedWindowArea = setClaimedWindowArea
    }
end

return createSideSheetStore
