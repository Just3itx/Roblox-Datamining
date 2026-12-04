-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:01:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiCoreSystemParent = SduiCoreSystem.Parent
local _UniversalAppPolicy = require(SduiCoreSystemParent.UniversalAppPolicy)
local resolveSduiPolicyField = require(SduiCoreSystem.ClientBinding.resolveSduiPolicyField)

local function checkSingleField(arg1, arg2): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    if type(arg2) ~= "string" then
        return false
    end
    local var1, var2 = resolveSduiPolicyField(arg1, arg2)
    if var1 then
        return not not var2
    end
    local rawPolicy = arg1.getRawPolicy()
    return not (rawPolicy == nil) and not not rawPolicy[arg2]
end

local function checkAppPolicyCondition(arg1, arg2)
    if arg1 == nil or type(arg2) ~= "table" then
        return false
    end
    if #arg2 == 0 then
        return false
    end
    for _, value in arg2 do
        if not checkSingleField(arg1, value) then
            return false
        end
    end
    return true
end

return checkAppPolicyCondition
