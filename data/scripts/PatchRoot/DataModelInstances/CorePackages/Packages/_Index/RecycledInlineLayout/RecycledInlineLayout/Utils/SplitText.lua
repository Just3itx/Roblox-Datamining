-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:12:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SplitBy = table.freeze({ Word = "Word", Symbol = "Symbol" })

local function isWhitespace(str1: string): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return str1:match("%s") ~= nil
end

local function codepointEnd(_text: string, _codepointIndex: number): number -- Luacid: Inlined by compiler; 1 call site recovered
    local num1 = utf8.offset(_text, _codepointIndex + 1)
    return if num1 == nil then #_text else num1 - 1
end

local function newState(_text: string) -- Luacid: Inlined by compiler; 2 call sites recovered
    return {
        _text = _text,
        _initialGuess = 1,
        _index = 1,
        _codepointIndex = 1,
        _step = 0,
        direction = 1
    }
end
local tbl1 = {}

function tbl1.new(_text: string, num1: number, num2: number, num3: number)
    local tbl2 = newState(_text)
    tbl2._initialGuess = tbl1._guessInitialBreak(tbl2, num1, num2, num3)
    tbl2._index = tbl2._initialGuess
    tbl1.setDirection(tbl2, 1)
    return tbl2
end

function tbl1._guessInitialBreak(tbl2, _: number, num1: number, num2: number): number
    return math.max(math.floor(#tbl2._text * num2 / num1), 1)
end

function tbl1.findPossibleBreak(tbl2)
    local _index = tbl2._index

    while tbl2.direction == 1 and _index <= #tbl2._text or tbl2.direction == -1 and _index > 0 do
        if isWhitespace((tbl2._text:sub(_index, _index))) then
            tbl2._index = _index + tbl2._step
            return _index - 1
        end
        _index += tbl2._step
    end
    return _index
end

function tbl1.setDirection(tbl2, direction: number)
    tbl2.direction = direction
    if direction ~= 1 then
        tbl2._index = tbl2._initialGuess
    end
    tbl2._step = if direction == 1 then 1 else -1
end

local tbl2 = {}

function tbl2.new(_text: string, num1: number, num2: number, num3: number)
    local tbl3 = newState(_text)
    tbl3._initialGuess = tbl2._guessInitialBreak(tbl3, num1, num2, num3)
    tbl3._codepointIndex = tbl3._initialGuess
    return tbl3
end

function tbl2._guessInitialBreak(_, num1: number, num2: number, num3: number): number
    return math.max(math.floor(num1 * num3 / num2), 1)
end

function tbl2.findPossibleBreak(tbl3): number
    tbl3._codepointIndex += tbl3._step
    return codepointEnd(tbl3._text, tbl3._codepointIndex)
end

function tbl2.setDirection(tbl3, direction: number)
    tbl3.direction = direction
    tbl3._step = if direction == 1 then 1 else -1
end

local function splitWith(tbl3, func1: (...any) -> (...any), str1: string, num1: number, num2: number, num3: number)
    local var2 = tbl3.new(str1, num1, num2, num3)

    local possibleBreak = tbl3.findPossibleBreak(var2)
    local str2 = str1:sub(1, possibleBreak)
    local num4 = if num3 < func1(str2) then -1 else 1

    tbl3.setDirection(var2, num4)
    local var3 = possibleBreak
    local num5 = 0

    while num5 < num1 do
        possibleBreak = tbl3.findPossibleBreak(var2)
        str2 = str1:sub(1, possibleBreak)
        local num6 = if num3 < func1(str2) then -1 else 1

        if num4 ~= num6 then
            if num4 == 1 then
                return str1:sub(1, var3), var3
            end

            break
        end

        num5 += 1
        var3 = possibleBreak
        num4 = num6
    end
    return str2, possibleBreak
end

return {
    split = function(word: string, func1: (...any) -> (...any), str1: string, num1: number)
        local var2 = utf8.len(str1)
        if var2 == nil then
            warn("Failed to get string length, it is probably malformed or non utf8")
            return str1
        end

        local var3 = func1(str1)
        if var3 <= num1 then
            return str1
        end

        local tbl3 = if word == SplitBy.Word then tbl1 else tbl2
        local str2, var4 = splitWith(tbl3, func1, str1, var2, var3, num1)

        if var4 == 0 or var4 == #str1 then
            return str1
        end

        return str2, (str1:sub(var4 + 1))
    end,
    SplitBy = SplitBy
}
