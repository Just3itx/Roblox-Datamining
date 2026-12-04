-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:42:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent
local React = require(GroupsParent.React)
local Foundation = require(GroupsParent.Foundation)

local Radius = Foundation.Enums.Radius

local function SkeletonRow(tbl1)
    local var1 = Foundation.Hooks.useTokens()
    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center size-full-1000 padding-left-xsmall",
            LayoutOrder = tbl1.layoutOrder
        },
        {
            Leading = React.createElement(
                Foundation.View,
                { tag = "col align-x-center align-y-center size-1000-1000", LayoutOrder = 1 },
                {
                    LeadingSkeleton = React.createElement(
                        Foundation.Skeleton,
                        {
                            Size = UDim2.fromOffset(var1.Size.Size_600, var1.Size.Size_600),
                            radius = Radius.Small
                        }
                    )
                }
            ),
            Name = React.createElement(
                Foundation.View,
                { tag = "row align-y-center fill size-0-full padding-x-small", LayoutOrder = 2 },
                {
                    NameSkeleton = React.createElement(
                        Foundation.View,
                        {
                            Size = UDim2.new(1, 0, 0, var1.Size.Size_350),
                            sizeConstraint = {
                                MaxSize = Vector2.new(200, math.huge)
                            }
                        },
                        {
                            Bar = React.createElement(Foundation.Skeleton, { Size = UDim2.fromScale(1, 1), radius = Radius.Small })
                        }
                    )
                }
            )
        }
    )
end

local function GroupSidebarSkeleton()
    local var1 = Foundation.Hooks.useTokens()
    local tbl1 = {}
    for layoutOrder = 1, 3 do
        tbl1[`Row_{layoutOrder}`] = React.createElement(SkeletonRow, { layoutOrder = layoutOrder })
    end

    return React.createElement(Foundation.View, {
        tag = "col gap-xxsmall size-full-0 auto-y",
        padding = {
            left = UDim.new(0, var1.Padding.Medium),
            right = UDim.new(0, var1.Padding.Medium)
        },
        testId = "GroupSidebar.Skeleton"
    }, tbl1)
end

return GroupSidebarSkeleton
