-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:49Z
-- Luau bytecode version: 14 | Luau type version: 3
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")

local Toolkit = require(RecycledInlineLayout.Toolkit)

local TextLeaf = Toolkit.TextLeaf

local var1, definition = Toolkit.defineLeaf({
    name = "Text",
    view = TextLeaf.View,
    pool = TextLeaf.View,
    props = {
        Text = { layout = "split", delivery = "binding" },
        fontStyle = { layout = "measure", delivery = "binding" },
        SplitBy = { layout = "measure", delivery = "binding" },
        EngineTags = {
            layout = "measure",
            delivery = "binding",
            equals = Toolkit.Utils.deepEqual
        },
        textStyle = { layout = "none", delivery = "binding" },
        strokeStyle = { layout = "none", delivery = "binding" },
        strokeThickness = { layout = "none", delivery = "binding" }
    },
    measure = TextLeaf.measureFoundationText,
    split = TextLeaf.split,
    canForceSplit = true,
    trimStart = TextLeaf.trimStart,
    trimEnd = TextLeaf.trimEnd,
    merge = TextLeaf.createMerge(TextLeaf.label)
})

return { Text = var1, definition = definition }
