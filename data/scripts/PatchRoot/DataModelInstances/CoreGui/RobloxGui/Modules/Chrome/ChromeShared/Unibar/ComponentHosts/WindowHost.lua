-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:01:30Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ChromeShared = script:FindFirstAncestor("ChromeShared")

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VRService = game:GetService("VRService")

local ReactOtter = require(CorePackages.Packages.ReactOtter)
local Signals = require(CorePackages.Packages.Signals)
local getUIScale = require(CorePackages.Workspace.Packages.Display).GetDisplayStore(false).getUIScale

local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local Interactable = UIBlox.Core.Control.Interactable
local useStyleSheet = Foundation.Hooks.useStyleSheet

local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local var1 = require(CorePackages.Workspace.Packages.AppCommonLib).Symbol.named("SelfieViewCursorOverride")

local debounce = require(ChromeShared.Utility.debounce)
local Service = require(ChromeShared.Service)
local Constants = require(ChromeShared.Unibar.Constants)
local _Chrome = require(CorePackages.Workspace.Packages.Chrome)
local ChromeAnalytics = require(ChromeShared.Analytics.ChromeAnalytics)
local shouldRejectMultiTouch = require(ChromeShared.Utility.shouldRejectMultiTouch)

local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommon.Flags.FFlagTopBarSignalizeMenuOpen

local useSelector = require(CorePackages.Workspace.Packages.RoactUtils).Hooks.RoactRodux.useSelector

local num1 = game:DefineFastInt("ChromeWindowLayoutOrder", 2)

local bool1 = game:DefineFastFlag("FixWindowDragError", false)
local bool2 = game:DefineFastFlag("FixWindowDragStaleConnection", false)

