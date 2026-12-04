-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:41:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local _chatTypes = require(script.Parent.chatTypes)
local thoughtHeading = require(script.Parent.thoughtHeading)

local function normalize(title: string)
    local str1 = string.lower(title)
    local var1 = string.gsub(str1, "[%p%c]", " ")
    local var2 = string.gsub(var1, "%s+", " ")
    return (string.match(var2, "^%s*(.-)%s*$"))
end

local function sameTitle(title: string, title2: string): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    local var1 = normalize(title)
    return not (var1 == "") and var1 == normalize(title2)
end

local function readsAsSameStep(tbl1, tbl2) -- Luacid: Inlined by compiler; 1 call site recovered
    if tbl1.isFailed == true ~= (tbl2.isFailed == true) then
        return false
    end
    if not (tbl1.isFallback or tbl2.isFallback) then
        return (sameTitle(tbl1.title, tbl2.title))
    end

    return tbl1.isFallback == tbl2.isFallback and tbl1.toolKey == tbl2.toolKey
end

local function mergeRepeats(tbl1)
    local result = {}
    for _, value in tbl1 do
        local var1 = result[#result]

        if var1 ~= nil and readsAsSameStep(var1, value) then
            if value.isFallback then
                var1.title = value.title
            end
            var1.itemIndex = value.itemIndex
            var1.isThought = value.isThought
            if value.body ~= nil then
                var1.body = if var1.body ~= nil then `{var1.body}\n\n{value.body}` else value.body
            end
        else
            table.insert(result, table.clone(value))
        end
    end
    return result
end

local function isActiveCall(arg1): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    return arg1.kind == "tool_call" and (arg1.status == "pending" or arg1.status == "in_progress" or arg1.status == nil)
end

local function joinParagraphs(str1: string?, str2: string?) -- Luacid: Inlined by compiler; 4 call sites recovered
    if str1 == nil or str1 == "" then
        return str2
    elseif str2 == nil or str2 == "" then
        return str1
    end
    return `{str1}\n\n{str2}`
end

local function groupSteps(tbl1, func1: (...any) -> (...any), bool1: boolean)
    local result = {}
    local var1 = nil
    for itemIndex, value2 in tbl1 do
        if value2.kind == "thought" then
            local var2 = thoughtHeading.splitThought(value2.text)
            local title = var2.title
            if title ~= nil then
                local tbl2 = {
                    key = `Step{itemIndex}`,
                    title = title,
                    body = 0,
                    isThought = true,
                    itemIndex = 0
                }
                local body = if var2.body == "" then nil else var2.body
                tbl2.body = joinParagraphs(var1, body)

                tbl2.itemIndex = itemIndex
                table.insert(result, tbl2)
                var1 = nil
            elseif var2.body ~= "" then
                local body = var2.body
                var1 = joinParagraphs(var1, body)
            end
        elseif value2.kind == "tool_call" then
            if value2.status == "failed" then
                table.insert(
                    result,
                    {
                        key = `Step{itemIndex}`,
                        title = func1(value2),
                        isFailed = true,
                        isThought = false,
                        itemIndex = itemIndex
                    }
                )
            else
                local displaySummary = value2.displaySummary
                local var2 = result[#result]
                if displaySummary == nil and var2 ~= nil and not (var2.isFailed or var2.isFallback) then
                    var2.body = joinParagraphs(var2.body, var1)
                    var1 = nil
                else
                    table.insert(result, {
                        key = `Step{itemIndex}`,
                        title = displaySummary or func1(value2),
                        body = var1,
                        isThought = false,
                        isFallback = displaySummary == nil,
                        toolKey = if displaySummary == nil then value2.title or "" else nil,
                        itemIndex = itemIndex
                    })
                    var1 = nil
                end
            end
        end
    end

    local var2 = result[#result]
    if not bool1 and var1 ~= nil and var2 ~= nil and not var2.isFailed then
        var2.body = joinParagraphs(var2.body, var1)
    end
    return result
end

local function findFirstActiveCallIndex(tbl1) -- Luacid: Inlined by compiler; 1 call site recovered
    for value, value2 in tbl1 do
        if isActiveCall(value2) then
            return value
        end
    end
    return nil
end

local function findRunningStep(tbl1, tbl2, bool1: boolean) -- Luacid: Inlined by compiler; 1 call site recovered
    local var1 = tbl1[#tbl1]
    if var1 == nil then
        return nil
    end
    if bool1 then
        return var1
    end

    if not var1.isThought then
        return nil
    end
    for i = var1.itemIndex + 1, #tbl2 do
        if tbl2[i].kind == "tool_call" then
            return nil
        end
    end
    return var1
end

local function buildStepRows(tbl1, func1: (...any) -> (...any), bool1: boolean)
    local firstActiveCallIndex = if bool1 then findFirstActiveCallIndex(tbl1) else nil
    local var1 = if firstActiveCallIndex == nil then tbl1 else table.move(tbl1, 1, firstActiveCallIndex, 1, {})
    local tbl2 = mergeRepeats((groupSteps(var1, func1, bool1)))
    local runningStep = if bool1 then findRunningStep(tbl2, tbl1, firstActiveCallIndex ~= nil) else nil
    local stepRows = {}
    for _, value in tbl2 do
        table.insert(stepRows, {
            key = value.key,
            title = value.title,
            body = value.body,
            isFailed = value.isFailed,
            isRunning = value == runningStep or nil
        })
    end
    return stepRows
end

return {
    buildStepRows = buildStepRows,
    hasSteps = function(tbl1): boolean
        return #buildStepRows(tbl1, function(): string
            return ""
        end, false) > 0
    end,
    isActiveCall = isActiveCall
}
