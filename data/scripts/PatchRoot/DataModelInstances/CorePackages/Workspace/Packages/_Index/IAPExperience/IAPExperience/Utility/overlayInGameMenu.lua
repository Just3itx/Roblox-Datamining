-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:22:11Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParentParent = script.Parent.Parent.Parent
local React = require(scriptParentParentParent.React)
local AppCommonLib = require(scriptParentParentParent.AppCommonLib)
local FFlagKeepSideSheetOpenBesideMenu = require(scriptParentParentParent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu

return function(component)
    if AppCommonLib.IsVRAppBuild() or AppCommonLib.isTenFootInterface() then
        return component
    end

    local displayOrder = if FFlagKeepSideSheetOpenBesideMenu then require(scriptParentParentParent.InExperienceSideSheetStore.Constants).PurchasePromptDisplayOrder else 10

    return React.createElement(
        "ScreenGui",
        {
            Enabled = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Global,
            DisplayOrder = displayOrder,
            IgnoreGuiInset = true
        },
        { Component = component }
    )
end
