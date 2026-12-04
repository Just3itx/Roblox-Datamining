-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:42:02Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Groups = script:FindFirstAncestor("Groups")
local GroupsParent = Groups.Parent
local React = require(GroupsParent.React)
local Foundation = require(GroupsParent.Foundation)
local AppBlox = require(GroupsParent.AppBlox)
local AppPage = require(GroupsParent.RobloxAppEnums).AppPage
local Signals = require(GroupsParent.Signals)
local SignalsReact = require(GroupsParent.SignalsReact)
local SduiSharedUtilities = require(GroupsParent.SduiSharedUtilities)
local FFlagSduiPageEntryUseSharedHooks = require(GroupsParent.SharedFlags).FFlagSduiPageEntryUseSharedHooks
local getSidebarEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier)
local GroupOverviewPane = require(Groups.Components.GroupOverviewPane)
local GroupSidebarSkeleton = require(script.Parent.GroupSidebarSkeleton)
local GroupSidebarHeaderBar = require(script.Parent.GroupSidebarHeaderBar)

local function pageEntry(tbl1, str1: string, identifier: string?, loadingSlot)
    local bool1 = str1 == "groupSidebar"
    local createElement = React.createElement
    local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
    local tbl2 = {
        appPage = AppPage.Groups,
        routeName = tbl1.routeName,
        configKey = tbl1.configKey,
        identifier = 0,
        pageTimer = 0,
        includeNavigationHeaderBar = false,
        refresh = 0,
        disableRootPadding = true,
        loadingSlot = 0
    }

    if identifier ~= nil and not FFlagSduiPageEntryUseSharedHooks then
        identifier = `{tbl1.configKey}_{identifier}`
    end

    tbl2.identifier = identifier

    tbl2.pageTimer = if bool1 then tbl1.pageTimer else nil

    tbl2.refresh = tbl1.refresh

    tbl2.loadingSlot = loadingSlot
    return createElement(sduiPageEntryPoint, tbl2)
end

return React.memo(function(tbl1) -- name: GroupSidebarPageView
    local showOverview = tbl1.showOverview
    local selectedId = tbl1.selectedId
    local var1 = React.useMemo(function()
        return Signals.createComputed(function(arg1)
            return getSidebarEntryIdentifier(tbl1.configKey, arg1)
        end)
    end, { tbl1.configKey })
    local var2 = SignalsReact.useSignalState(var1)

    local element = React.createElement(Foundation.View, {
        testId = "GroupSidebarPage.Sidebar",
        Size = if showOverview then UDim2.new(0, tbl1.sidebarWidth, 1, 0) else UDim2.fromScale(1, 1),
        LayoutOrder = 1,
        tag = "col bg-surface-0"
    }, {
        Header = React.createElement(GroupSidebarHeaderBar, {
            title = tbl1.title,
            createLabel = tbl1.createLabel,
            canCreate = tbl1.canCreate,
            onBack = tbl1.onClose,
            onCreate = tbl1.onCreate,
            isCompactTouch = tbl1.isCompactTouch,
            LayoutOrder = 1
        }),
        Content = React.createElement(
            Foundation.View,
            {
                tag = {
                    ["fill size-full-0"] = true,
                    ["padding-top-medium"] = not tbl1.isCompactTouch
                },
                LayoutOrder = 2
            },
            {
                Entry = pageEntry(tbl1, "groupSidebar", var2, React.createElement(GroupSidebarSkeleton))
            }
        )
    })
    local element2 = if showOverview then React.createElement(
        Foundation.View,
        { LayoutOrder = 2, tag = "fill size-0-full clip", testId = "GroupSidebarPage.Overview" },
        {
            Content = if selectedId and selectedId ~= "" then if tbl1.isOverviewEmbedded then pageEntry(tbl1, "overviewPane", "overviewPane") else React.createElement(GroupOverviewPane, { groupId = selectedId, source = "communitySidebar" }) else nil
        }
    ) else nil

    if showOverview then
        element = React.createElement(Foundation.View, { tag = "row size-full" }, { Sidebar = element, Overview = element2 })
    end

    return React.createElement(AppBlox.FullscreenPageWithSafeArea, { includeStatusBar = true }, {
        Layout = React.createElement(Foundation.View, { tag = "size-full", testId = "GroupSidebarPage" }, { Content = element })
    })
end)
