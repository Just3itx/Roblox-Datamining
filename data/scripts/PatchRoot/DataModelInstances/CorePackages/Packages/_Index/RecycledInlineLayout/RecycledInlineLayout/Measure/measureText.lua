-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayoutParent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local MarkdownCore = require(RecycledInlineLayoutParent.MarkdownCore)

local TextService = game:GetService("TextService")

local tbl1 = ({})
local num1 = 0

local function fontKey(font): string -- Luacid: Inlined by compiler; 1 call site recovered
    if font == nil then
        return ""
    end
    return `{font.Family}|{font.Weight.Value}|{font.Style.Value}`
end

local function approximate(str1: string, y: number, bool1: boolean?): Vector2
    if bool1 then
        str1 = string.gsub(string.gsub(str1, "<[^>]*>", ""), "&#?%w+;", "x")
    end
    return Vector2.new((utf8.len(str1) or #str1) * y * 0.5, y)
end

local function measure(getTextBoundsParamsText: string, font, getTextBoundsParamsSize: number, bool1: boolean?)
    if MarkdownCore.Utils.isCli() then
        return approximate(getTextBoundsParamsText, getTextBoundsParamsSize, bool1)
    end
    local getTextBoundsParams = Instance.new("GetTextBoundsParams")
    getTextBoundsParams.Text = getTextBoundsParamsText
    getTextBoundsParams.Size = getTextBoundsParamsSize
    getTextBoundsParams.RichText = bool1 == true
    if font ~= nil then
        getTextBoundsParams.Font = font
    end
    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, getTextBoundsParams)
    if success then
        return result
    end
    getTextBoundsParams.RichText = false
    return TextService:GetTextBoundsAsync(getTextBoundsParams)
end

local function measureText(text: string, font, size: number, bool1: boolean?)
    if typeof(font) == "EnumItem" then
        font = Font.fromEnum(font)
    end
    local str1 = `{size}|{if bool1 then 1 else 0}|{fontKey(font)}|{text}`
    local var1 = tbl1[str1]
    if var1 then
        return var1
    end
    if num1 >= 4096 then
        table.clear(tbl1)
        num1 = 0
    end
    local var2 = measure(text, font, size, bool1)
    tbl1[str1] = var2
    num1 += 1
    return var2
end

return measureText
