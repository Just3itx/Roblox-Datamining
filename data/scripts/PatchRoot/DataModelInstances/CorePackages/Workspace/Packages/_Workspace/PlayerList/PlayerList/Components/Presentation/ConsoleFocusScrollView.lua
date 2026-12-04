-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:51:40Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParentParent = script.Parent.Parent.Parent
local scriptParentParentParentParent = scriptParentParentParent.Parent

local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")

local React = require(scriptParentParentParentParent.React)
local CoreGuiCommon = require(scriptParentParentParentParent.CoreGuiCommon)
local SignalsReact = require(scriptParentParentParentParent.SignalsReact)
local Foundation = require(scriptParentParentParentParent.Foundation)
local _LeaderboardStore = require(scriptParentParentParentParent.LeaderboardStore)

local ScrollView = Foundation.ScrollView

local PlayerListVisibilityStore = require(scriptParentParentParent.Common.PlayerListVisibilityStore)
local PlayerContextualMenuStore = require(scriptParentParentParent.Common.PlayerContextualMenuStore)
local TeamListView = require(scriptParentParentParent.Components.Presentation.TeamListView)
local useGamepadStickScroll = CoreGuiCommon.Hooks.useGamepadStickScroll
local FFlagFixLeaderboardFocusError = require(scriptParentParentParent.Flags.FFlagFixLeaderboardFocusError)

local function isGamepad(): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return UserInputService:GetLastInputType().Name:find("Gamepad") ~= nil
end

