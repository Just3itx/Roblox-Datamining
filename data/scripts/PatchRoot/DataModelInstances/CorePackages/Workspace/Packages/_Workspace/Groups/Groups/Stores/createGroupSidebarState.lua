-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Groups = script:FindFirstAncestor("Groups")
local GroupsParent = Groups.Parent
local Signals = require(GroupsParent.Signals)
local foldSearchText = require(Groups.Common.foldSearchText)

local function createGroupSidebarState(groupId: string?, tbl1, str1: string?)
    local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
    local function overview(groupId2: string?): {groupId: string, section: string}? -- Luacid: Inlined by compiler; 1 call site recovered
        return if groupId2 then { groupId = groupId2, section = "overview" } else nil
    end

    local activeDestination, var2 = Signals.createSignal(groupId and { groupId = groupId, section = "overview" } or nil)

    local searchText, var4 = Signals.createSignal("")
    local searchVisible, setSearchVisible = Signals.createSignal(false)
    local query, var8 = Signals.createSignal("")

    local expanded, var10 = Signals.createSignal(not tbl1 and {} or table.clone(tbl1))
    local scrollPosition, setScrollPosition = Signals.createSignal(Vector2.zero)
    local var13, var14 = Signals.createSignal({})
    local revealTarget, var16 = Signals.createSignal(str1)
    local tbl2 = ({})
    local var17 = nil

    local function cancelSearch() -- Luacid: Inlined by compiler; 1 call site recovered
        if var17 then
            task.cancel(var17)
            var17 = nil
        end
    end

    local function applyQuery(str2: string) -- Luacid: Inlined by compiler; 1 call site recovered
        if str2 ~= query(false) then
            setScrollPosition(Vector2.zero)
            var8(str2)
        end
    end

    return {
        activeDestination = activeDestination,
        selectedGroupId = function(arg1)
            local var18 = activeDestination(arg1)
            return if var18 then var18.groupId else nil
        end,
        selectGroup = function(groupId2: string?)
            var2((overview(groupId2)))
        end,
        searchText = searchText,
        searchVisible = searchVisible,
        setSearchVisible = setSearchVisible,
        query = query,
        expanded = expanded,
        hasEntryExpansion = tbl1 ~= nil,
        scrollPosition = scrollPosition,
        setScrollPosition = setScrollPosition,
        revealTarget = revealTarget,
        clearReveal = function()
            var16(nil)
        end,
        setSectionFrame = function(str2: string, arg1)
            tbl2[str2] = arg1
        end,
        getSectionFrame = function(str2: string)
            return tbl2[str2]
        end,
        isVisiting = function(str2: string, arg1): boolean
            return var13(arg1)[str2] == true
        end,
        setVisitingGroups = function(tbl3)
            local tbl4 = ({})
            for _, value in tbl3 do
                tbl4[value] = true
            end
            var14(tbl4)
        end,
        sectionRefreshCount = sidebarChangeCounts.getRefreshCount,
        refreshSections = sidebarChangeCounts.markRefreshed,
        missedRefresh = sidebarChangeCounts.missedRefresh,
        countForLoad = sidebarChangeCounts.countForLoad,
        markLoaded = sidebarChangeCounts.markLoaded,
        setExpanded = function(str2: string, bool1: boolean)
            local var18 = table.clone(expanded(false))
            var18[str2] = bool1
            var10(var18)
        end,
        setSearchText = function(str2: string)
            cancelSearch()
            var16(nil)
            var4(str2)
            if str2 == "" then
                if query(false) ~= "" then
                    setScrollPosition(Vector2.zero)
                    var8("")
                end
            else
                var17 = task.delay(0.4, function()
                    var17 = nil
                    applyQuery((foldSearchText(str2)))
                end)
            end
        end,
        dispose = cancelSearch
    }
end

return createGroupSidebarState
