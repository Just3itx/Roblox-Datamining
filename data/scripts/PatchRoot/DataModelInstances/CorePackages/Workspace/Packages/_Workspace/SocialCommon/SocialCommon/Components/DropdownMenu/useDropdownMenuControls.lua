-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:52:15Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialCommonParent = script:FindFirstAncestor("SocialCommon").Parent

local React = require(SocialCommonParent.React)
local useToggleState = require(SocialCommonParent.ReactUtils).useToggleState

local _Foundation = require(SocialCommonParent.Foundation)

local function useDropdownMenuControls(tbl1)
    local var1 = useToggleState(false)
    local enabled = var1.enabled
    local enable = var1.enable
    local disable = var1.disable

    local var2 = React.useCallback(function()
        if enabled then
            disable()
            return
        end
        enable()
    end, { enabled, enable, disable })
    local toggle = var1.toggle or var2

    local anchorRef = React.useRef(nil)

    local items = React.useMemo(function()
        local result = {}
        for _, menuItem in tbl1.menuItems do
            if menuItem then
                table.insert(result, menuItem)
            end
        end
        return result
    end, tbl1.menuItems)

    return {
        isOpen = enabled,
        open = enable,
        close = disable,
        toggle = toggle,
        anchorRef = anchorRef,
        items = items,
        iconVisible = #items > 0
    }
end

return useDropdownMenuControls
