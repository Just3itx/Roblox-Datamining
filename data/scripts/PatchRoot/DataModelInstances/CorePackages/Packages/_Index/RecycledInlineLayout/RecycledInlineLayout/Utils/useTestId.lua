-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:12:06Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayoutParent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local CollectionService = game:GetService("CollectionService")

local React = require(RecycledInlineLayoutParent.React)

local function useTestId(id, tbl1, count)
    React.useLayoutEffect(function()
        local var1 = if count ~= nil then React.joinBindings({ id = id, count = count }) else id:map(function(str1: string?)
            return { id = str1 }
        end)
        local tbl2 = ({})
        local function apply(tbl3)
            for value, value2 in tbl1 do
                local current = value2.current
                local id = if tbl3.count == nil or value <= tbl3.count then tbl3.id else nil

                if current == nil or tbl2[current] == id then
                    continue
                end

                if tbl2[current] ~= nil then
                    CollectionService:RemoveTag(current, "data-testid=" .. tbl2[current])
                end
                tbl2[current] = id
                if id ~= nil then
                    CollectionService:AddTag(current, "data-testid=" .. id)
                end
            end
        end

        apply(var1:getValue())
        local var2 = React.__subscribeToBinding(var1, apply)
        return function()
            var2()
            for value, value2 in tbl2 do
                CollectionService:RemoveTag(value, "data-testid=" .. value2)
            end
        end
    end)
end

return useTestId
