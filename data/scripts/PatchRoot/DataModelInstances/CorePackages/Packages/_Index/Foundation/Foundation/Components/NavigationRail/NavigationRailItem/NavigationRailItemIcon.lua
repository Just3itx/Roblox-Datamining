-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:31:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Foundation = script:FindFirstAncestor("Foundation")
local FoundationParent = Foundation.Parent

local BuilderIcons = require(FoundationParent.BuilderIcons)
local React = require(FoundationParent.React)

local AccessoryType = require(Foundation.Enums.AccessoryType)
local Avatar = require(Foundation.Components.Avatar)
local AvatarSize = require(Foundation.Enums.AvatarSize)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local Icon = require(Foundation.Components.Icon)
local _IconSize = require(Foundation.Enums.IconSize)
local Image = require(Foundation.Components.Image)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
local _Types = require(Foundation.Components.Types)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)

local IconVariant = BuilderIcons.IconVariant

local value = {
    isIconSize = true,
    colorNamespace = ColorNamespace.Color
}
local function NavigationRailItemIcon(tbl2)
    local icon = tbl2.icon
    local name = nil
    local var1 = nil
    if typeof(icon) == "table" then
        if icon.type == "Image" then
            return React.createElement(
                Image,
                {
                    Image = icon.image,
                    ScaleType = Enum.ScaleType.Crop,
                    tag = "size-600-600 radius-small",
                    testId = tbl2.testId
                }
            )
        end

        if icon.type == AccessoryType.Avatar then
            return React.createElement(
                PresentationContext.Provider,
                { value = value },
                {
                    Avatar = React.createElement(Avatar, { userId = icon.userId, size = AvatarSize.Large, testId = tbl2.testId })
                }
            )
        end
        name = icon.name
        var1 = icon.variant
    elseif typeof(icon) == "string" then
        name = icon
    end

    if name == nil then
        return nil
    end
    local createElement = React.createElement
    local var2 = Icon
    local tbl3 = { name = name, variant = 0, size = 0, style = 0, testId = 0 }
    if not var1 then
        if tbl2.isActive and iconMigrationUtils.isBuilderOrMigratedIcon(name) then
            var1 = IconVariant.Filled
        else
            var1 = nil
        end
    end

    tbl3.variant = var1

    tbl3.size = tbl2.size
    tbl3.style = tbl2.style
    tbl3.testId = tbl2.testId
    return createElement(var2, tbl3)
end

return NavigationRailItemIcon
