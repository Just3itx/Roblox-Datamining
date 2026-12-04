-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:28Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Players = game:GetService("Players")

local function getLocalUserId(): number?
    local localPlayer = Players.LocalPlayer
    return if localPlayer == nil then nil else localPlayer.UserId
end

return getLocalUserId
