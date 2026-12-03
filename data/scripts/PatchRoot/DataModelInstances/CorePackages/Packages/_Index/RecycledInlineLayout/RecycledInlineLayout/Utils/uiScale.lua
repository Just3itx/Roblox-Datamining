-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:12:04Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function uiScale(arg1): number
    local num1 = 1

    while arg1 ~= nil and not arg1:IsA("LayerCollector") do
        local uiScale2 = arg1:FindFirstChildWhichIsA("UIScale")
        if uiScale2 ~= nil then
            num1 *= uiScale2.Scale
        end
        arg1 = arg1.Parent
    end
    return num1
end

return uiScale
