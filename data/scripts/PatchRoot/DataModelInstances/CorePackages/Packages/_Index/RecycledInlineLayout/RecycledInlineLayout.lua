-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:17Z
-- Luau bytecode version: 14 | Luau type version: 3
local _Types = require(script.Types)
local InlineLayout = require(script.Components.InlineLayout)
local Image = require(script.Leaves.Image)
local Link = require(script.Spans.Link)
local _RichText = require(script.Utils.RichText)
local SelectableText = require(script.Leaves.SelectableText)
local _SplitText = require(script.Utils.SplitText)
local Text = require(script.Leaves.Text)
local Toolkit = require(script.Toolkit)
local ViewRecyclerReact = require(script.Parent.ViewRecyclerReact)
local _defineDecoration = require(script.Definitions.defineDecoration)
local _defineLeaf = require(script.Definitions.defineLeaf)
local _defineSpan = require(script.Definitions.defineSpan)

return {
    isSupported = ViewRecyclerReact.useRectPlacement ~= nil,
    InlineLayout = InlineLayout,
    RecyclingScope = require(script.Components.RecyclingScope).RecyclingScope,
    Text = Text.Text,
    SelectableText = SelectableText.SelectableText,
    Image = Image.Image,
    Link = Link.Link,
    HardBreak = require(script.Definitions.HardBreak),
    isElement = require(script.Definitions.isElement),
    measureNaturalWidth = require(script.Layout.measureNaturalWidth),
    definitions = {
        Text = Text.definition,
        SelectableText = SelectableText.definition,
        Image = Image.definition,
        Link = Link.definition,
        LinkDecoration = Link.LinkDecoration
    },
    defineLeaf = Toolkit.defineLeaf,
    defineSpan = Toolkit.defineSpan,
    defineDecoration = Toolkit.defineDecoration,
    useReportedSize = Toolkit.useReportedSize,
    useReportedFrameSize = Toolkit.useReportedFrameSize,
    TextLeaf = Toolkit.TextLeaf,
    RichText = Toolkit.RichText,
    SplitText = Toolkit.SplitText,
    Utils = Toolkit.Utils
}
