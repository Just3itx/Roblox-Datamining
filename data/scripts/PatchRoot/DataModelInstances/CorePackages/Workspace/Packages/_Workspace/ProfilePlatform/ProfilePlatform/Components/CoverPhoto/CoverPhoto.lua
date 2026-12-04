-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:01:41Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local ProfilePlatformParent = ProfilePlatform.Parent
local React = require(ProfilePlatformParent.React)
local Foundation = require(ProfilePlatformParent.Foundation)
local useScreenSize = require(ProfilePlatformParent.RobloxAppHooks).useScreenSize

local View = Foundation.View

local LoadableImage = require(ProfilePlatformParent.UIBlox).App.Loading.LoadableImage

local Enums = require(ProfilePlatform.Common.Enums)
local useProfileCardWidth = require(ProfilePlatform.Hooks.useProfileCardWidth)

local FFlagProfilePlatformCoverPhotoAspectRatio = require(ProfilePlatform.Flags.FFlagProfilePlatformCoverPhotoAspectRatio)

local function interpolateHeight(num1: number, num2: number, num3: number): number -- Luacid: unused: defined but never referenced
    return num1 + (num2 - num1) * num3
end

local function useMeasuredWidth(num1: number)
    local var1, var2 = React.useState(num1)
    return var1, (React.useCallback(function(arg1)
        var2(arg1.AbsoluteSize.X)
    end, {}))
end

local function CoverPhoto(tbl1)
    local bool1 = tbl1.profileFormFactorInfo.formFactor == Enums.ProfileFormFactor.Wide
    local bool2 = tbl1.profileFormFactorInfo.formFactor == Enums.ProfileFormFactor.PeekView
    local isFullView = tbl1.profileFormFactorInfo.isFullView

    local var1 = useScreenSize()
    local num1 = 0
    local var2

    if FFlagProfilePlatformCoverPhotoAspectRatio then
        local var3
        var3, var2 = useMeasuredWidth(useProfileCardWidth(bool1))
        if isFullView then
            num1 = var1.X
        else
            num1 = var3
        end
    else
        var2 = nil
    end

    local useMemo = React.useMemo
    local function func1(): number
        if not FFlagProfilePlatformCoverPhotoAspectRatio then
            return if bool2 then 393 else 456
        end

        return math.min(num1 / 3, if bool2 and not isFullView then 356 else 456)
    end

    local peekViewOpenPercent = tbl1.peekViewOpenPercent
    local var3 = if FFlagProfilePlatformCoverPhotoAspectRatio then num1 else nil
    local yOffset = useMemo(func1, { bool2, isFullView, peekViewOpenPercent, var3 })

    local var4 = React.useMemo(function()
        if FFlagProfilePlatformCoverPhotoAspectRatio then
            return yOffset
        end

        if bool2 and not isFullView then
            return tbl1.peekViewOpenPercent * 98 + 295
        end

        return yOffset
    end, {
        bool2,
        isFullView,
        tbl1.peekViewOpenPercent,
        yOffset
    })

    local yOffset2 = if FFlagProfilePlatformCoverPhotoAspectRatio then math.floor(var4 * 100 / 456) else 100
    local offset = var4 - yOffset2
    local yOffset3 = var4 - tbl1.parallaxOffset
    local yOffset4 = offset - tbl1.parallaxOffset
    local uDim = if isFullView then UDim.new(0, var1.X) else UDim.new(1, 0)
    return React.createElement(View, {
        LayoutOrder = tbl1.layoutOrder,
        Size = UDim2.new(uDim, UDim.new(0, offset)),
        ZIndex = -1,
        onAbsoluteSizeChanged = var2
    }, {
        ParallaxWrapper = React.createElement(
            View,
            {
                Size = UDim2.new(1, 0, 0, yOffset4),
                Position = UDim2.new(0, 0, 0, tbl1.parallaxOffset)
            },
            {
                CoverPhotoWrapper = React.createElement(View, {
                    Size = UDim2.new(1, 0, 0, yOffset3),
                    ClipsDescendants = true
                }, {
                    CoverPhoto = React.createElement(LoadableImage, {
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundTransparency = 1,
                        Image = tbl1.coverPhotoThumbnail,
                        Position = UDim2.fromScale(0.5, 0.5),
                        ScaleType = Enum.ScaleType.Crop,
                        Size = UDim2.new(1, 0, 0, yOffset),
                        useShimmerAnimationWhileLoading = true
                    })
                }),
                GradientWrapper = React.createElement(View, {
                    Size = UDim2.new(1, 0, 0, yOffset2),
                    Position = UDim2.new(0, 0, 0, yOffset4),
                    tag = if bool1 then "bg-surface-0" elseif isFullView then "bg-surface-0" else "bg-surface-100"
                }, {
                    Gradient = React.createElement("UIGradient", {
                        Rotation = 270,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0),
                            NumberSequenceKeypoint.new(0.25, 0),
                            NumberSequenceKeypoint.new(0.5, 0.1),
                            NumberSequenceKeypoint.new(0.75, 0.5),
                            NumberSequenceKeypoint.new(1, 1)
                        })
                    })
                })
            }
        )
    })
end

return CoverPhoto
