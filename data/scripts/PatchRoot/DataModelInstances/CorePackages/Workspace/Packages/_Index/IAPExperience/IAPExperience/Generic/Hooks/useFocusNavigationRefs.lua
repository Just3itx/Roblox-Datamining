-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:21:50Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParentParent = script.Parent.Parent.Parent
local scriptParentParentParentParent = scriptParentParentParent.Parent

local React = require(scriptParentParentParentParent.React)

local FocusNavigationUtils = require(scriptParentParentParentParent.FocusNavigationUtils)
local InputHandlers = require(scriptParentParentParentParent.InputHandlers)
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useDefaultFocusBehavior = require(scriptParentParentParentParent.ReactFocusNavigation).useDefaultFocusBehavior

local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = require(scriptParentParentParent.Flags.FFlagPurchasePromptVLOPUpsellSettingsEntryPoint)

local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(scriptParentParentParent.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)

local function mergeRefs(arg1, arg2) -- Luacid: Inlined by compiler; 2 call sites recovered
    return function(current)
        if type(arg1) == "function" then
            arg1(current)
        elseif arg1 ~= nil then
            arg1.current = current
        end

        if type(arg2) == "function" then
            arg2(current)
        elseif arg2 ~= nil then
            arg2.current = current
        end
    end
end

local function useFocusNavigationRefs(arg1, callback, isFocusable: boolean?)
    local var1, var2 = useDefaultFocusBehavior()
    local var3 = useFocusRoot
    local tbl1 = {
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        customEventHandlers = {
            [FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(arg1)
            }
        },
        isAutoFocusRoot = true,
        isFocusable = 0
    }

    if not (FFlagPurchasePromptVLOPUpsellSettingsEntryPoint or FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint) then
        isFocusable = nil
    end

    tbl1.isFocusable = isFocusable
    local var4 = var3(tbl1)

    local var5 = React.useMemo(function()
        return mergeRefs(var4, var2)
    end, { var4, var2 })

    local var6 = React.useRef(nil)
    local var7 = React.useMemo(function()
        return mergeRefs(var6, var1)
    end, { var1 })

    local var8 = React.useRef(false)
    React.useEffect(function()
        local current = var6.current
        if not current or var8.current then
            return
        end

        var8.current = true
        if callback then
            callback(current)
        end
    end, { var6.current, callback })

    return var5, var7
end

return useFocusNavigationRefs
