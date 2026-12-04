-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:16Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local tbl1 = {}

local tbl2 = {}

local function add(tbl3, str1: string, arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    local tbl4 = tbl3[str1]
    if not tbl4 then
        tbl4 = {}
        tbl3[str1] = tbl4
    end
    table.insert(tbl4, arg1)
    return function()
        local var1 = table.find(tbl4, arg1)
        if var1 then
            table.remove(tbl4, var1)
        end
        if #tbl4 == 0 and tbl3[str1] == tbl4 then
            tbl3[str1] = nil
        end
    end
end

local function latest(tbl3, str1: string?) -- Luacid: Inlined by compiler; 3 call sites recovered
    local var1 = if str1 then tbl3[str1] else nil
    return if var1 then var1[#var1] else nil
end

local function linkedHandler(str1: string?) -- Luacid: Inlined by compiler; 1 call site recovered
    local var1 = if str1 then tbl2[str1] else nil

    if not var1 then
        return nil
    end
    for i = #var1, 1, -1 do
        local var2 = latest(tbl1, var1[i])
        if var2 then
            return var2
        end
    end
    return nil
end

return {
    register = function(str1: string, func1: (...any) -> (...any))
        return add(tbl1, str1, func1)
    end,
    link = function(str1: string, str2: string)
        return add(tbl2, str1, str2)
    end,
    openGroup = function(str1: string?, str2: string?, str3: string?, str4: string?, str5: string?)
        local var1 = latest(tbl1, str1) or linkedHandler(str1)
        if var1 then
            var1(str2, str3, str4, str5)
        end
    end
}
