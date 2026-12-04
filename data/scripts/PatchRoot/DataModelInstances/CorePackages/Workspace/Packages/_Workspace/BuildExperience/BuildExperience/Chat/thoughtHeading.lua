-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:41:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local tbl1 = {
    { 192, 591 },
    { 880, 1023 },
    { 1024, 1327 },
    { 1424, 1535 },
    { 1536, 1791 },
    { 3584, 3711 },
    { 12352, 12543 },
    { 13312, 19903 },
    { 19968, 40959 },
    { 44032, 55215 }
}

local function isWordCodepoint(num1: number)
    if num1 < 128 then
        return string.find(string.char(num1), "[%w_]") ~= nil
    end

    if num1 == 215 or num1 == 247 then
        return false
    end
    for _, value in tbl1 do
        if value[1] <= num1 and num1 <= value[2] then
            return true
        end
    end
    return false
end

local function isWordBefore(str1: string, num1: number, bool1: boolean)
    if num1 <= 1 then
        return false
    end
    if bool1 then
        local num2 = utf8.offset(str1, -1, num1)
        return not (num2 == nil) and isWordCodepoint(utf8.codepoint(str1, num2))
    end

    return string.find(string.sub(str1, num1 - 1, num1 - 1), "[%w_]") ~= nil
end

local function isWordAt(str1: string, num1: number, bool1: boolean) -- Luacid: Inlined by compiler; 1 call site recovered
    if #str1 < num1 then
        return false
    elseif not bool1 then
        return string.find(string.sub(str1, num1, num1), "[%w_]") ~= nil
    end
    return (isWordCodepoint(utf8.codepoint(str1, num1)))
end

local function stripEmphasis(str1: string, str2: string): string
    local bool1 = utf8.len(str1) ~= nil
    local str3 = `{str2}+([^{str2}%s][^{str2}]-){str2}+`
    local num1 = 1
    local tbl2 = {}

    while true do
        local var1, var2, var3 = string.find(str1, str3, num1)
        if var1 == nil or var2 == nil or var3 == nil then
            break
        end

        if isWordBefore(str1, var1, bool1) or isWordAt(str1, var2 + 1, bool1) then
            table.insert(tbl2, string.sub(str1, num1, var1))
            num1 = var1 + 1
        else
            table.insert(tbl2, string.sub(str1, num1, var1 - 1))
            table.insert(tbl2, var3)
            num1 = var2 + 1
        end
    end
    table.insert(tbl2, string.sub(str1, num1))
    return table.concat(tbl2)
end

local function cleanThoughtBody(str1: string)
    local var1 = string.gsub(str1, "\r\n", "\n")

    local tbl2 = {}
    local var2 = string.gsub(var1, "`([^`]+)`", function(str2: string): string
        table.insert(tbl2, str2)
        return `\001{#tbl2}\002`
    end)
    local var3 = string.gsub(var2, "%*%*", "")
    local str2 = stripEmphasis(var3, "_")
    local str3 = stripEmphasis(str2, "%*")
    local var4 = string.gsub(str3, "\1(%d+)\2", function(str4: string)
        return tbl2[tonumber(str4)]
    end)
    local var5 = string.gsub(var4, "`", "")
    local var6 = string.gsub(var5, "\n\n\n+", "\n\n")
    return (string.match(var6, "^%s*(.-)%s*$"))
end

return {
    getThoughtHeading = function(arg1)
        if typeof(arg1) ~= "string" then
            return nil
        end
        local var1 = string.match(arg1, "^%s*%*%*([^\r\n]-)%*%*")
        if var1 == nil then
            return nil
        end
        local var2 = string.match(var1, "^%s*(.-)%s*$")
        if var2 == "" then
            return nil
        end

        return string.sub(var2, 1, (utf8.offset(var2, 81) or #var2 + 1) - 1)
    end,
    splitThought = function(str1: string): {body: any, title: any} | {body: any, title: nil}
        local var1, var2 = string.match(str1, "^%s*%*%*([^\r\n]-)%*%*(.*)$")
        local title = if var1 == nil then "" else cleanThoughtBody(var1)
        return if var2 == nil or title == "" then {
            title = nil,
            body = cleanThoughtBody(str1)
        } else {
            title = title,
            body = cleanThoughtBody(var2)
        }
    end
}
