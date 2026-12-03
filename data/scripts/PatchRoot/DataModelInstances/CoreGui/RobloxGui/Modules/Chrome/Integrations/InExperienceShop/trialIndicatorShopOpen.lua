-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:02:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local isOutsideTrialIndicator = false

return {
    beginOutsideTrialIndicator = function()
        isOutsideTrialIndicator = true
    end,
    finishOutsideTrialIndicator = function()
        isOutsideTrialIndicator = false
    end,
    isOutsideTrialIndicator = function()
        return isOutsideTrialIndicator
    end
}
