-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:21:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local IAPExperienceParent = script:FindFirstAncestor("IAPExperience").Parent

local Signals = require(IAPExperienceParent.Signals)

local var1, var2 = Signals.createSignal(nil)
local var3, var4 = Signals.createSignal(false)

local module = {}

function module.setTrigger(arg1)
    var2(arg1)
end

function module.setActive(bool1: boolean)
    var4(bool1)
end

function module.reset()
    var2(nil)
    var4(false)
end

function module.isOpen()
    return var3(false)
end

function module.ownsInput(arg1)
    if var3(false) then
        return true
    end
    local var5 = var1(false)
    return not (var5 == nil or arg1 == nil) and (arg1 == var5 or arg1:IsDescendantOf(var5))
end

return module
