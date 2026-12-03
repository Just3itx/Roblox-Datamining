-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local React = require(RecycledInlineLayoutParent.React)

local RichText = require(RecycledInlineLayout.Utils.RichText)
local SplitText = require(RecycledInlineLayout.Utils.SplitText)
local _Types = require(RecycledInlineLayout.Types)
local getFontFace = require(RecycledInlineLayout.Utils.getFontFace)

local function fontSizeOf(arg1) -- Luacid: Inlined by compiler; 4 call sites recovered
    return if arg1.fontStyle and arg1.fontStyle.FontSize then arg1.fontStyle.FontSize else 16
end

local function measureString(arg1, str1: string, arg2)
    local fontFace = getFontFace(arg1.fontStyle)
    local var1 = fontSizeOf(arg1)

    if RichText.hasTags(arg1.EngineTags) then
        return arg2.measureText(RichText.format(str1, arg1.EngineTags), fontFace, var1, true)
    end
    return arg2.measureText(str1, fontFace, var1)
end

local function measure(arg1, arg2) -- Luacid: Inlined by compiler; 1 call site recovered
    return measureString(arg1, arg1.Text or "", arg2)
end

local function foundationTextPadding(arg1, tokens) -- Luacid: Inlined by compiler; 2 call sites recovered
    local var1 = arg1 and arg1.FontSize and arg1.LineHeight and arg1 or tokens and tokens.Typography and tokens.Typography.BodyLarge

    if var1 == nil or var1.FontSize == nil or var1.LineHeight == nil then
        return 0
    end

    return var1.FontSize * (var1.LineHeight - 1) / 2
end

local function withText(arg1, text: string) -- Luacid: Inlined by compiler; 4 call sites recovered
    local var1 = table.clone(arg1)
    var1.Text = text
    return var1
end

local font = Font.fromEnum(Enum.Font.BuilderSans)

