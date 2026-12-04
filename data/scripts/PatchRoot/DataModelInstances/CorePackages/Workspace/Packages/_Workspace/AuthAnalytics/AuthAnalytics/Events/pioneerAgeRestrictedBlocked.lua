-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:01:38Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local checkAndSendEvent = require(scriptParentParent.Utils.checkAndSendEvent)

return function(str1: string, source: string, playabilityStatus: string?)
    checkAndSendEvent(str1, "pioneerAgeRestrictedBlocked", { source = source, playabilityStatus = playabilityStatus })
end
