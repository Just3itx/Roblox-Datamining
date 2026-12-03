-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Constants = require(script.Parent.Constants)

local module = {}

function module.createLayout(num1: number, width: number, restTop: number, cardHeight: number)
    local pullCanvasRange = Constants.PULL_CANVAS_RANGE
    return {
        restTop = restTop,
        restLeft = math.floor((num1 - width) / 2),
        width = width,
        cardHeight = cardHeight,
        rest = pullCanvasRange,
        exit = pullCanvasRange + restTop + cardHeight + Constants.EXIT_MARGIN
    }
end

function module.offsetForCanvas(rest: number, tbl1)
    if tbl1.rest <= rest then
        return tbl1.rest - rest
    end
    local var1 = tbl1.rest - rest
    local pullLimit = Constants.PULL_LIMIT
    return pullLimit * (1 - 1 / (1 + Constants.PULL_RESISTANCE * var1 / pullLimit))
end

function module.canvasForOffset(num1: number, tbl1)
    if num1 <= 0 then
        return tbl1.rest - num1
    end
    local num2 = math.min(num1 / Constants.PULL_LIMIT, 0.999)
    return tbl1.rest - num1 / (Constants.PULL_RESISTANCE * (1 - num2))
end

function module.offsetSlope(rest: number, tbl1)
    if tbl1.rest <= rest then
        return 1
    end
    local var1 = tbl1.rest - rest
    local var2 = 1 + Constants.PULL_RESISTANCE * var1 / Constants.PULL_LIMIT
    return Constants.PULL_RESISTANCE / (var2 * var2)
end

function module.cardCanvasPosition(rest: number, bool1: boolean, tbl1)
    local var1 = rest + module.offsetForCanvas(rest, tbl1)
    if bool1 then
        return tbl1.restLeft, var1 + tbl1.restTop
    end
    return 0, var1
end

function module.resolveRelease(num1: number, num2: number, num3: number): string
    return if num1 + num2 * Constants.THROW_SENSITIVITY <= -num3 * Constants.DISMISS_FRACTION then "dismiss" else "rest"
end

function module.isOffscreen(rest: number, tbl1): boolean
    return tbl1.restTop + module.offsetForCanvas(rest, tbl1) + tbl1.cardHeight <= 0
end

return module
