-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local _Types = require(RecycledInlineLayout.Types)

local tbl1 = ({})

return {
    register = function(arg1)
        local pool = arg1.pool
        local tbl2 = tbl1[pool]
        if tbl2 == nil then
            tbl2 = {
                view = arg1.view,
                specs = {},
                names = {},
                atomic = false
            }
            tbl1[pool] = tbl2
        end
        assert(tbl2.view == arg1.view, `{arg1.name}: Leaves in one pool must share a view`)
        for k, prop in arg1.props do
            local spec = tbl2.specs[k]
            assert(
                spec == nil or spec.delivery == prop.delivery,
                `{arg1.name}.{k}: Leaves in one pool must deliver a prop the same way`
            )
            tbl2.specs[k] = spec or prop
        end
        table.insert(tbl2.names, arg1.name)
        table.sort(tbl2.names)
        tbl2.atomic = tbl2.atomic or arg1.split == nil
    end,
    get = function(arg1)
        return tbl1[arg1]
    end
}
