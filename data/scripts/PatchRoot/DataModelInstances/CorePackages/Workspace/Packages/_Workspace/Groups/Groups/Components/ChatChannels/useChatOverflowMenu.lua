-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent

local React = require(GroupsParent.React)
local _Foundation = require(GroupsParent.Foundation)
local _ChatOverflowMenuView = require(script.Parent.ChatOverflowMenuView)

local function useChatOverflowMenu(tbl1)
    local isMenuOpen, var2 = React.useState(false)

    local onCloseMenu = React.useCallback(function()
        var2(false)
    end, {})

    local onToggleMenu = React.useCallback(function()
        var2(function(arg1): boolean
            return not arg1
        end)
    end, {})

    local menuItems = React.useMemo(function()
        local result = {}
        for value, value2 in tbl1 or {} do
            local tbl2 = {
                id = tostring(value),
                text = value2.title,
                onActivated = 0
            }

            function tbl2.onActivated()
                onCloseMenu()
                value2.action()
            end

            table.insert(result, tbl2)
        end

        return result
    end, { tbl1, onCloseMenu })

    local bool1 = #menuItems > 0

    React.useEffect(function()
        if not bool1 then
            var2(false)
        end
    end, { bool1 })

    return {
        menuItems = menuItems,
        isMenuOpen = isMenuOpen,
        onToggleMenu = onToggleMenu,
        onCloseMenu = onCloseMenu
    }
end

return useChatOverflowMenu
