-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:12:02Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayoutParent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local Escape = require(RecycledInlineLayoutParent.MarkdownCore).Utils.Escape

local function openTag(tbl1): string
    local attributes = tbl1.attributes
    if attributes == nil or next(attributes) == nil then
        return `<{tbl1.name}>`
    end

    local tbl2 = {}
    for value in attributes do
        table.insert(tbl2, value)
    end
    table.sort(tbl2)
    local tbl3 = { tbl1.name }
    for _, value in tbl2 do
        local var1 = attributes[value]
        local str1 = if string.find(var1, "\"", 1, true) then "'" else "\""
        table.insert(tbl3, `{value}={str1}{var1}{str1}`)
    end
    return `<{table.concat(tbl3, " ")}>`
end

return {
    format = function(str1: string, tbl1)
        if tbl1 == nil or #tbl1 == 0 then
            return str1
        end
        local var1 = Escape.escapeRichFormatting(str1)
        for _, value in tbl1 do
            var1 = `{openTag(value)}{var1}</{value.name}>`
        end
        return var1
    end,
    hasTags = function(tbl1): boolean
        return not (tbl1 == nil) and #tbl1 > 0
    end,
    escape = function(str1: string)
        return Escape.escapeRichFormatting(str1)
    end,
    openTag = openTag
}
