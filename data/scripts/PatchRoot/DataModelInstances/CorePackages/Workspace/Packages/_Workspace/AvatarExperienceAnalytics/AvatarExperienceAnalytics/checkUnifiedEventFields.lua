-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:01:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local UnifiedEventTypes = require(script.Parent.Generated.UnifiedEventTypes)

local function hasValidValue(arg1, arg2): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    local toEnum = arg1.toEnum
    if toEnum ~= nil then
        return type(arg2) == "number" and toEnum(arg2) ~= nil
    end
    local luauType = arg1.luauType
    return luauType == nil or type(arg2) == luauType
end

local function hasValidValues(tbl1)
    for k, payloadKeyCheck in UnifiedEventTypes.PayloadKeyChecks do
        local var1 = tbl1[k]

        if var1 ~= nil and not hasValidValue(payloadKeyCheck, var1) then
            return false
        end
    end
    return true
end

local function hasAll(tbl1, required) -- Luacid: Inlined by compiler; 1 call site recovered
    for _, value in required do
        if tbl1[value] == nil then
            return false
        end
    end
    return true
end

local function hasAny(tbl1, forbidden) -- Luacid: Inlined by compiler; 1 call site recovered
    for _, value in forbidden do
        if tbl1[value] ~= nil then
            return true
        end
    end
    return false
end

local function hasAction(arg1, action) -- Luacid: Inlined by compiler; 1 call site recovered
    for _, action2 in arg1.actions do
        if action2 == action then
            return true
        end
    end
    return false
end

local function matchesShape(tbl1, action, arg1)
    if not hasAction(arg1, action) or not hasAll(tbl1, arg1.required) or hasAny(tbl1, arg1.forbidden) then
        return false
    end
    local anyOf = arg1.anyOf
    local bool1

    if anyOf == nil then
        bool1 = true
    else
        for _, value in anyOf do
            if tbl1[value] ~= nil then
                return true
            end
        end

        bool1 = false
    end

    return bool1
end

local function checkUnifiedEventFields(arg1)
    if not hasValidValues(arg1) then
        return false
    end
    for _, value in UnifiedEventTypes.PayloadShapes do
        if matchesShape(arg1, arg1.action, value) then
            return true
        end
    end
    return false
end

return checkUnifiedEventFields
