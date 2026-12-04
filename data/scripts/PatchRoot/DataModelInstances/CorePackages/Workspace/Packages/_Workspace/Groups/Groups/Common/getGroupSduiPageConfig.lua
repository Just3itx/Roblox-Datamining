-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent

local Http = require(GroupsParent.Http)
local UrlBuilder = require(GroupsParent.UrlBuilder).UrlBuilder

local FFlagEnableGroupSidebarSdui = require(GroupsParent.SharedFlags).FFlagEnableGroupSidebarSdui

local function groupsApi(path: string) -- Luacid: Inlined by compiler; 3 call sites recovered
    return UrlBuilder.new({ base = Http.Url.GROUPS_URL, path = path })
end

local pages = table.freeze({
    overview = table.freeze({
        surfaceKey = "OverviewPane",
        buildUrl = groupsApi("v1/groups/{groupId}/pages/overview"),
        configKey = "Groups-OverviewPane-{viewer}-{groupId}",
        requiresGroupId = true,
        protoModule = "group_overview_page",
        protoMessage = "GroupOverviewPage",
        requestContentType = if FFlagEnableGroupSidebarSdui then nil else "Proto",
        allowNoConfigsBuilt = true
    }),
    sidebar = table.freeze({
        surfaceKey = "GroupSidebar",
        buildUrl = groupsApi("v1/groups/pages/sidebar"),
        configKey = "Groups-GroupSidebar-{viewer}-{presentation}-{groupId}",
        requiresGroupId = false,
        protoModule = "group_sidebar_page",
        protoMessage = "GroupSidebarPage",
        hasPresentation = true,
        cacheSingleEntryWithIdentifier = true,
        keepsSavedPage = true,
        replacesSavedEntries = true
    }),
    sidebarSection = table.freeze({
        surfaceKey = "GroupSidebarSection",
        buildUrl = groupsApi("v1/groups/{groupId}/pages/sidebar-section"),
        configKey = "Groups-GroupSidebarSection-{viewer}-{groupId}",
        requiresGroupId = true,
        protoModule = "group_sidebar_section_page",
        protoMessage = "GroupSidebarSectionPage",
        keepsSavedPage = true
    })
})

local function isValidGroupId(arg1): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return not (arg1 == nil) and string.match(tostring(arg1), "^[1-9]%d*$") ~= nil
end

return table.freeze({
    getGroupSduiPageConfig = function(page: string, str1: string, arg1, str2: string?)
        local var2 = pages[page]

        if arg1 == nil and var2.requiresGroupId or arg1 ~= nil and not isValidGroupId(arg1) then
            return nil
        end

        local groupId = if arg1 == nil then nil else tostring(arg1)
        local presentation = var2.hasPresentation and (str2 or "expanded") or nil
        local tbl1 = {
            viewer = if str1 == "" then "unknown" else str1,
            groupId = groupId or "primary"
        }
        if presentation then
            tbl1.presentation = presentation
        end
        local configKey = string.gsub(var2.configKey, "{(%a+)}", tbl1)
        return {
            page = page,
            surfaceKey = var2.surfaceKey,
            configKey = configKey,
            url = var2.buildUrl({ groupId = groupId }),
            groupId = groupId,
            presentation = presentation
        }
    end,
    isValidGroupId = isValidGroupId,
    pages = pages
})
