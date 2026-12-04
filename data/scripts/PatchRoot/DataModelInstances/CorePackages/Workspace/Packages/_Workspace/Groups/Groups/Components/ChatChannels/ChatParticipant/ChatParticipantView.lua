-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent

local React = require(GroupsParent.React)
local Foundation = require(GroupsParent.Foundation)
local _ChatOverflowMenuView = require(script.Parent.Parent.ChatOverflowMenuView)
local ChatOverflowMenuContainer = require(script.Parent.Parent.ChatOverflowMenuContainer)

local function ChatParticipantView(tbl1)
    local icon = tbl1.icon
    local createElement = React.createElement
    local view = Foundation.View
    local tbl2 = {
        tag = "row align-y-center gap-medium size-full-0 auto-y padding-x-small padding-y-medium",
        LayoutOrder = tbl1.LayoutOrder,
        testId = tbl1.testId
    }
    local tbl3 = { Icon = 0, Details = 0, CTA = 0, Overflow = 0 }
    local element

    if icon.iconType == "user" then
        element = React.createElement(Foundation.Avatar, {
            userId = icon.iconTargetId,
            size = Foundation.Enums.AvatarSize.Medium,
            LayoutOrder = 1,
            testId = `{tbl1.testId}--icon`
        })
    else
        element = React.createElement(Foundation.Text, {
            Text = icon.iconText,
            tag = "size-1000-1000 text-label-medium text-no-wrap text-align-x-center text-align-y-center text-truncate-end radius-medium bg-shift-200 content-default",
            LayoutOrder = 1,
            testId = `{tbl1.testId}--icon`
        })
    end

    tbl3.Icon = element

    local createElement2 = React.createElement
    local view2 = Foundation.View
    local tbl4 = { tag = "col fill size-0-0 auto-y", LayoutOrder = 2 }

    local tbl5 = { TitleRow = 0, Description = 0 }
    local createElement3 = React.createElement
    local view3 = Foundation.View
    local tbl6 = { tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 1 }

    local tbl7 = {
        Title = React.createElement(Foundation.Text, {
            Text = tbl1.title,
            tag = "shrink auto-xy text-title-medium text-no-wrap text-align-x-left text-truncate-split content-default",
            LayoutOrder = 1,
            testId = `{tbl1.testId}--title`
        }),
        TitlePill = 0
    }
    local element2

    if tbl1.titlePill then
        element2 = React.createElement(Foundation.Badge, {
            text = tbl1.titlePill.label,
            variant = tbl1.titlePill.variant or Foundation.Enums.BadgeVariant.Standard,
            shape = Foundation.Enums.BadgeShape.Pill,
            size = Foundation.Enums.BadgeSize.XSmall,
            LayoutOrder = 2,
            testId = `{tbl1.testId}--pill`
        })
    else
        element2 = nil
    end

    tbl7.TitlePill = element2
    tbl5.TitleRow = createElement3(view3, tbl6, tbl7)

    tbl5.Description = if tbl1.description == "" then nil else React.createElement(Foundation.Text, {
        Text = tbl1.description,
        tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-split content-muted",
        LayoutOrder = 2,
        testId = `{tbl1.testId}--description`
    })
    tbl3.Details = createElement2(view2, tbl4, tbl5)
    local element3

    if tbl1.ctaButton then
        element3 = React.createElement(Foundation.Button, {
            text = tbl1.ctaButton.title,
            onActivated = tbl1.ctaButton.action,
            variant = tbl1.ctaButton.type,
            size = Foundation.Enums.InputSize.Small,
            LayoutOrder = 3,
            testId = `{tbl1.testId}--cta`
        })
    else
        element3 = nil
    end

    tbl3.CTA = element3
    local element4

    if #tbl1.menu.menuItems > 0 then
        element4 = React.createElement(ChatOverflowMenuContainer, {
            menuItems = tbl1.menu.menuItems,
            isMenuOpen = tbl1.menu.isMenuOpen,
            onToggleMenu = tbl1.menu.onToggleMenu,
            onCloseMenu = tbl1.menu.onCloseMenu,
            LayoutOrder = 4,
            testId = tbl1.testId
        })
    else
        element4 = nil
    end

    tbl3.Overflow = element4
    return createElement(view, tbl2, tbl3)
end

return ChatParticipantView
