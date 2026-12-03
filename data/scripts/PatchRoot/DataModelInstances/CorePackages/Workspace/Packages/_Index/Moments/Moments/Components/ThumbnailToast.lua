-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MomentsParent = script:FindFirstAncestor("Moments").Parent

local Foundation = require(MomentsParent.Foundation)
local React = require(MomentsParent.React)

local Button = Foundation.Button
local Image = Foundation.Image
local FoundationText = Foundation.Text
local View = Foundation.View

local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

local function ThumbnailToast(tbl1)
    local bool1 = not (tbl1.text == nil) and tbl1.text ~= ""
    local tbl2 = ({})
    local var1 = tbl1.actions or {}
    local num1 = math.min(#var1, 2)
    for i = 1, num1 do
        local var2 = var1[i]
        local str1 = `Action{i}`
        tbl2[str1] = React.createElement(Button, {
            text = var2.text,
            onActivated = var2.onActivated,
            variant = ButtonVariant.Standard,
            size = InputSize.Medium,
            fillBehavior = FillBehavior.Fill,
            LayoutOrder = num1 - i
        })
    end

    local createElement = React.createElement
    local var2 = View
    local tbl3 = {
        Size = UDim2.new(tbl1.width, UDim.new()),
        LayoutOrder = tbl1.LayoutOrder,
        tag = "col gap-small auto-y padding-medium radius-medium bg-over-media-0",
        testId = "--moments-thumbnail-toast"
    }

    local tbl4 = { Summary = 0, Actions = 0 }
    local createElement2 = React.createElement
    local var3 = View
    local tbl5 = { LayoutOrder = 1, tag = "row gap-small align-y-top size-full-0 auto-y" }

    local tbl6 = {
        Thumbnail = React.createElement(Image, {
            LayoutOrder = 1,
            Image = tbl1.thumbnail,
            ScaleType = Enum.ScaleType.Crop,
            tag = "size-1200-1200 radius-small bg-shift-200",
            testId = "--moments-thumbnail-toast--thumbnail"
        }),
        Content = React.createElement(View, { LayoutOrder = 2, tag = "fill auto-y col gap-xxsmall" }, {
            Header = React.createElement(FoundationText, {
                LayoutOrder = 1,
                Text = tbl1.title,
                tag = "size-full-0 auto-y text-title-small text-align-x-left text-truncate-end content-emphasis"
            }),
            Body = if bool1 then React.createElement(FoundationText, {
                LayoutOrder = 2,
                Text = tbl1.text,
                tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default"
            }) else nil
        })
    }
    tbl4.Summary = createElement2(var3, tbl5, tbl6)

    tbl4.Actions = if num1 > 0 then React.createElement(View, { LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y" }, tbl2) else nil
    return createElement(var2, tbl3, tbl4)
end

return ThumbnailToast