local FFlagTokenizeUnibarConstantsWithStyleProvider = require(ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

local useWindowSize = require(ChromeShared.Hooks.useWindowSize)

local tbl1 = { dampingRatio = 1, frequency = 3 }

local bool3 = false

return function(tbl2)
    local var2 = useWindowSize(tbl2.integration.integration)
    local ref = React.useRef(nil)
    local var4 = React.useRef(nil)
    local var5 = if FFlagKeepSideSheetOpenBesideMenu then React.useRef(nil) else nil
    local var6, var7 = React.useBinding(false)
    local num2 = 0
    local var8 = React.useMemo(function()
        return nil
    end, {})

    local var9, var10 = React.useBinding(false)
    local var11, var12 = React.useBinding(false)

    local var13 = if FFlagTopBarSignalizeMenuOpen then React.joinBindings({ var9, var11 }):map(function<T>(tbl3: {T}): T
        return tbl3[1] or tbl3[2]
    end) else nil

    local var14 = if FFlagTopBarSignalizeMenuOpen then nil else useSelector(function(arg1)
        return arg1.displayOptions.menuOpen or arg1.displayOptions.inspectMenuOpen
    end)

    local bool4 = false
    local var15

    if FFlagKeepSideSheetOpenBesideMenu then
        local var16, var17 = React.useState(function()
            return InExperienceSideSheet.isWindowBesideSideSheet(tbl2.integration.integration.sideSheetOpenBehavior)
                and InExperienceSideSheet.getSideSheetVisibility(false)
                and InExperienceSideSheet.getHasRoomForPeoplePage()
        end)

        bool4 = var16
        local var18 = var17

        local var19, var20 = React.useState(function()
            return InExperienceSideSheet.getSideSheetVisibility(false)
        end)

        local var21 = var20

        React.useEffect(function()
            return Signals.createEffect(function(arg1)
                var21(InExperienceSideSheet.getSideSheetVisibility(arg1))
                if not InExperienceSideSheet.getHasRoomForPeoplePage(arg1) then
                    var18(false)
                end
            end)
        end, {})

        var15 = var19 and not bool4

        React.useEffect(function()
            if not bool4 then
                return nil
            end
            local id = tbl2.integration.id
            if InExperienceSideSheet.getWindowShownBesideSideSheet(false) ~= id then
                InExperienceSideSheet.registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
                InExperienceSideSheet.setWindowShownBesideSideSheet(id)
                InExperienceSideSheet.registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
            end
            return function()
                if (not InExperienceSideSheet.getSideSheetVisibility(false) or InExperienceSideSheet.getHasRoomForPeoplePage(false))
                    and InExperienceSideSheet.getWindowShownBesideSideSheet(false) == id
                then
                    InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
                end
            end
        end, { bool4, tbl2.integration.id })
    else
        var15 = false
    end

    local var16, var17 = React.useBinding(false)

    local var18, var19 = ReactOtter.useAnimatedBinding(var2.X.Offset)
    local var20, var21 = ReactOtter.useAnimatedBinding(var2.Y.Offset)

    local var22 = React.useCallback(function()
        return Vector2.new(var18:getValue(), var20:getValue()) * (tbl2.integration.integration.windowAnchorPoint or Vector2.zero)
    end, { var18, var20, tbl2.integration })

    local tbl3 = FFlagKeepSideSheetOpenBesideMenu and { bool4, var2.X.Offset } or { var2.X.Offset }
    local tbl4 = FFlagKeepSideSheetOpenBesideMenu and { bool4, var2.Y.Offset } or { var2.Y.Offset }

    React.useEffect(function()
        if FFlagKeepSideSheetOpenBesideMenu and bool4 or var18:getValue() == 0 then
            var19((ReactOtter.instant(var2.X.Offset)))
            return
        end
        var19(ReactOtter.spring(var2.X.Offset, tbl1))
    end, tbl3)

    React.useEffect(function()
        if FFlagKeepSideSheetOpenBesideMenu and bool4 or var20:getValue() == 0 then
            var21((ReactOtter.instant(var2.Y.Offset)))
            return
        end
        var21(ReactOtter.spring(var2.Y.Offset, tbl1))
    end, tbl4)

    if FFlagTopBarSignalizeMenuOpen then
        React.useEffect(function()
            local effect = Signals.createEffect(function(arg1)
                local var23 = CoreGuiCommon.Stores.GetInspectAndBuyStore(arg1).getInspectAndBuyOpen(arg1)
                var12(var23)
            end)

            SettingsShowSignal:connect(function(arg1)
                var10(arg1)
            end)

            return function()
                effect()
            end
        end, {})
    end

    React.useEffect(function()
        local connection = nil
        local inputObject = nil
        local var23 = Service:dragConnection(tbl2.integration.id)

        if var23 then
            connection = var23.connection
            inputObject = var23.inputObject
        end
        assert(ref.current ~= nil)
        assert(ref.current.Parent ~= nil)

        local current = ref.current
        local absoluteSize = ref.current:FindFirstAncestorWhichIsA("ScreenGui").AbsoluteSize

        if connection ~= nil and not (FFlagKeepSideSheetOpenBesideMenu and bool4) then
            var4 = connection
            if FFlagKeepSideSheetOpenBesideMenu and var5 then
                var5.current = connection
            end
            var7(true)

            if var4 then
                var19((ReactOtter.instant(Constants.WINDOW_ICON_SIZE)))
                var21((ReactOtter.instant(Constants.WINDOW_ICON_SIZE)))

                task.defer(var19, ReactOtter.spring(var2.X.Offset, tbl1))
                task.defer(var21, ReactOtter.spring(var2.Y.Offset, tbl1))

                local vec3 = Vector3.new(ref.current.AbsolutePosition.X, ref.current.AbsolutePosition.Y, 0)

                ChromeAnalytics.default:setWindowDefaultPosition(tbl2.integration.id, Vector2.new(vec3.X, vec3.Y))

                var4.current = UserInputService.InputChanged:Connect(function(input: InputObject, _: boolean)
                    local inputPosition = input.Position

                    if shouldRejectMultiTouch(inputObject, input) then
                        return
                    end

                    local var24 = inputPosition - vec3
                    local tbl5 = {
                        X = math.clamp((var24 + vec3).X, 0, absoluteSize.X),
                        Y = math.clamp((var24 + vec3).Y, 0, absoluteSize.Y)
                    }

                    current.Position = UDim2.fromOffset(tbl5.X, tbl5.Y)
                end)
            end

            return
        end

        if FFlagKeepSideSheetOpenBesideMenu and connection ~= nil then
            if connection.current then
                connection.current:Disconnect()
                connection.current = nil
            end
            Service:gesture(tbl2.integration.id, nil)
        end

        local var24

        if FFlagTokenizeUnibarConstantsWithStyleProvider and tbl2.position then
            local uIScale = getUIScale(false)
            local xOffset = uIScale * tbl2.position.X.Offset
            local yOffset = uIScale * tbl2.position.Y.Offset

            var24 = UDim2.new(tbl2.position.X.Scale, xOffset, tbl2.position.Y.Scale, yOffset)
        else
            var24 = tbl2.position or UDim2.new()
        end
        if tbl2.integration.integration.cachePosition then
            local var25 = Service:windowPosition(tbl2.integration.id) or UDim2.new()
            local num3 = if var25.X.Scale ~= 1 then 0 else absoluteSize.X
            current.Position = UDim2.new(0, num3 + var25.X.Offset, 0, var25.Y.Offset)
        else
            local num3 = if var24.X.Scale ~= 1 then 0 else absoluteSize.X
            current.Position = UDim2.new(0, num3 + var24.X.Offset, 0, var24.Y.Offset)
        end

        if not FFlagKeepSideSheetOpenBesideMenu or not bool4 then
            return
        end

        local besideSideSheetWindowArea = InExperienceSideSheet.getBesideSideSheetWindowArea()
        if besideSideSheetWindowArea then
            current.Position = UDim2.fromOffset(besideSideSheetWindowArea.position.X, besideSideSheetWindowArea.position.Y)
        end
    end, {})

    if FFlagKeepSideSheetOpenBesideMenu then
        React.useEffect(function()
            if not bool4 then
                return nil
            end
            return Signals.createEffect(function(arg1)
                local besideSideSheetWindowArea = InExperienceSideSheet.getBesideSideSheetWindowArea(arg1)
                if besideSideSheetWindowArea and ref.current then
                    ref.current.Position = UDim2.fromOffset(besideSideSheetWindowArea.position.X, besideSideSheetWindowArea.position.Y)
                end
            end)
        end, { bool4 })
    end

    local var23 = React.useCallback(function(uDim2: UDim2)
        if tbl2.integration.integration.cachePosition then
            Service:updateWindowPosition(tbl2.integration.id, uDim2)
        end
    end, { tbl2.integration })

    local var24 = React.useCallback(function()
        if not VRService.VREnabled then
            bool3 = true
            MouseIconOverrideService.push(var1, Enum.OverrideMouseIconBehavior.ForceShow)
        end
    end)

    local var25 = React.useCallback(function()
        if bool3 then
            bool3 = false
            MouseIconOverrideService.pop(var1)
        end
    end)

    local var26 = React.useCallback(function(_, arg1)
        if FFlagKeepSideSheetOpenBesideMenu and bool4 then
            return
        end

        assert(ref.current ~= nil)
        assert(ref.current.Parent ~= nil)

        local current = ref.current
        local absoluteSize = ref.current:FindFirstAncestorWhichIsA("ScreenGui").AbsoluteSize

        local var26 = var22()

        local position = arg1.Position
        local vec3 = Vector3.new(ref.current.AbsolutePosition.X + var26.X, ref.current.AbsolutePosition.Y + var26.Y, 0)

        if arg1.UserInputType ~= Enum.UserInputType.MouseButton1 and arg1.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        ChromeAnalytics.default:onWindowTouchBegan(
            tbl2.integration.id,
            Vector2.new(ref.current.AbsolutePosition.X, ref.current.AbsolutePosition.Y)
        )

        if bool2 and var4.current then
            var4.current:Disconnect()
            var4.current = nil
            var7(false)
        end

        if not bool2 and var4.current or var16:getValue() then
            return
        end

        local tbl5 = { X = 0, Y = 0 }

        local x = vec3.X
        local num3 = 0
        local var27 = if bool1 then math.max(0, absoluteSize.X - (var18:getValue() - var26.X)) else absoluteSize.X - (var18:getValue() - var26.X)
        tbl5.X = math.clamp(x, num3, var27)

        local y = vec3.Y
        local num4 = 0
        local var28 = if bool1 then math.max(0, absoluteSize.Y - (var20:getValue() - var26.Y)) else absoluteSize.Y - (var20:getValue() - var26.Y)
        tbl5.Y = math.clamp(y, num4, var28)

        current.Position = UDim2.fromOffset(tbl5.X, tbl5.Y)
        var4.current = UserInputService.InputChanged:Connect(function(input: InputObject, _: boolean)
            if shouldRejectMultiTouch(arg1, input) then
                return
            end

            local inputPosition = input.Position
            local var29 = inputPosition - position

            num2 = if bool2 then var29.Magnitude else num2 + var29.Magnitude

            if not (num2 > Constants.WINDOW_MIN_DRAG_DISTANCE) then
                return
            end

            var7(true)

            local tbl6 = { X = 0, Y = 0 }

            local x2 = (var29 + vec3).X
            local x3 = var26.X
            local var30 = if bool1 then math.max(var26.X, absoluteSize.X - (var18:getValue() - var26.X)) else absoluteSize.X - (var18:getValue() - var26.X)
            tbl6.X = math.clamp(x2, x3, var30)

            local y2 = (var29 + vec3).Y
            local y3 = var26.Y
            local var31 = if bool1 then math.max(var26.Y, absoluteSize.Y - (var20:getValue() - var26.Y)) else absoluteSize.Y - (var20:getValue() - var26.Y)
            tbl6.Y = math.clamp(y2, y3, var31)

            current.Position = UDim2.fromOffset(tbl6.X, tbl6.Y)
            ChromeAnalytics.default:onWindowDrag(tbl2.integration.id, inputPosition)
        end)
    end, FFlagKeepSideSheetOpenBesideMenu and { var22, bool4 } or { var22 })

    local function func1(current): boolean
        local currentParent = current.Parent

        local offset = current.Position.X.Offset
        local offset2 = current.Position.Y.Offset

        local var27 = var22()

        local absoluteSize = currentParent.AbsoluteSize

        return offset < var27.X
            or absoluteSize.X - (var18:getValue() - var27.X) < offset
            or offset2 < var27.Y
            or absoluteSize.Y - (var20:getValue() - var27.Y) < offset2
    end

    local tbl5 = FFlagKeepSideSheetOpenBesideMenu and {
        var22,
        bool4,
        tbl2.integration,
        var2
    } or { var22 }

    local var27 = React.useCallback(function(bool5: boolean?)
        if ref == nil or ref.current == nil then
            return
        end
        assert(ref.current ~= nil)
        assert(ref.current.Parent ~= nil)

        local current = ref.current

        if FFlagKeepSideSheetOpenBesideMenu and bool4 then
            local besideSideSheetWindowArea = InExperienceSideSheet.getBesideSideSheetWindowArea()
            if besideSideSheetWindowArea then
                current.Position = UDim2.fromOffset(besideSideSheetWindowArea.position.X, besideSideSheetWindowArea.position.Y)
            end
            return
        end

        local offset = current.Position.X.Offset
        local offset2 = current.Position.Y.Offset

        if var8 and var8.PlaybackState == Enum.PlaybackState.Playing then
            var8:Cancel()
        end

        if not func1(current) then
            var23(UDim2.new(0, offset, 0, offset2))

            return
        end

        if current == nil then
            return
        end

        local currentParent = ref.current.Parent

        local var27 = var22()

        local absoluteSize = currentParent.AbsoluteSize

        local yOffset = 0
        local xOffset = if absoluteSize.X > var18:getValue() then math.clamp(offset, var27.X, absoluteSize.X - (var18:getValue() - var27.X)) else 0

        if absoluteSize.Y > var20:getValue() then
            yOffset = math.clamp(offset2, var27.Y, absoluteSize.Y - (var20:getValue() - var27.Y))
        end

        local uDim2 = UDim2.new(0, xOffset, 0, yOffset)

        var23(uDim2)
        if bool5 then
            current.Position = uDim2
            return
        end

        var17(true)

        local tweenInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        var8 = TweenService:Create(current, tweenInfo, { Position = uDim2 })
        assert(var8 ~= nil)
        var8.Completed:Connect(function(_playbackState: Enum.PlaybackState)
            var17(false)
            var8 = nil
        end)
        var8:Play()
    end, tbl5)

    local var28 = React.useCallback(function(_, arg1)
        num2 = 0

        if arg1.UserInputType ~= Enum.UserInputType.MouseButton1 and arg1.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        if ref.current then
            ChromeAnalytics.default:onWindowTouchEnded(
                tbl2.integration.id,
                Vector2.new(ref.current.AbsolutePosition.X, ref.current.AbsolutePosition.Y),
                (func1(ref.current))
            )
        end

        local var28 = var4
        if FFlagKeepSideSheetOpenBesideMenu and var5 and var5.current then
            var28 = var5.current
        end
        if not var28.current then
            return
        end

        var28.current:Disconnect()
        var28.current = nil
        var7(false)
        Service:gesture(tbl2.integration.id, nil)
        var27()
    end, FFlagKeepSideSheetOpenBesideMenu and { var27 } or {})

    local num3 = num1
    if FFlagKeepSideSheetOpenBesideMenu and bool4 then
        num3 = InExperienceSideSheet.Constants.WindowBesideSideSheetDisplayOrder
    end

    local styleSheet = useStyleSheet()

    local createPortal = ReactRoblox.createPortal
    local tbl6 = { Name = 0 }
    local createElement = React.createElement
    local str1 = "ScreenGui"

    local tbl7 = {
        Name = Constants.WINDOW_HOST_GUI_NAME .. ":" .. tbl2.integration.id,
        IgnoreGuiInset = if FFlagKeepSideSheetOpenBesideMenu then bool4 else nil,
        Enabled = if FFlagKeepSideSheetOpenBesideMenu then not var15 else nil,
        [React.Change.AbsoluteSize] = debounce(function()
            var27()
        end, 0.2),
        DisplayOrder = if FFlagTopBarSignalizeMenuOpen and var13 then var13:map(function(arg1)
            return if arg1 then -1 else num3
        end) elseif var14 then -1 else num3,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }

    local tbl8 = { WindowFrame = 0, FoundationStyleLink = 0 }
    local createElement2 = React.createElement
    local str2 = "Frame"

    local tbl9 = {
        Size = React.joinBindings({ var18, var20 }):map(function(tbl9: {number}): UDim2
            var27(true)
            return UDim2.fromOffset(tbl9[1], tbl9[2])
        end),
        LayoutOrder = 1,
        ref = ref,
        BorderSizePixel = 0,
        AnchorPoint = if tbl2.integration.integration.windowAnchorPoint then tbl2.integration.integration.windowAnchorPoint else nil,
        BackgroundTransparency = 1
    }

    local tbl10 = { WindowWrapper = 0 }
    local createElement3 = React.createElement
    local tbl11 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }

    local tbl12 = {
        Integration = tbl2.integration.component(tbl2) or nil,
        InputShield = React.createElement(
            Interactable,
            {
                ZIndex = 3,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Visible = var6
            }
        ),
        InputWrapper = React.createElement("Frame", {
            ZIndex = 4,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            [React.Event.InputBegan] = var26,
            [React.Event.InputEnded] = var28,
            [React.Event.MouseEnter] = var24,
            [React.Event.MouseLeave] = var25,
            [React.Event.Destroying] = var25
        })
    }
    tbl10.WindowWrapper = createElement3("Frame", tbl11, tbl12)
    tbl8.WindowFrame = createElement2(str2, tbl9, tbl10)

    tbl8.FoundationStyleLink = React.createElement("StyleLink", { StyleSheet = styleSheet })
    tbl6.Name = createElement(str1, tbl7, tbl8)
    return createPortal(tbl6, CoreGui)
end
