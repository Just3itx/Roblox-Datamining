-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:21:37Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExpChatIntegrationParent = script:FindFirstAncestor("ExpChatIntegration").Parent

local React = require(ExpChatIntegrationParent.React)

local useChatPlatform = require(script.Parent.useChatPlatform)

local function useChatInputBarOnDictationActiveChanged()
    local getTransparencyStore = useChatPlatform().getTransparencyStore

    return React.useCallback(function(bool1: boolean)
        local transparencyStore = getTransparencyStore(false)
        if bool1 then
            transparencyStore.setDictationActive()
            return
        end
        transparencyStore.clearDictationActive()
    end, { getTransparencyStore })
end

return useChatInputBarOnDictationActiveChanged
