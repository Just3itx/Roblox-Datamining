-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:34Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local Dash = require(RecycledInlineLayoutParent.Dash)

local _Types = require(RecycledInlineLayout.Types)

local tbl1 = { none = true, measure = true, split = true }
local tbl2 = { binding = true, state = true, callback = true }

local testId = { layout = "none", delivery = "binding" }

return {
    normalize = function(str1: string, tbl4)
        if tbl4.testId ~= nil then
            warn(
                `RecycledInlineLayout: {str1} declares testId, which every Leaf and Span has built in; the declaration is ignored`
            )
        end
        tbl4 = table.clone(tbl4)
        tbl4.testId = testId
        local tbl5 = ({})
        for value, value2 in tbl4 do
            local layout = value2.layout
            local delivery = value2.delivery
            assert(layout ~= nil, `{str1}.{value}: layout is required ("none", "measure" or "split")`)
            assert(delivery ~= nil, `{str1}.{value}: delivery is required ("binding", "state" or "callback")`)
            assert(tbl1[layout], `{str1}.{value}: unknown layout impact "{layout}"`)
            assert(tbl2[delivery], `{str1}.{value}: unknown delivery "{delivery}"`)
            assert(delivery ~= "callback" or layout == "none", `{str1}.{value}: a callback prop cannot affect layout`)
            local freeze = table.freeze
            local tbl6 = {
                layout = layout,
                delivery = delivery,
                equals = value2.equals or Dash.shallowEqual
            }
            tbl5[value] = freeze(tbl6)
        end

        return table.freeze(tbl5)
    end
}
