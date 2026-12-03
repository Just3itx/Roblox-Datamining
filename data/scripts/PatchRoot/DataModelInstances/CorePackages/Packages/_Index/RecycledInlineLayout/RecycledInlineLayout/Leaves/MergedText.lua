-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:46Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local TextBase = require(RecycledInlineLayout.Leaves.TextBase)
local TextView = require(RecycledInlineLayout.Leaves.TextView)
local _Types = require(RecycledInlineLayout.Types)
local defineLeaf = require(RecycledInlineLayout.Definitions.defineLeaf)
local getFontFace = require(RecycledInlineLayout.Utils.getFontFace)

local _, definition = defineLeaf({
    name = "MergedText",
    view = TextView,
    pool = TextView,
    props = {
        Markup = { layout = "none", delivery = "binding" },
        fontStyle = { layout = "none", delivery = "binding" },
        textStyle = { layout = "none", delivery = "binding" },
        strokeStyle = { layout = "none", delivery = "binding" },
        strokeThickness = { layout = "none", delivery = "binding" }
    },
    measure = function(arg1, arg2)
        local var1 = if arg1.fontStyle and arg1.fontStyle.FontSize then arg1.fontStyle.FontSize else 16
        return TextBase.withFoundationPadding(
            arg2.measureText(arg1.Markup or "", getFontFace(arg1.fontStyle), var1, true),
            arg1.fontStyle,
            arg2
        )
    end
})

return { definition = definition }
