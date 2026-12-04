-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:21:30Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GuiService = game:GetService("GuiService")

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local InExperienceSideSheetParent = InExperienceSideSheet.Parent

local Signals = require(InExperienceSideSheetParent.Signals)

local FFlagKeepSideSheetOpenBesideMenu = require(InExperienceSideSheet.Flags).FFlagKeepSideSheetOpenBesideMenu
local num1 = game:DefineFastInt("MaxIGMBackgroundTransparencyPercent", 30)

local function createSideSheetConfigStore()
    local getBackgroundTransparency, var2 = Signals.createSignal(0)
    local getSideSheetDrawerWidth, setSideSheetDrawerWidth = Signals.createSignal(0)
    local getIsPeoplePageOpen, setIsPeoplePageOpen = Signals.createSignal(false)
    local getDidSideSheetOpenWithPeoplePage, setDidSideSheetOpenWithPeoplePage = Signals.createSignal(false)
    local var9, var10, getWindowShownBesideSideSheet, setWindowShownBesideSideSheet

    if FFlagKeepSideSheetOpenBesideMenu then
        var9, var10 = Signals.createSignal(false)
        local var11 = require(InExperienceSideSheetParent.InExperienceSideSheetStore.GetSideSheetStore)(false)
        getWindowShownBesideSideSheet = var11.getWindowShownBesideSideSheet
        setWindowShownBesideSideSheet = var11.setWindowShownBesideSideSheet
    else
        var9 = nil
        var10 = nil
        getWindowShownBesideSideSheet = nil
        setWindowShownBesideSideSheet = nil
    end

    local function updateBackgroundTransparency() -- Luacid: Inlined by compiler; 2 call sites recovered
        return var2(GuiService.PreferredTransparency * num1 / 100)
    end

    updateBackgroundTransparency()

    local connection = GuiService:GetPropertyChangedSignal("PreferredTransparency"):Connect(function()
        updateBackgroundTransparency()
    end)

    return {
        getBackgroundTransparency = getBackgroundTransparency,
        getSideSheetDrawerWidth = getSideSheetDrawerWidth,
        setSideSheetDrawerWidth = setSideSheetDrawerWidth,
        getIsPeoplePageOpen = getIsPeoplePageOpen,
        setIsPeoplePageOpen = setIsPeoplePageOpen,
        getDidSideSheetOpenWithPeoplePage = getDidSideSheetOpenWithPeoplePage,
        setDidSideSheetOpenWithPeoplePage = setDidSideSheetOpenWithPeoplePage,
        getIsMenuShownBesideSideSheet = var9,
        setIsMenuShownBesideSideSheet = var10,
        getWindowShownBesideSideSheet = getWindowShownBesideSideSheet,
        setWindowShownBesideSideSheet = setWindowShownBesideSideSheet,
        cleanUp = function()
            connection:Disconnect()
        end
    }
end
return createSideSheetConfigStore
