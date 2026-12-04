-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
return {
    nameTyped = function<T>(tbl1): T
        return tbl1
    end,
    validator = function(tbl1): (number?) -> (number?)
        local tbl2 = ({})
        for _, value in tbl1 do
            tbl2[value] = true
        end
        return function(num1: number?): number?
            return if type(num1) == "number" and tbl2[num1] then num1 else nil
        end
    end
}
