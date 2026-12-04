-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:42Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function getTopmostFocusableDescendant(arg1)
    local var1 = nil
    for _, descendant in arg1:GetDescendants() do
        if descendant:IsA("GuiObject")
            and descendant.Selectable
            and descendant.Visible
            and (var1 == nil
                or descendant.AbsolutePosition.Y < var1.AbsolutePosition.Y
                or descendant.AbsolutePosition.Y == var1.AbsolutePosition.Y and descendant.AbsolutePosition.X < var1.AbsolutePosition.X)
        then
            var1 = descendant
        end
    end

    return var1
end

return getTopmostFocusableDescendant
