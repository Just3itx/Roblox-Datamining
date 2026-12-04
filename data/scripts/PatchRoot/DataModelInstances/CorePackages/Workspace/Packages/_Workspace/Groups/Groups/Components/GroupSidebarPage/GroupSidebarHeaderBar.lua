-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent
local React = require(GroupsParent.React)
local Foundation = require(GroupsParent.Foundation)

local IconName = Foundation.Enums.IconName

local function backButton(tbl1, layoutOrder: number?)
    return React.createElement(Foundation.IconButton, {
        icon = IconName.ChevronLargeLeft,
        size = Foundation.Enums.InputSize.Medium,
        variant = Foundation.Enums.ButtonVariant.Utility,
        isCircular = true,
        onActivated = tbl1.onBack,
        LayoutOrder = layoutOrder,
        testId = "GroupSidebar.Back"
    })
end

local function createAction(tbl1, create)
    return React.createElement(
        Foundation.View,
        { tag = "row align-y-center auto-xy", LayoutOrder = 3 },
        {
            Tooltip = React.createElement(Foundation.Tooltip, { title = tbl1.createLabel or "" }, { Create = create })
        }
    )
end

local function CompactHeaderBar(tbl1)
    return React.createElement(Foundation.View, {
        tag = "row align-y-center gap-small size-full-1400 padding-x-medium",
        LayoutOrder = tbl1.LayoutOrder,
        testId = "GroupSidebar.Header"
    }, {
        Back = backButton(tbl1, 1),
        Label = React.createElement(Foundation.View, {
            tag = "row align-y-center fill size-0-full",
            LayoutOrder = 2
        }, {
            Title = React.createElement(Foundation.Text, {
                Text = tbl1.title,
                tag = "size-full-0 auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
                testId = "GroupSidebar.Title"
            })
        }),
        Actions = createAction(
            tbl1,
            React.createElement(Foundation.IconButton, {
                icon = IconName.PlusSmall,
                size = Foundation.Enums.InputSize.Medium,
                variant = Foundation.Enums.ButtonVariant.Utility,
                isCircular = true,
                onActivated = tbl1.onCreate,
                isDisabled = not tbl1.canCreate,
                testId = "GroupSidebar.Create"
            })
        )
    })
end

local function GroupSidebarHeaderBar(tbl1)
    local var1 = Foundation.Hooks.useTokens()
    if tbl1.isCompactTouch then
        return React.createElement(CompactHeaderBar, tbl1)
    end
    local uDim = UDim.new(0, var1.Padding.Medium)
    local createElement = React.createElement
    local view = Foundation.View
    local tbl2 = {
        tag = "col size-full-0 auto-y",
        padding = { top = uDim, left = uDim, right = uDim },
        LayoutOrder = tbl1.LayoutOrder,
        testId = "GroupSidebar.Header"
    }
    local tbl3 = { Bar = 0, Divider = 0 }
    local createElement2 = React.createElement
    local view2 = Foundation.View
    local tbl4 = {
        tag = "row align-y-center size-full-1000 padding-left-xsmall padding-right-small",
        LayoutOrder = 1
    }

    local tbl5 = {
        Back = React.createElement(Foundation.View, { tag = "size-1000-1000", LayoutOrder = 1 }, { Button = backButton(tbl1) }),
        Label = React.createElement(Foundation.View, {
            tag = "fill size-0-full padding-x-small",
            LayoutOrder = 2
        }, {
            Title = React.createElement(Foundation.Text, {
                Text = tbl1.title,
                tag = "size-full text-title-large text-align-x-left text-truncate-end content-emphasis",
                testId = "GroupSidebar.Title"
            })
        }),
        Actions = createAction(
            tbl1,
            React.createElement(
                Foundation.View,
                {
                    tag = "col align-x-center align-y-center size-600-600 radius-small",
                    onActivated = if tbl1.canCreate then tbl1.onCreate else nil,
                    isDisabled = not tbl1.canCreate,
                    GroupTransparency = if tbl1.canCreate then nil else 0.5,
                    testId = "GroupSidebar.Create"
                },
                {
                    Icon = React.createElement(Foundation.Icon, { name = IconName.PlusSmall, size = Foundation.Enums.IconSize.Large })
                }
            )
        )
    }
    tbl3.Bar = createElement2(view2, tbl4, tbl5)

    tbl3.Divider = React.createElement(Foundation.View, {
        tag = "size-full-0 auto-y",
        padding = {
            top = uDim,
            left = UDim.new(0, var1.Padding.XSmall),
            right = UDim.new(0, var1.Padding.XSmall)
        },
        LayoutOrder = 2
    }, {
        Line = React.createElement(Foundation.Divider, {})
    })
    return createElement(view, tbl2, tbl3)
end

return GroupSidebarHeaderBar
