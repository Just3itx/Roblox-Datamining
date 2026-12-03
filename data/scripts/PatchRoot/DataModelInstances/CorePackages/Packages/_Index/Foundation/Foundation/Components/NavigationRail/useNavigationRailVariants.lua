-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")

local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

local _Tokens = require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(arg1)
    local var1 = arg1.Size.Size_100 * 64
    local size1800 = arg1.Size.Size_1800

    return {
        common = {
            block = { tag = "col size-full-0 auto-y" },
            body = { tag = "fill size-full-0" },
            column = { tag = "col flex-y-between auto-y" },
            container = { tag = "clip" },
            content = { tag = "col size-full-full" },
            edge = {
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0)
            },
            footerItems = {
                tag = "col gap-xxsmall size-full-0 auto-y padding-x-medium padding-bottom-small padding-top-xxsmall"
            },
            header = { tag = "col size-full-0 auto-y padding-x-medium padding-y-small" },
            items = {
                heldWidth = var1 - 2 * arg1.Size.Size_300,
                tag = "col gap-xxsmall size-full-0 auto-y padding-x-medium"
            },
            labeledList = { tag = "col gap-small size-full-0 auto-y" },
            widths = { collapsed = size1800, expanded = var1 }
        },
        collapsed = {
            [false] = {
                container = { width = var1 }
            },
            [true] = {
                container = { width = size1800 }
            }
        }
    }
end

return function(arg1, bool1: boolean)
    local var1 = VariantsContext.useVariants("NavigationRail", variantsFactory, arg1)
    return composeStyleVariant(var1.common, var1.collapsed[bool1])
end
