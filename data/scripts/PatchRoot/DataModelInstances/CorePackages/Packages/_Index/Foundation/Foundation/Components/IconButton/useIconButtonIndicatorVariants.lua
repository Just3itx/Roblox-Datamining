-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent
local Dash = require(FoundationParent.Dash)

local IconButtonIndicatorType = require(Foundation.Enums.IconButtonIndicatorType)

local InputSize = require(Foundation.Enums.InputSize)

local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local _Tokens = require(Foundation.Providers.Style.Tokens)

local function func1(arg1)
    local function buildOffset(num1: number) -- Luacid: Inlined by compiler; 14 call sites recovered
        return {
            offset = num1 * arg1.Config.UI.Scale
        }
    end

    local function buildOffsets(num1: number, num2: number, num3: number, num4: number)
        return {
            [InputSize.XSmall] = buildOffset(num1),
            [InputSize.Small] = buildOffset(num2),
            [InputSize.Medium] = buildOffset(num3),
            [InputSize.Large] = buildOffset(num4)
        }
    end

    local function buildCountOffsets(num1: number, num2: number) -- Luacid: Inlined by compiler; 4 call sites recovered
        return {
            [InputSize.Medium] = buildOffset(num1),
            [InputSize.Large] = buildOffset(num2)
        }
    end

    local function buildDots(offsets, offsets2) -- Luacid: Inlined by compiler; 4 call sites recovered
        return {
            [IconButtonIndicatorType.Activity] = offsets,
            [IconButtonIndicatorType.Status] = offsets2
        }
    end

    local types = {
        [IconButtonIndicatorType.Activity] = { verticalDirection = -1 },
        [IconButtonIndicatorType.Status] = { verticalDirection = 1 }
    }

    local tbl2 = {
        size = StatusIndicatorSize.Small
    }
    local tbl3 = {
        size = StatusIndicatorSize.XXSmall
    }
    return {
        types = types,
        sizes = {
            [IconButtonIndicatorType.Activity] = {
                [InputSize.XSmall] = {
                    size = StatusIndicatorSize.XSmall
                },
                [InputSize.Small] = tbl2,
                [InputSize.Medium] = tbl2,
                [InputSize.Large] = tbl2
            },
            [IconButtonIndicatorType.Status] = {
                [InputSize.XSmall] = tbl3,
                [InputSize.Small] = tbl3,
                [InputSize.Medium] = tbl3,
                [InputSize.Large] = {
                    size = StatusIndicatorSize.XSmall
                }
            }
        },
        utility = {
            offsets = {
                dots = buildDots(buildOffsets(7, 9, 10, 11), (buildOffsets(6, 8, 10, 11))),
                count = buildCountOffsets(12, 16)
            },
            overMediaOffsets = {
                count = buildCountOffsets(12, 12)
            }
        },
        rounded = {
            offsets = {
                dots = buildDots(buildOffsets(10, 13, 17, 21), (buildOffsets(10, 14, 18, 21))),
                count = buildCountOffsets(16, 20)
            },
            overMediaOffsets = {
                dots = buildDots(buildOffsets(6, 8, 11, 14), (buildOffsets(7, 10, 13, 15)))
            }
        },
        circular = {
            offsets = {
                dots = buildDots(buildOffsets(9, 12, 15, 17), (buildOffsets(8, 11, 14, 16))),
                count = buildCountOffsets(15, 18)
            },
            overMediaOffsets = {}
        }
    }
end
return function(arg1, arg2, bool1: boolean, bool2: boolean, arg3, bool3: boolean, bool4: boolean)
    local var1 = VariantsContext.useVariants("IconButtonIndicator", func1, arg1)
    local var2 = if bool1 then if bool2 then var1.circular else var1.rounded else var1.utility

    local function getOffset(tbl1) -- Luacid: Inlined by compiler; 2 call sites recovered
        local var3 = if bool3 then tbl1.count elseif tbl1.dots then tbl1.dots[arg3] else nil
        return if var3 then var3[arg2] else {}
    end

    return Dash.join(
        var1.types[arg3],
        var1.sizes[arg3][arg2],
        getOffset(var2.offsets),
        not bool4 and {} or getOffset(var2.overMediaOffsets)
    )
end
