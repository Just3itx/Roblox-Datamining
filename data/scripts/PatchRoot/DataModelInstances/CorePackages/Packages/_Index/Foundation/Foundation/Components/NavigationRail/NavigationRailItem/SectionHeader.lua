-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local React = require(FoundationParent.React)

local Divider = require(Foundation.Components.Divider)
local SectionHeaderFade = require(script.Parent.SectionHeaderFade)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local useSectionHeaderLayout = require(script.Parent.useSectionHeaderLayout)

local function getSectionBreak(hasDivider: boolean, sectionTitle: string?, isCompact: boolean) -- Luacid: Inlined by compiler; 1 call site recovered
    if isCompact and sectionTitle ~= nil then
        return true, nil
    end
    return hasDivider, sectionTitle
end

local function SectionTitle(tbl1)
    local bool1 = tbl1.animatedTitleRowSize ~= nil
    local createElement = React.createElement
    local var1 = View
    local tbl2 = {
        LayoutOrder = 2,
        Size = if bool1 then tbl1.animatedTitleRowSize elseif tbl1.isHeld and tbl1.heldWidth ~= nil then UDim2.fromOffset(tbl1.heldWidth, 0) else UDim2.fromScale(1, 0),
        sizeConstraint = tbl1.titleMinHeight ~= nil and not bool1 and {
            MinSize = Vector2.new(0, tbl1.titleMinHeight)
        } or nil,
        tag = if bool1 then "row align-y-center padding-left-medium padding-right-small clip" else "row align-y-center auto-y padding-left-medium padding-right-small",
        testId = `{tbl1.testId}--section-title-row`
    }

    local tbl3 = {
        Text = React.createElement(Text, {
            tag = "size-full-0 auto-y text-caption-medium text-align-x-left text-truncate-end content-muted",
            testId = `{tbl1.testId}--section-title`,
            Text = tbl1.sectionTitle,
            textStyle = if tbl1.textTransparency == nil then nil else tbl1.textTransparency:map(function(transparency: number)
                return { Transparency = transparency }
            end)
        })
    }

    return createElement(var1, tbl2, tbl3)
end

local function PaddedDivider(tbl1)
    local element

    if tbl1.transparency ~= nil then
        element = React.createElement(SectionHeaderFade, {
            contentSize = Enum.AutomaticSize.Y,
            isFading = tbl1.isFading,
            LayoutOrder = if tbl1.dividerRevealSize == nil then 1 else nil,
            tag = "size-full-0 auto-y padding-y-small",
            testId = `{tbl1.testId}--divider-padding`,
            transparency = tbl1.transparency
        }, tbl1.divider)
    else
        element = React.createElement(View, {
            LayoutOrder = if tbl1.dividerRevealSize == nil then 1 else nil,
            tag = "size-full-0 auto-y padding-y-small",
            testId = `{tbl1.testId}--divider-padding`
        }, {
            Line = tbl1.divider
        })
    end
    if tbl1.dividerRevealSize == nil then
        return element
    end
    return React.createElement(
        View,
        {
            LayoutOrder = 1,
            Size = tbl1.dividerRevealSize,
            tag = "clip",
            testId = `{tbl1.testId}--divider-clip`
        },
        { Padded = element }
    )
end

local function SectionHeader(tbl1)
    local isHeld = tbl1.isHeld
    local heldWidth = tbl1.heldWidth
    local hasSectionPadding = tbl1.hasSectionPadding

    local var1, animatedTitleRowSize, var3, titleMinHeight = useSectionHeaderLayout(hasSectionPadding, tbl1.collapseProgress, tbl1.railWidth, isHeld, heldWidth)

    local bool1, sectionTitle = getSectionBreak(tbl1.hasDivider, tbl1.sectionTitle, tbl1.isCompact)
    local bool2 = not (tbl1.sectionTitle == nil) and not tbl1.hasDivider
    local bool3 = bool1 or bool2 and (tbl1.isTargetCollapsed == true or tbl1.isResizing == true)
    if not bool3 and sectionTitle == nil then
        return nil
    end

    local element = if bool3 then React.createElement(Divider, {
        LayoutOrder = 1,
        testId = if tbl1.hasDivider then `{tbl1.testId}--divider` else `{tbl1.testId}--section-divider`
    }) else nil

    if element ~= nil and hasSectionPadding then
        local createElement = React.createElement
        local func1 = PaddedDivider
        local tbl2 = {
            divider = element,
            dividerRevealSize = 0,
            isFading = 0,
            testId = 0,
            transparency = 0
        }

        if not bool2 then
            var3 = nil
        end

        tbl2.dividerRevealSize = var3
        tbl2.isFading = tbl1.isResizing == true
        tbl2.testId = tbl1.testId
        if not bool2 then
            var1 = nil
        end

        tbl2.transparency = var1
        element = createElement(func1, tbl2)
    elseif element ~= nil and bool2 and var1 ~= nil then
        element = React.createElement(SectionHeaderFade, {
            isFading = tbl1.isResizing == true,
            transparency = var1,
            contentSize = Enum.AutomaticSize.Y,
            tag = "size-full-0 auto-y",
            LayoutOrder = 1
        }, element)
    end

    return React.createElement(View, {
        tag = "col size-full-0 auto-y padding-bottom-xxsmall clip",
        LayoutOrder = 1,
        testId = if tbl1.sectionTitle == nil then nil else `{tbl1.testId}--section`
    }, {
        Divider = element,
        Title = if sectionTitle == nil then nil else React.createElement(SectionTitle, {
            animatedTitleRowSize = animatedTitleRowSize,
            heldWidth = heldWidth,
            isHeld = isHeld,
            sectionTitle = sectionTitle,
            testId = tbl1.testId,
            textTransparency = tbl1.collapseProgress,
            titleMinHeight = titleMinHeight
        })
    })
end

return SectionHeader
