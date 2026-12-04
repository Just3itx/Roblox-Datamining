-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:01:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParentParent = script.Parent.Parent.Parent
local RecommendationContextTypes = require(scriptParentParentParent.Analytics.Enums).RecommendationContextTypes

return function(arg1)
    if arg1 == nil then
        return nil
    end

    if type(arg1) ~= "string" then
        arg1 = arg1.rawValue()
    end

    local var1 = RecommendationContextTypes[arg1]

    if var1 then
        return (var1.rawValue())
    end

    return nil
end
