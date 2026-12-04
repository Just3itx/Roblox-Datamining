-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:31:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent

local _types = require(scriptParent.types)

local module = {}

function module.request(arg1, submitterId: number, category: string, comment: string)
    return {
        abuseVector = "ad_v2",
        targetType = "ad_v2",
        category = category,
        comment = comment,
        submitterId = submitterId,
        targetIdStr = arg1.trackingData.encryptedAdTrackingData
    }
end

return module
