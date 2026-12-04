-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local InExperienceCloudPlayParent = InExperienceCloudPlay.Parent

local React = require(InExperienceCloudPlayParent.React)
local _CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)
local RestyleSessionTelemetry = require(script.Parent.RestyleSessionTelemetry)
local useLocalization = require(InExperienceCloudPlayParent.Localization).Hooks.useLocalization
local _RestyleTimerView = require(script.Parent.RestyleTimerView)
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)
local useSecondsLeft = require(InExperienceCloudPlay.Hooks.useSecondsLeft)
local useServiceProperty = require(InExperienceCloudPlay.Hooks.useServiceProperty)

local FFlagLuaAppCloudClientRobloxRealityNameParam = require(InExperienceCloudPlay.Flags.FFlagLuaAppCloudClientRobloxRealityNameParam)

local FStringLuaAppCloudClientRobloxRealityName = require(InExperienceCloudPlay.Flags.FStringLuaAppCloudClientRobloxRealityName)

local function formatTimeLeft(num1: number): string -- Luacid: Inlined by compiler; 1 call site recovered
    return string.format("%02d:%02d", num1 // 60, num1 % 60)
end

local function useRestyleTimerViewModel(tbl1): {buttonSize: number, isPopoverOpen: number, isRestyleEnabled: number, layoutOrder: number, onAreaChanged: number, onChipActivated: number, onPopoverClosed: number, onRestyleToggled: number, text: number, timeLeft: number}?
    local var1 = React.useMemo(getCloudClientService, {})
    local var2 = useServiceProperty(var1, "IsRobloxRealityEnvironment")
    local var3 = useServiceProperty(var1, "RobloxRealityFilterEnabled")
    local var4 = useServiceProperty(var1, "SessionTimeLimit")
    local bool1 = var2 == true and not tbl1.isHidden
    local var5 = useSecondsLeft
    local var6 = if bool1 then var1 else nil

    if typeof(var4) ~= "number" then
        var4 = nil
    end

    local var7 = var5(var6, var4)

    local isPopoverOpen, var9 = React.useState(false)

    local var10 = React.useRef(nil)
    local var11 = if FFlagLuaAppCloudClientRobloxRealityNameParam then useLocalization(
        bool1
            and {
                timeLeft = "Feature.CloudClient.Label.TimeLeft",
                description = {
                    "Feature.CloudClient.Description.RobloxRealityPreviewV2",
                    productName = FStringLuaAppCloudClientRobloxRealityName
                }
            }
            or {}
    ) else useLocalization(
        bool1
            and {
                restyle = "Feature.CloudClient.Label.RobloxReality",
                timeLeft = "Feature.CloudClient.Label.TimeLeft",
                description = "Feature.CloudClient.Description.RobloxRealityPreview"
            }
            or {}
    )

    local onChipActivated = React.useCallback(function()
        var10.current = "chip"
        var9(function(arg1): boolean
            return not arg1
        end)
    end, {})
    local onPopoverClosed = React.useCallback(function()
        var10.current = "outside"
        var9(false)
    end, {})
    local onRestyleToggled = React.useCallback(function(robloxRealityFilterEnabled: boolean)
        if var1 then
            var1.RobloxRealityFilterEnabled = robloxRealityFilterEnabled
        end
        RestyleSessionTelemetry.toggled(robloxRealityFilterEnabled)
    end, { var1 })
    local onAreaChanged = tbl1.onAreaChanged
    local var8 = React.useCallback(function(arg1)
        if onAreaChanged then
            onAreaChanged("restyle-timer", arg1.AbsolutePosition, arg1.AbsoluteSize)
        end
    end, { onAreaChanged })

    local var16 = React.useRef(tbl1.onAreaRemoved)
    var16.current = tbl1.onAreaRemoved
    React.useEffect(function()
        if not bool1 then
            var10.current = "hidden"
            var9(false)
            return nil
        end
        return function()
            local current = var16.current
            if current then
                current("restyle-timer")
            end
        end
    end, { bool1 })

    React.useEffect(function()
        return RestyleSessionTelemetry.mount()
    end, {})
    React.useEffect(function()
        if bool1 and tbl1.isTopBarVisible ~= false then
            RestyleSessionTelemetry.chipShown()
        end
    end, { bool1, tbl1.isTopBarVisible })
    React.useEffect(function()
        if var2 == true then
            RestyleSessionTelemetry.filterChanged(var3 == true)
        end
    end, { var2, var3 })
    React.useEffect(function()
        if isPopoverOpen then
            RestyleSessionTelemetry.popoverOpened()
            return
        end
        RestyleSessionTelemetry.popoverClosed(var10.current or "outside")
    end, { isPopoverOpen })
    React.useEffect(function()
        if var7 == 0 then
            RestyleSessionTelemetry.timerExpired()
        end
    end, { var7 })

    if not bool1 then
        return nil
    end

    return {
        text = {
            restyle = if FFlagLuaAppCloudClientRobloxRealityNameParam then FStringLuaAppCloudClientRobloxRealityName else var11.restyle,
            timeLeft = var11.timeLeft,
            description = var11.description
        },
        timeLeft = if var7 then formatTimeLeft(var7) else nil,
        isPopoverOpen = isPopoverOpen,
        isRestyleEnabled = var3 == true,
        buttonSize = tbl1.buttonSize,
        layoutOrder = tbl1.layoutOrder,
        onChipActivated = onChipActivated,
        onPopoverClosed = onPopoverClosed,
        onRestyleToggled = onRestyleToggled,
        onAreaChanged = var8
    }
end

return useRestyleTimerViewModel