local function withDefaultColor(textStyle, arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    local default = arg1.Color.Content.Default
    return textStyle:map(function(arg2)
        return {
            Color3 = if arg2 and arg2.Color3 ~= nil then arg2.Color3 else default.Color3,
            Transparency = if arg2 and arg2.Transparency ~= nil then arg2.Transparency else default.Transparency
        }
    end)
end

local function fontFaceOf(fontStyle) -- Luacid: Inlined by compiler; 2 call sites recovered
    return fontStyle:map(function(arg1)
        return getFontFace(arg1) or font
    end)
end

local function fontSizeBinding(fontStyle) -- Luacid: Inlined by compiler; 2 call sites recovered
    return fontStyle:map(function(arg1)
        return if arg1 and arg1.FontSize then arg1.FontSize else 16
    end)
end

local function lineHeightOf(arg1)
    return if arg1.fontStyle and arg1.fontStyle.LineHeight then arg1.fontStyle.LineHeight else 1
end

local function colorHex(color3: Color3) -- Luacid: Inlined by compiler; 2 call sites recovered
    return string.format("#%02X%02X%02X", math.round(color3.R * 255), math.round(color3.G * 255), math.round(color3.B * 255))
end

local function strokeTag(strokeStyle, strokeThickness: number?)
    if strokeStyle == nil then
        return nil
    end
    local attributes = {
        thickness = tostring(strokeThickness or 1),
        transparency = tostring(strokeStyle.Transparency or 0)
    }
    if strokeStyle.Color3 ~= nil then
        attributes.color = colorHex(strokeStyle.Color3)
    end
    return { name = "stroke", attributes = attributes }
end

local function content(text: string, engineTags, arg1)
    local var1 = if RichText.hasTags(engineTags) then RichText.format(text, engineTags) else RichText.escape(text)

    if arg1 ~= nil then
        var1 = `{RichText.openTag(arg1)}{var1}</stroke>`
    end
    return var1
end

local function markup(arg1, arg2)
    local var1 = if arg2.strokeStyle == nil then strokeTag(arg1.strokeStyle, arg1.strokeThickness) else nil
    local var2 = content(arg1.Text or "", arg1.EngineTags, var1)

    local var3 = getFontFace(arg1.fontStyle) or font
    local var4 = getFontFace(arg2.fontStyle) or font
    if var3.Style == Enum.FontStyle.Italic and var4.Style ~= Enum.FontStyle.Italic then
        var2 = `<i>{var2}</i>`
    end

    local attributes = {}
    if var3.Family ~= var4.Family then
        attributes.family = var3.Family
    end
    if var3.Weight ~= var4.Weight then
        attributes.weight = tostring(var3.Weight.Value)
    end

    if fontSizeOf(arg1) ~= fontSizeOf(arg2) then
        attributes.size = tostring((fontSizeOf(arg1)))
    end
    local textStyle = arg1.textStyle or {}
    local textStyle2 = arg2.textStyle or {}

    if textStyle.Color3 ~= nil and textStyle.Color3 ~= textStyle2.Color3 then
        attributes.color = colorHex(textStyle.Color3)
    end
    local textStyleTransparency = textStyle.Transparency or 0
    if textStyleTransparency ~= (textStyle2.Transparency or 0) then
        attributes.transparency = tostring(textStyleTransparency)
    end
    if next(attributes) ~= nil then
        var2 = `{RichText.openTag({ name = "font", attributes = attributes })}{var2}</font>`
    end
    return var2
end

local function isItalic(arg1): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    return (getFontFace(arg1.fontStyle) or font).Style == Enum.FontStyle.Italic
end

local function hasColor(arg1): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    return not (arg1.textStyle == nil) and arg1.textStyle.Color3 ~= nil
end

local function firstWhere(tbl1, func1: (...any) -> (...any)) -- Luacid: unused: defined but never referenced
    for _, value in tbl1 do
        if func1(value) then
            return value
        end
    end
    return tbl1[1]
end

local function base(tbl1)
    local tbl2 = { fontStyle = 0, textStyle = 0, strokeStyle = 0, strokeThickness = 0 }
    local function func2(arg1): boolean -- Luacid: Inlined by compiler; 1 call site recovered
        return not isItalic(arg1)
    end

    local bool1 = false
    local var1

    for _, value in tbl1 do
        if func2(value) then
            var1 = value
            bool1 = true
            break
        end
    end

    if not bool1 then
        var1 = tbl1[1]
    end

    tbl2.fontStyle = var1.fontStyle
    local function func3(arg1): boolean -- Luacid: Inlined by compiler; 1 call site recovered
        return not hasColor(arg1)
    end

    local bool2 = false
    local var2

    for _, value in tbl1 do
        if func3(value) then
            var2 = value
            bool2 = true
            break
        end
    end

    if not bool2 then
        var2 = tbl1[1]
    end

    tbl2.textStyle = var2.textStyle

    tbl2.strokeStyle = tbl1[1].strokeStyle
    tbl2.strokeThickness = tbl1[1].strokeThickness
    return tbl2
end

return {
    createMerge = function(label)
        return {
            canMerge = function(): boolean
                return true
            end,
            labelKey = lineHeightOf,
            markup = markup,
            base = base,
            sharedOnly = { "strokeStyle", "strokeThickness" },
            label = label
        }
    end,
    measure = measure,
    measureFoundationText = function(arg1, arg2)
        local var1 = measure(arg1, arg2)

        local fontStyle = arg1.fontStyle
        return var1 + Vector2.new(0, foundationTextPadding(fontStyle, arg2.tokens) * 2)
    end,
    withFoundationPadding = function(vector2: Vector2, arg1, arg2)
        return vector2 + Vector2.new(0, foundationTextPadding(arg1, arg2.tokens) * 2)
    end,
    split = function(arg1, num1: number, bool1: boolean, arg2)
        local var1 = if bool1 then SplitText.SplitBy.Symbol else arg1.SplitBy or SplitText.SplitBy.Word

        local var2, var3 = SplitText.split(var1, function(arg3)
            return measureString(arg1, arg3, arg2).X
        end, arg1.Text or "", num1)
        if var3 == nil then
            return arg1, nil
        end

        return withText(arg1, var2), (withText(arg1, var3))
    end,
    trimStart = function(arg1)
        local text = arg1.Text or ""
        local var1 = string.gsub(text, "^%s+", "")
        if var1 == "" then
            return nil
        elseif var1 == text then
            return arg1
        end

        return withText(arg1, var1)
    end,
    trimEnd = function(arg1)
        local text = arg1.Text or ""
        local var1 = string.gsub(text, "%s+$", "")
        if var1 == text then
            return arg1
        end

        return withText(arg1, var1)
    end,
    styleProps = function(arg1, arg2)
        local fontStyle = arg1.fontStyle
        local var1 = withDefaultColor(arg1.textStyle, arg2)

        return {
            TextColor3 = var1:map(function(arg3)
                return arg3.Color3
            end),
            TextTransparency = var1:map(function(arg3)
                return arg3.Transparency
            end),
            FontFace = fontFaceOf(fontStyle),
            TextSize = fontSizeBinding(fontStyle),
            LineHeight = fontStyle:map(function(arg3)
                return if arg3 and arg3.LineHeight then arg3.LineHeight else 1
            end),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        }
    end,
    foundationProps = function(arg1, arg2)
        local fontStyle = arg1.fontStyle
        return {
            fontStyle = {
                Font = fontFaceOf(fontStyle),
                FontSize = fontSizeBinding(fontStyle)
            },
            textStyle = withDefaultColor(arg1.textStyle, arg2),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        }
    end,
    useLineHeight = function(arg1)
        local var1 = React.useRef(nil)
        React.useLayoutEffect(function()
            local function apply(arg2) -- Luacid: Inlined by compiler; 1 call site recovered
                local current = var1.current
                if current ~= nil then
                    current.LineHeight = if arg2 and arg2.LineHeight then arg2.LineHeight else 1
                end
            end
            apply((arg1:getValue()))
            return React.__subscribeToBinding(arg1, apply)
        end, { arg1 })
        return var1
    end
}
