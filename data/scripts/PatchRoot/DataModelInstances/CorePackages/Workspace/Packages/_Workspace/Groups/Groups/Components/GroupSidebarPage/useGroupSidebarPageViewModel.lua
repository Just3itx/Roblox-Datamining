-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:42:04Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Groups = script:FindFirstAncestor("Groups")
local GroupsParent = Groups.Parent

local React = require(GroupsParent.React)
local Navigation = require(GroupsParent.Navigation)
local Signals = require(GroupsParent.Signals)
local SignalsReact = require(GroupsParent.SignalsReact)
local SduiSharedUtilities = require(GroupsParent.SduiSharedUtilities)
local Display = require(GroupsParent.Display)
local DataHydration = require(GroupsParent.DataHydration)
local FFlagEnableGroupOverviewPane = require(GroupsParent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagDataHydrationStaleTime = require(GroupsParent.SharedFlags).FFlagDataHydrationStaleTime
local constants = require(Groups.Common.constants)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useIsCompactTouch = require(Groups.Hooks.useIsCompactTouch)
local useOnChange = require(Groups.Hooks.useOnChange)
local GroupSidebarContext = require(Groups.Contexts.GroupSidebarContext)
local groupSidebarActions = require(Groups.Navigation.groupSidebarActions)
local groupDestinations = require(Groups.Navigation.groupDestinations)
local getGroupTabUrl = require(Groups.Common.getGroupTabUrl)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local getGroupSduiPageConfig2 = getGroupSduiPageConfig.getGroupSduiPageConfig
local fetchGroupSduiPage = require(Groups.Common.fetchGroupSduiPage)
local getSidebarEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
local useLocalization = require(GroupsParent.Localization).Hooks.useLocalization
local TextKeys = require(Groups.Common.TextKeys)
local getGroupPostsUrl = require(Groups.Common.getGroupPostsUrl)
local GroupsRoutes = require(Groups.Navigation.GroupsRoutes)
local getSidebarWidth = require(script.Parent.getSidebarWidth)
local _createGroupSidebarState = require(Groups.Stores.createGroupSidebarState)

local function requestFor(arg1, arg2, tbl1, str1: string?)
    if not getGroupSduiPageConfig.isValidGroupId(str1) then
        str1 = nil
    end

    local groupId = if arg1.groupId and arg2.isVisiting(arg1.groupId, false) then arg1.groupId else str1
    local var2 = SduiSharedUtilities.getSduiApiStore().getInputData(
        arg1.configKey,
        getSidebarEntryIdentifier(arg1.configKey, false),
        false
    )

    if var2 and groupId then
        local initiallyExpandedGroupId = var2.initially_expanded_group_id
        if initiallyExpandedGroupId
            and initiallyExpandedGroupId ~= groupId
            and not arg2.hasEntryExpansion
            and arg2.expanded(false)[`group:{initiallyExpandedGroupId}`] == nil
        then
            arg2.setExpanded(`group:{initiallyExpandedGroupId}`, true)
        end
    end

    tbl1.current = var2 and str1 and (var2.selected_group_id ~= str1 or tbl1.current == str1) and str1 or nil

    if groupId == nil or groupId == arg1.groupId then
        return arg1
    end
    local var3 = table.clone(arg1)
    var3.groupId = groupId
    return var3
end

local computed = Signals.createComputed(function(arg1)
    return getSidebarWidth(Display.GetDisplayStore(arg1).getViewportSize(arg1).X)
end)

local computed2 = Signals.createComputed(function(arg1)
    return DataHydration.Group.getGroupInfoStore(arg1).membershipChangeCount(arg1)
end)

local signal = Signals.createSignal(0)

local _GroupSidebarPageView = require(script.Parent.GroupSidebarPageView)

local function fetchRefresh(arg1)
    local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(arg1.surfaceKey)
    loadTimer.start("refresh")
    local var1 = fetchGroupSduiPage(arg1, loadTimer, true)
    var1:finally(loadTimer.logRefreshComplete)
    return var1
end

local function sendCounted(configKey: string, arg1, arg2)
    local var1 = sidebarChangeCounts.countForRequest(configKey)
    return arg1(arg2):andThen(function()
        sidebarChangeCounts.markFetched(configKey, var1)
    end, function() end), var1 == nil
end

local function useGroupSidebarPageViewModel()
    local var1 = useGroupsWrapperContext()
    local var2 = Navigation.useNavigation()
    local routeName = Navigation.useRouteName()
    local var4 = React.useContext(GroupSidebarContext)
    assert(var4, "Community sidebar requires its page provider")
    local var5 = useLocalization({ title = TextKeys.HeadingGroups, create = TextKeys.ActionCreateGroup })

    local isCompactTouch = useIsCompactTouch()
    local sidebarWidth = SignalsReact.useSignalState(computed)
    local showOverview = FFlagEnableGroupOverviewPane and not isCompactTouch
    local str1 = if showOverview then "expanded" else "compactTouch"
    local var9 = React.useMemo(function()
        return getGroupSduiPageConfig2("sidebar", var1.userId, var1.groupId, str1)
            or getGroupSduiPageConfig2("sidebar", var1.userId, nil, str1)
    end, { var1.userId, var1.groupId, str1 })
    assert(var9, "Invalid initial community selection")

    local pageTimer = React.useMemo(function()
        local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(var9.surfaceKey)
        loadTimer.start("mount")
        return loadTimer
    end, { var9 })
    SduiSharedUtilities.usePageScopeRef(var9.configKey)
    local groupId = SignalsReact.useSignalState(var4.selectedGroupId)
    local var11 = React.useMemo(function()
        return Signals.createComputed(function(arg1)
            local sduiApiStore = SduiSharedUtilities.getSduiApiStore()

            sduiApiStore.getData(var9.configKey).data(arg1)
            return sduiApiStore.getInputData(var9.configKey, getSidebarEntryIdentifier(var9.configKey, arg1), arg1)
        end)
    end, { var9 })
    local var12 = SignalsReact.useSignalState(var11)
    local selectedGroupId = var12 and var12.selected_group_id
    local var13 = React.useMemo(function()
        local result = {}
        for _, value in not (var12 and var12.visiting_groups) and {} or var12.visiting_groups do
            table.insert(result, value.group_id)
        end
        return result
    end, { var12 })

    local function isListed(groupId2: string?)
        if groupId2 == nil then
            return false
        end
        if table.find(var13, groupId2) then
            return true
        end
        for _, value in not var12 and {} or var12.groups do
            if value.group_id == groupId2 then
                return true
            end
        end
        return false
    end
    React.useEffect(function()
        var4.setVisitingGroups(var13)
    end, { var4, var13 })

    local var14 = React.useRef(nil)

    local var15 = React.useRef(nil)

    React.useEffect(function()
        local var16 = SduiSharedUtilities.getSduiApiStore().getInputData(
            var9.configKey,
            getSidebarEntryIdentifier(var9.configKey, false),
            false
        )
        local var17 = var4.selectedGroupId(false)

        if not var17 then
            if var1.expandedBranch then
                var17 = var1.groupId
            else
                var17 = var16 and var16.selected_group_id
            end
        end

        local var18 = requestFor(var9, var4, var14, var17)
        local var19 = sidebarChangeCounts.isOutdated(var9.configKey)
        local bool1 = false
        sendCounted(var9.configKey, function(arg1)
            return fetchGroupSduiPage(
                arg1,
                pageTimer,
                var19 or not FFlagDataHydrationStaleTime,
                if FFlagDataHydrationStaleTime then constants.SIDEBAR_STALE_TIME_SEC else nil
            )
        end, var18):finally(function()
            bool1 = true

            if var19 then
                var4.refreshSections()
            end
        end)

        local var20 = var15

        if bool1 then
            var16 = nil
        end

        var20.current = var16
    end, {
        var9,
        pageTimer,
        var4,
        var1.expandedBranch,
        var1.groupId
    })

    local var16 = if var1.expandedBranch then var1.groupId else selectedGroupId

    React.useEffect(function()
        if var12 and groupId and not isListed(groupId) then
            if var12 ~= var15.current then
                var4.selectGroup(nil)
            end
        elseif showOverview and not groupId and isListed(var16) then
            var4.selectGroup(var16)
        end
    end, {
        var12,
        groupId,
        var16,
        showOverview,
        var4
    })

    local onClose = React.useCallback(function()
        if var1.navigateTo.previousView then
            var1.navigateTo.previousView()
            return
        end
        var2.goBack()
    end, { var1.navigateTo.previousView, var2 })

    local current = React.useCallback(function(groupId2: string?, source: string?, str2: string?, str3: string?)
        if not (groupId2 and isListed(groupId2)) then
            return
        end

        if str3 then
            var1.navigateTo.webView(getGroupPostsUrl(groupId2, str3))
            return
        end

        local str4 = `group:{groupId2}`
        if not str2 and var4.expanded(false)[str4] ~= true then
            var4.setExpanded(str4, true)
        end

        local groupDestination = if str2 then groupDestinations[str2] else nil

        if groupDestination then
            var1.navigateTo.webView(getGroupTabUrl(groupId2, groupDestination.webTab))
            return
        end
        var4.selectGroup(groupId2)
        if isCompactTouch and FFlagEnableGroupOverviewPane then
            var2.navigate(GroupsRoutes.GroupOverviewPane, { groupId = groupId2, source = source })
        elseif not FFlagEnableGroupOverviewPane then
            var1.navigateTo.groupDetails(groupId2)
        end
    end, {
        var4,
        isCompactTouch,
        var2,
        var1.navigateTo.groupDetails,
        var1.navigateTo.webView,
        var12
    })

    local var19 = React.useRef(current)
    React.useEffect(function()
        var19.current = current
    end, { current })
    React.useEffect(function()
        return groupSidebarActions.register(var9.configKey, function(arg1, arg2, arg3, arg4)
            var19.current(arg1, arg2, arg3, arg4)
        end)
    end, { var9.configKey })

    local var20 = React.useRef(nil)
    local var21 = React.useCallback(function()
        local var21 = requestFor(var9, var4, var14, var4.selectedGroupId(false))
        local var22, bool1 = sendCounted(var9.configKey, fetchRefresh, var21)
        var22:finally(function()
            var4.refreshSections()
            if not bool1 then
                return
            end

            task.defer(function()
                local current = var20.current
                if current and sidebarChangeCounts.isOutdated(var9.configKey) then
                    current()
                end
            end)
        end)
    end, { var9, var4 })
    React.useEffect(function()
        var20.current = var21
        return function()
            var20.current = nil
        end
    end, { var21 })

    local var22 = SignalsReact.useSignalState(var1.getReturnCount or signal)
    useOnChange(var22, var21)

    local var23 = SignalsReact.useSignalState(computed2)
    useOnChange(var23, var21)
    local var24 = if var14.current == nil then selectedGroupId elseif var14.current == groupId then nil else selectedGroupId

    if isListed(groupId) then
        selectedGroupId = groupId
    end
    return {
        configKey = var9.configKey,
        pageTimer = pageTimer,
        routeName = routeName,
        showOverview = showOverview,
        isCompactTouch = isCompactTouch,
        sidebarWidth = sidebarWidth,
        selectedId = selectedGroupId,
        isOverviewEmbedded = not (selectedGroupId == nil) and selectedGroupId == var24,
        refresh = var21,
        onClose = onClose,
        title = var5.title,
        createLabel = var5.create,
        canCreate = not var12 or var12.can_create_group == nil or var12.can_create_group,
        onCreate = var1.navigateTo.createGroup
    }
end

return useGroupSidebarPageViewModel