local function ConsoleFocusScrollView(tbl1)
    local var1 = React.useRef(nil)
    local ref = React.useRef(nil)

    local var3 = React.useRef(nil)

    local var4 = SignalsReact.useSignalState(PlayerListVisibilityStore.getEffectiveVisible)
    local bool1 = SignalsReact.useSignalState(PlayerContextualMenuStore.getMenuData) ~= nil

    local enabled = var4 and not bool1
    local allTeams = tbl1.allTeams
    local bool2 = if tbl1.isGamepadOverride ~= nil then tbl1.isGamepadOverride else not not isGamepad()
    local scrollingFrameRef = tbl1.scrollViewProps.scrollingFrameRef
    local var2 = React.useCallback(function(current)
        var3.current = current
        if typeof(scrollingFrameRef) == "function" then
            scrollingFrameRef(current)
        elseif scrollingFrameRef ~= nil then
            scrollingFrameRef.current = current
        end
    end, { var3, scrollingFrameRef })

    useGamepadStickScroll({
        actionName = "RbxPlayerListReskinGamepadStickScroll",
        scrollingFrameRef = if FFlagFixLeaderboardFocusError then var3 else ref,
        enabled = enabled,
        contextActionServiceOverride = tbl1.contextActionServiceOverride,
        runServiceOverride = tbl1.runServiceOverride
    })

    local var7 = React.useRef(Enum.OverrideMouseIconBehavior.None)
    local var8 = React.useRef(nil)
    local var9 = React.useRef(false)
    local var10 = React.useRef(false)

    local function restoreHud() -- Luacid: Inlined by compiler; 2 call sites recovered
        if not var10.current then
            return
        end
        UserInputService.OverrideMouseIconBehavior = var7.current
        var7.current = Enum.OverrideMouseIconBehavior.None
        local selectedCoreObject = GuiService.SelectedCoreObject
        if selectedCoreObject and ref.current and selectedCoreObject:IsDescendantOf(ref.current) then
            GuiService.SelectedCoreObject = var8.current
        end
        var8.current = nil
        var10.current = false
        var9.current = false
    end

    local function releaseRosterSelection() -- Luacid: Inlined by compiler; 2 call sites recovered
        local selectedCoreObject = GuiService.SelectedCoreObject
        if selectedCoreObject and ref.current and selectedCoreObject:IsDescendantOf(ref.current) then
            GuiService.SelectedCoreObject = nil
        end
        var9.current = false
    end

    React.useEffect(function()
        if not var4 then
            restoreHud()
            return function() end
        elseif bool1 then
            releaseRosterSelection()
            return function() end
        else
            if not var9.current and bool2 and var1.current then
                if not var10.current then
                    var8.current = GuiService.SelectedCoreObject
                    var7.current = UserInputService.OverrideMouseIconBehavior
                    var10.current = true
                end
                GuiService.SelectedCoreObject = var1.current
                UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
                var9.current = true
            end

            return function()
                if not PlayerListVisibilityStore.getEffectiveVisible(false) then
                    restoreHud()
                elseif PlayerContextualMenuStore.getMenuData(false) ~= nil then
                    releaseRosterSelection()
                end
            end
        end
    end, { var4, bool1, bool2 })

    React.useEffect(function()
        if not (enabled and bool2 and var1.current) then
            return
        end

        if var9.current then
            GuiService.SelectedCoreObject = var1.current
            return
        end

        if not var10.current then
            var8.current = GuiService.SelectedCoreObject
            var7.current = UserInputService.OverrideMouseIconBehavior
            var10.current = true
        end
        GuiService.SelectedCoreObject = var1.current
        UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
        var9.current = true
    end, { enabled, allTeams, bool2 })

    React.useEffect(function()
        if not enabled then
            return function() end
        end
        ContextActionService:BindCoreAction("RbxPlayerListReskinGamepadClose", function(_, userInputState, _)
            if userInputState ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            PlayerContextualMenuStore.closeContextMenu()
            PlayerListVisibilityStore.setVisible(false)
            return Enum.ContextActionResult.Sink
        end, false, Enum.KeyCode.ButtonB)
        return function()
            ContextActionService:UnbindCoreAction("RbxPlayerListReskinGamepadClose")
        end
    end, { enabled })

    local leaderboardStore = tbl1.leaderboardStore
    local statColumns = tbl1.statColumns
    local statWidth = tbl1.statWidth
    local rowHeight = tbl1.rowHeight
    local columnHeaderHeight = tbl1.columnHeaderHeight
    local hasNonNeutralTeams = tbl1.hasNonNeutralTeams
    local localPlayer = tbl1.localPlayer
    local onActivated = tbl1.onActivated

    local tbl2 = {}
    for k, allTeam in pairs(allTeams) do
        if allTeam then
            table.insert(tbl2, k)
        end
    end
    table.sort(tbl2, function(arg1, arg2): boolean
        if arg1 == "Neutral" and arg2 ~= "Neutral" then
            return false
        end

        if arg2 == "Neutral" and arg1 ~= "Neutral" then
            return true
        end
        local allTeam = allTeams[arg1]
        local allTeam2 = allTeams[arg2]
        local var11 = if allTeam and allTeam.order then allTeam.order(false) else 0
        local var12 = if allTeam2 and allTeam2.order then allTeam2.order(false) else 0

        if var11 == var12 then
            return tostring(arg1) < tostring(arg2)
        end

        return var11 < var12
    end)

    local bool3 = false
    local tbl3 = {}
    for _, value in ipairs(tbl2) do
        local teamEntry = allTeams[value]
        local var11 = teamEntry and teamEntry.players and next(teamEntry.players.getAllData(false)) ~= nil
        local var12 = nil
        if not bool3 and var11 then
            var12 = var1
            bool3 = true
        end

        tbl3[`Team_{tostring(value)}`] = React.createElement(TeamListView, {
            teamEntry = teamEntry,
            isNeutral = value == "Neutral",
            hasNonNeutralTeams = hasNonNeutralTeams,
            leaderboardStore = leaderboardStore,
            statColumns = statColumns,
            statWidth = statWidth,
            rowHeight = rowHeight,
            columnHeaderHeight = columnHeaderHeight,
            onActivated = onActivated,
            localPlayer = localPlayer,
            firstRowRefForward = var12
        })
    end

    local var11 = table.clone(tbl1.scrollViewProps)
    var11.ref = ref
    if FFlagFixLeaderboardFocusError then
        var11.scrollingFrameRef = var2
    end

    return React.createElement(ScrollView, var11, tbl3)
end

return ConsoleFocusScrollView
