-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:29Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")

local ChipSize = require(Foundation.Enums.ChipSize)

local ChipGroupVariant = require(Foundation.Enums.ChipGroupVariant)

local _Tokens = require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(arg1)
    return {
        gap = {
            [ChipSize.Small] = arg1.Padding.XSmall,
            [ChipSize.Medium] = arg1.Padding.Small
        },
        variants = {
            [ChipGroupVariant.Row] = { isWrapped = false },
            [ChipGroupVariant.Wrap] = { isWrapped = true }
        }
    }
end
return function(arg1, arg2, arg3)
    local var1 = VariantsContext.useVariants("ChipGroup", variantsFactory, arg1)
    return {
        isWrapped = var1.variants[arg2].isWrapped,
        gap = var1.gap[arg3]
    }
end
