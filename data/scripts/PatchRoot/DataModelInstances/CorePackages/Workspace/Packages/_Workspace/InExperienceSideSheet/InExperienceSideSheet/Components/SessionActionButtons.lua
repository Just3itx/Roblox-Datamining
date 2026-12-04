-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:11:36Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local InExperienceSideSheetParent = InExperienceSideSheet.Parent

local React = require(InExperienceSideSheetParent.React)
local _Signals = require(InExperienceSideSheetParent.Signals)
local SignalsReact = require(InExperienceSideSheetParent.SignalsReact)

local View = require(InExperienceSideSheetParent.Foundation).View

local SharedFlags = require(InExperienceSideSheetParent.SharedFlags)
local FFlagEnableWhatsNew = SharedFlags.FFlagEnableWhatsNew
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local isPioneerLaunch = require(InExperienceSideSheetParent.PioneerUtils).isPioneerLaunch
local WhatsNewAnchor = if FFlagEnableWhatsNew then require(InExperienceSideSheetParent.WhatsNew).WhatsNewAnchor else nil
local GetSessionActionButtonsStore = require(InExperienceSideSheet.Stores.GetSessionActionButtonsStore)
local FFlagPioneerSwitchServerNextToRespawn = require(InExperienceSideSheet.Flags).FFlagPioneerSwitchServerNextToRespawn
local _Types = require(InExperienceSideSheet.Common.Types)

local buildSessionActionButtonLayout = require(InExperienceSideSheet.Utils.buildSessionActionButtonLayout)

local function getSessionActionButtonConfigs(arg1)
    local sessionActionButtonConfigs = GetSessionActionButtonsStore(arg1).sessionActionButtonConfigs
    if not (FFlagShowSwitchServerButton or isPioneerLaunch() and FFlagPioneerSwitchServerNextToRespawn) then
        return sessionActionButtonConfigs
    end

    local sessionActionButtonConfigs2 = {}
    for _, sessionActionButtonConfig in sessionActionButtonConfigs do
        if sessionActionButtonConfig.getIsHidden == nil or not sessionActionButtonConfig.getIsHidden(arg1) then
            table.insert(sessionActionButtonConfigs2, sessionActionButtonConfig)
        end
    end

    return sessionActionButtonConfigs2
end

return React.memo(function(tbl1) -- name: SessionActionButtons
    local var1 = SignalsReact.useSignalState(getSessionActionButtonConfigs)
    local tbl2

    if FFlagShowSwitchServerButton or not isPioneerLaunch() or FFlagPioneerSwitchServerNextToRespawn then
        tbl2 = var1
    else
        tbl2 = {}
        for _, value in var1 do
            if value.getIsHidden == nil or not value.getIsHidden() then
                table.insert(tbl2, value)
            end
        end
    end
    local sessionActionButtonLayout = buildSessionActionButtonLayout(tbl2)

    local sessionActions = React.createElement(
        View,
        {
            tag = "col gap-small size-full-0 auto-y",
            LayoutOrder = tbl1.layoutOrder
        },
        sessionActionButtonLayout
    )

    if not FFlagEnableWhatsNew then
        return sessionActions
    end

    return React.createElement(
        WhatsNewAnchor,
        {
            anchorId = "LeaveRespawn",
            LayoutOrder = tbl1.layoutOrder
        },
        { SessionActions = sessionActions }
    )
end)
