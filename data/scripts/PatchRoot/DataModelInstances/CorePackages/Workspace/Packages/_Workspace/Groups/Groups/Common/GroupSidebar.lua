-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:37Z
-- Luau bytecode version: 14 | Luau type version: 3
local Groups = script:FindFirstAncestor("Groups")
local constants = require(Groups.Common.constants)
local _createGroupSidebarState = require(Groups.Stores.createGroupSidebarState)
local useGroupSidebarSection = require(Groups.Hooks.useGroupSidebarSection)

return table.freeze({
    Context = require(Groups.Contexts.GroupSidebarContext),
    actions = require(Groups.Navigation.groupSidebarActions),
    destinations = require(Groups.Navigation.groupDestinations),
    useSection = useGroupSidebarSection,
    listSize = constants.SIDEBAR_LIST_SIZE,
    foldSearchText = require(Groups.Common.foldSearchText),
    getEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier),
    isValidGroupId = require(Groups.Common.getGroupSduiPageConfig).isValidGroupId
})
