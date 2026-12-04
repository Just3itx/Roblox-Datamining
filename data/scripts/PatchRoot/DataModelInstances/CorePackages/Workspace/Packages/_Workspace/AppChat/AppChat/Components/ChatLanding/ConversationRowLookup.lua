-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:24Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function getConversationId(arg1): string? -- Luacid: Inlined by compiler; 1 call site recovered
    local conversationId = arg1:GetAttribute("ConversationId")
    return if type(conversationId) == "string" then conversationId else nil
end

local function isInVisibleWindow(arg1, arg2)
    local var1 = arg1

    while arg1 ~= nil and arg1 ~= arg2 do
        if arg1:IsA("GuiObject") and not arg1.Visible then
            return false
        end
        arg1 = arg1.Parent
    end

    if arg2.AbsoluteWindowSize.Y <= 0 then
        return true
    end
    local absolutePositionY = arg2.AbsolutePosition.Y
    local var2 = absolutePositionY + arg2.AbsoluteWindowSize.Y
    local absolutePositionY2 = var1.AbsolutePosition.Y

    return absolutePositionY < absolutePositionY2 + math.max(var1.AbsoluteSize.Y, 1) and absolutePositionY2 < var2
end

return table.freeze({
    findVisibleRow = function(arg1, str1: string)
        for _, descendant in arg1:GetDescendants() do
            if descendant:IsA("GuiObject") and getConversationId(descendant) == str1 and isInVisibleWindow(descendant, arg1) then
                return descendant
            end
        end
        return nil
    end,
    getConversationId = getConversationId,
    mark = function(arg1, str1: string?)
        arg1:SetAttribute("ConversationId", str1)
    end,
    onConversationChanged = function(arg1, func1: (...any) -> (...any))
        local connection = arg1:GetAttributeChangedSignal("ConversationId"):Connect(func1)
        return function()
            connection:Disconnect()
        end
    end
})
