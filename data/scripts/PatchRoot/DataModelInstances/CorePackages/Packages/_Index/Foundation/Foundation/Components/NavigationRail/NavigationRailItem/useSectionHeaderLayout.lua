-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local useTokens = require(Foundation.Providers.Style.useTokens)

local function useSectionHeaderLayout(bool1: boolean, arg1, arg2, bool2: boolean, xOffset: number?)
    local var1 = useTokens()

    local var2 = React.useMemo(function()
        if arg1 == nil then
            return nil
        end
        return arg1:map(function(num1: number): number
            return 1 - num1
        end)
    end, { arg1 })

    local var3 = React.useMemo(function()
        if not bool1 or arg1 == nil or arg2 == nil then
            return nil
        end
        local size1000 = var1.Size.Size_1000
        return arg1:map(function(num1: number): UDim2
            local yOffset = size1000 * (1 - num1)
            if bool2 and xOffset ~= nil then
                return UDim2.fromOffset(xOffset, yOffset)
            end
            return UDim2.new(1, 0, 0, yOffset)
        end)
    end, {
        bool1,
        arg1,
        arg2,
        bool2,
        xOffset,
        var1
    })
    local var4 = React.useMemo(function()
        if not bool1 or arg1 == nil or arg2 == nil then
            return nil
        end
        local var4 = var1.Size.Size_200 * 2 + var1.Stroke.Standard
        return arg1:map(function(num1: number): UDim2
            return UDim2.new(1, 0, 0, var4 * num1)
        end)
    end, {
        bool1,
        arg1,
        arg2,
        var1
    })
    if bool1 then
        return var2, var3, var4, var1.Size.Size_1000
    end

    return var2, var3, var4, nil
end

return useSectionHeaderLayout
