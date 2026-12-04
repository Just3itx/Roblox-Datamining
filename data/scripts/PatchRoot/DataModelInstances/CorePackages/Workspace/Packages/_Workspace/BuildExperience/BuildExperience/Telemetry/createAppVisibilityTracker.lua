-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:11:25Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function createAppVisibilityTracker(arg1): () -> boolean
    local bool1 = false
    arg1.OnHide:Connect(function()
        bool1 = true
    end)
    arg1.OnUnhide:Connect(function()
        bool1 = false
    end)
    return function()
        return bool1
    end
end

return createAppVisibilityTracker
