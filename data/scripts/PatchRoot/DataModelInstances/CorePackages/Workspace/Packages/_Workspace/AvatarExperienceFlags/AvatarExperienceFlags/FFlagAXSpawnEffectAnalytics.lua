-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:21:18Z
-- Luau bytecode version: 14 | Luau type version: 3
local FFlagAXBackgroundGenerationAnalytics = require(script.Parent.FFlagAXBackgroundGenerationAnalytics)
local FFlagAXInventoryItemsListImpressionLogging = require(script.Parent.FFlagAXInventoryItemsListImpressionLogging)
local FFlagAXSpawnEffects = require(script.Parent.FFlagAXSpawnEffects)
local FFlagAXUnifiedImpressionsOnThumbnail = require(script.Parent.FFlagAXUnifiedImpressionsOnThumbnail)

return game:DefineFastFlag("AXSpawnEffectAnalytics", false)
    and FFlagAXSpawnEffects
    and FFlagAXBackgroundGenerationAnalytics
    and FFlagAXInventoryItemsListImpressionLogging
    and FFlagAXUnifiedImpressionsOnThumbnail
