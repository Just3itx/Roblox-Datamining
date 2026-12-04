-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:21:35Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParentParent = script.Parent.Parent.Parent
local scriptParentParentParentParent = scriptParentParentParent.Parent
local ReactUtils = require(scriptParentParentParentParent.ReactUtils)

local CaptureService = game:GetService("CaptureService")

local React = require(scriptParentParentParentParent.React)
local RoactUtils = require(scriptParentParentParentParent.RoactUtils)
local Signals = require(scriptParentParentParentParent.Signals)
local FFlagKeepSideSheetOpenBesideMenu = require(scriptParentParentParentParent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local getSideSheetVisibility = require(scriptParentParentParentParent.InExperienceSideSheetStore.getSideSheetVisibility)

local CaptureControlsView = require(scriptParentParentParent.Components.CoreUI.CaptureControlsView)
local Constants = require(scriptParentParentParent.Constants)
local makeVideoCaptureFailedHandler = require(scriptParentParentParent.Utils.makeVideoCaptureFailedHandler)
local makeVideoCaptureStartFailedHandler = require(scriptParentParentParent.Utils.makeVideoCaptureStartFailedHandler)
local ToastContainer = require(scriptParentParentParent.Components.Common.ToastContainer)

local useCallback = React.useCallback
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEventConnection = ReactUtils.useEventConnection
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

return function()
    local var1 = useDispatch()
    local var2

    if FFlagKeepSideSheetOpenBesideMenu then
        local var3

        var2, var3 = React.useState(function()
            return getSideSheetVisibility(false)
        end)
        React.useEffect(function()
            return Signals.createEffect(function(arg1)
                var3(getSideSheetVisibility(arg1))
            end)
        end, {})
    else
        var2 = false
    end

    local var3 = useSelector(function(arg1)
        return arg1[Constants.RoduxKey].Carousel.IsOpen
    end)

    local var4 = useSelector(function(arg1)
        return arg1[Constants.RoduxKey].IsCapturesCoreGuiEnabled
    end)

    local var5 = useCallback(makeVideoCaptureStartFailedHandler(var1), {})
    useEventConnection(CaptureService.UserVideoCaptureStartFailed, var5)

    local var6 = useCallback(makeVideoCaptureFailedHandler(var1), {})
    useEventConnection(CaptureService.UserVideoCaptureFailed, var6)

    return React.createElement(React.Fragment, {}, {
        CaptureControlsView = if var4 then React.createElement(CaptureControlsView, FFlagKeepSideSheetOpenBesideMenu and { isHidden = var2 } or nil) else nil,
        ToastsFrame = if var3 then nil else React.createElement(
            "Frame",
            {
                Active = false,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                ZIndex = Constants.ZIndex.Toasts
            },
            {
                ToastContainer = React.createElement(ToastContainer)
            }
        )
    })
end
