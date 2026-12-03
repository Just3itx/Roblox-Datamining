-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:24Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local React = require(RecycledInlineLayoutParent.React)
local ViewRecyclerReact = require(RecycledInlineLayoutParent.ViewRecyclerReact)

local ViewTypes = require(RecycledInlineLayout.Adapter.ViewTypes)

local function usePoolDiagnostics(callback) -- Luacid: Inlined by compiler; 1 call site recovered
    return React.useMemo(function(): ((any) -> ())?
        return if callback == nil then nil else function(arg1)
            if arg1.kind ~= "poolChanged" then
                return
            end

            callback({ type = "pool", action = arg1.action, kind = ViewTypes.getName(arg1.itemViewType) or "row" })
        end
    end, { callback })
end

return {
    RecyclingScope = function(tbl1)
        return React.createElement(
            ViewRecyclerReact.RecyclingScope,
            {
                maxPoolSize = tbl1.maxPoolSize or 32,
                diagnostics = usePoolDiagnostics(tbl1.__diagnostics)
            },
            tbl1.children
        )
    end
}
