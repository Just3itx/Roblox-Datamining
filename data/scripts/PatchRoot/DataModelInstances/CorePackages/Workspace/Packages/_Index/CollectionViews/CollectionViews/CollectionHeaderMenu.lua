-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:11:34Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")

local CollectionViewsParent = script:FindFirstAncestor("CollectionViews").Parent

local React = require(CollectionViewsParent.React)
local AppBlox = require(CollectionViewsParent.AppBlox)
local _Foundation = require(CollectionViewsParent.Foundation)
local FocusNavigationUtils = require(CollectionViewsParent.FocusNavigationUtils)
local InputHandlers = require(CollectionViewsParent.InputHandlers)
local ReactFocusNavigation = require(CollectionViewsParent.ReactFocusNavigation)
local Responsive = require(CollectionViewsParent.Responsive)

local FFlagLuaAppCollectionHeaderMenuFocusFix = require(CollectionViewsParent.SharedFlags).FFlagLuaAppCollectionHeaderMenuFocusFix

local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local tbl1 = {
    [Enum.KeyCode.ButtonB] = NavigateBack,
    [Enum.KeyCode.Escape] = NavigateBack
}

local function useMenuKey() -- Luacid: Inlined by compiler; 1 call site recovered
    return (React.useState(function(): string
        return `collection-header-menu-{HttpService:GenerateGUID(false)}`
    end))
end

local function useMenuFocusNavigation(str1: string)
    local selectionParent = nil
    local var1 = nil
    local var2 = nil
    if not FFlagLuaAppCollectionHeaderMenuFocusFix then
        selectionParent, var1 = React.useState(nil)
        var2 = Responsive.useLastInput()
    end

    local var3 = React.useCallback(function()
        AppBlox.getOverflowMenuSignalStore().closeMenu(str1)
    end, { str1 })

    React.useEffect(function()
        return var3
    end, { var3 })

    local var4 = ReactFocusNavigation.useEventMap(tbl1)
    local var5 = React.useMemo(function()
        return {
            [NavigateBack] = {
                handler = InputHandlers.onRelease(FFlagLuaAppCollectionHeaderMenuFocusFix and function(arg1)
                    arg1:cancel()
                    var3()
                end or var3)
            }
        }
    end, { var3 })
    local var6 = ReactFocusNavigation.useEventHandlerMap(var5, var4)

    if not FFlagLuaAppCollectionHeaderMenuFocusFix then
        React.useEffect(function()
            if selectionParent and var2 == Responsive.Input.Directional then
                GuiService:Select(selectionParent)
            end
        end, { selectionParent, var2 })

        React.useEffect(function()
            if not selectionParent then
                return nil
            end
            local bool1 = false
            local function onSelectionChanged() -- Luacid: Inlined by compiler; 1 call site recovered
                local selectedCoreObject = GuiService.SelectedCoreObject
                if selectedCoreObject and selectedCoreObject:IsDescendantOf(selectionParent) then
                    bool1 = true
                elseif bool1 then
                    var3()
                end
            end

            onSelectionChanged()
            local connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(onSelectionChanged)
            return function()
                connection:Disconnect()
            end
        end, { selectionParent, var3 })
    end

    return React.useCallback(function(arg1)
        if type(var6) == "function" then
            var6(arg1)
        end
        if not FFlagLuaAppCollectionHeaderMenuFocusFix then
            var1(arg1)
        end
    end, { var6 })
end

return React.memo(function(tbl2) -- name: CollectionHeaderMenu
    local menuKey = useMenuKey()

    local setFocusRef = useMenuFocusNavigation(menuKey)

    return React.createElement(AppBlox.OverflowMenu, {
        anchorPoint = tbl2.anchorPoint,
        menuKey = menuKey,
        menuItems = tbl2.menuItems,
        setFocusRef = setFocusRef,
        hasOverflowButton = true,
        shouldShowAnchor = true,
        buttonTag = "auto-xy"
    })
end)
