-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:01:29Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local IXPService = game:GetService("IXPService")

local layerName = game:DefineFastString("SduiChartsSeeAllIxpLayer", "PlayerApp.Discovery.Charts.SeeAll.Exposure")

local function logChartsSeeAllExposure()
    IXPService:LogFlagLinkedUserLayerExposure(layerName)
end

return logChartsSeeAllExposure
