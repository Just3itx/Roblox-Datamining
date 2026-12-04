-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:02:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SduiFoundationParent = script:FindFirstAncestor("SduiFoundation").Parent

local Foundation = require(SduiFoundationParent.Foundation)
local React = require(SduiFoundationParent.React)

local FloatingBanner = Foundation.FloatingBanner

return React.memo(function(tbl1) -- name: SduiFloatingBanner
    local tbl2 = {
        isOpen = tbl1.isOpen == nil or tbl1.isOpen,
        title = tbl1.title,
        description = tbl1.description,
        actions = tbl1.primaryAction and {
            primary = {
                onActivated = tbl1.primaryAction
            }
        } or nil,
        onClose = tbl1.onClose,
        onCloseComplete = tbl1.onCloseComplete,
        testId = tbl1.testId
    }

    if tbl1.thumbnailComponent then
        tbl2.thumbnail = {
            type = "Slot",
            children = tbl1.thumbnailComponent
        }
    elseif tbl1.thumbnailIcon then
        tbl2.thumbnail = {
            type = "Icon",
            icon = tbl1.thumbnailIcon
        }
    elseif tbl1.thumbnailImage then
        tbl2.thumbnail = {
            type = "Image",
            image = tbl1.thumbnailImage
        }
    elseif tbl1.thumbnailUserId then
        tbl2.thumbnail = {
            type = "Avatar",
            userId = tbl1.thumbnailUserId,
            userPresence = tbl1.thumbnailUserPresence
        }
    end

    return React.createElement(FloatingBanner, tbl2)
end)
