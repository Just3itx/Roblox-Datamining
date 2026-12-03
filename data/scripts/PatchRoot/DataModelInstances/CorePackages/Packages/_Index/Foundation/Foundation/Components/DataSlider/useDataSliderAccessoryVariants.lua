-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:40Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")

local DataSliderAccessoryPlacement = require(Foundation.Enums.DataSliderAccessoryPlacement)

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

local _Tokens = require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(_)
    local tbl1 = {
        container = { tag = "fill auto-y" },
        text = { tag = "size-full-0 auto-y text-truncate-end" }
    }
    return {
        common = {
            container = { tag = "row align-y-center" },
            text = { tag = "text-label-medium content-default" }
        },
        placements = {
            [DataSliderAccessoryPlacement.Bottom] = tbl1,
            [DataSliderAccessoryPlacement.Top] = tbl1,
            [DataSliderAccessoryPlacement.Sides] = {
                container = { tag = "auto-xy" },
                text = { tag = "auto-xy" }
            }
        },
        trackEnds = {
            Leading = {
                container = { tag = "align-x-left" },
                text = { tag = "text-align-x-left" }
            },
            Trailing = {
                container = { tag = "align-x-right" },
                text = { tag = "text-align-x-right" }
            }
        }
    }
end

return function(arg1, arg2, str1: string)
    local var1 = VariantsContext.useVariants("DataSliderAccessory", variantsFactory, arg1)
    return composeStyleVariant(var1.common, var1.placements[arg2], var1.trackEnds[str1])
end
