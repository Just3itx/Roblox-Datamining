-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:21:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local ServerDrivenUiParent = ServerDrivenUi.Parent

local React = require(ServerDrivenUiParent.React)
local Foundation = require(ServerDrivenUiParent.Foundation)
local getTestId = require(ServerDrivenUiParent.RoactUtils).getTestId
local Responsive = require(ServerDrivenUiParent.Responsive)
local _SduiCoreSystem = require(ServerDrivenUiParent.SduiCoreSystem)
local VideoUtils = require(ServerDrivenUiParent.VideoUtils)

local SduiGameVideoThumbnail = require(ServerDrivenUi.Content.SduiGameVideoThumbnail)
local getSduiFullBleedHeroFades = require(ServerDrivenUi.Content.getSduiFullBleedHeroFades)

local GetInputModeStore = Responsive.GetInputModeStore
local useTokens = Foundation.Hooks.useTokens
local VideoEndReason = VideoUtils.AnalyticsEnums.VideoEndReason

local function getMediaHeight(num1: number): number -- Luacid: Inlined by compiler; 2 call sites recovered
    return math.ceil(num1 / (16 / 9))
end

local function SduiFullBleedHero(tbl1)
    local var1 = useTokens()
    local universeId = tbl1.universeId or ""
    local placeId = tbl1.placeId or ""

    local var2 = React.useRef(nil)

    local var3, var4 = React.useBinding({ heroWidth = 0, heroHeight = 0, leftBleed = 0, rightBleed = 0, topBleed = 0 })
    local isHovered, var6 = React.useState(false)
    local isSelected, var8 = React.useState(false)

    local var9 = React.useCallback(function()
        local current = var2.current
        if current == nil then
            return
        end

        local current2 = if tbl1.verticalScrollingFrameRef then tbl1.verticalScrollingFrameRef.current else nil
        local tbl2 = {
            heroWidth = current.AbsoluteSize.X,
            heroHeight = current.AbsoluteSize.Y,
            leftBleed = 0,
            rightBleed = 0,
            topBleed = 0
        }

        if current2 then
            local absolutePosition = current.AbsolutePosition
            local absolutePosition2 = current2.AbsolutePosition
            local absoluteWindowSizeX = current2.AbsoluteWindowSize.X
            local var9 = absolutePosition.Y - absolutePosition2.Y + current2.CanvasPosition.Y
            tbl2.leftBleed = math.max(0, absolutePosition.X - absolutePosition2.X)
            tbl2.rightBleed = math.max(0, absolutePosition2.X + absoluteWindowSizeX - (absolutePosition.X + current.AbsoluteSize.X))
            tbl2.topBleed = math.max(0, var9)
        end
        var4(tbl2)
    end, { var4, tbl1.verticalScrollingFrameRef })

    React.useEffect(function()
        var9()
        local current = if tbl1.verticalScrollingFrameRef then tbl1.verticalScrollingFrameRef.current else nil

        if current == nil then
            return nil
        end
        local connection = current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(var9)
        return function()
            connection:Disconnect()
        end
    end, { var9, tbl1.verticalScrollingFrameRef })

    local onActivated = tbl1.onActivated
    local var10 = React.useCallback(function()
        local videoPlaybackContext = tbl1.sduiContext.videoPlaybackContext
        if videoPlaybackContext then
            videoPlaybackContext.videoPlaybackCoordinator:reset(VideoEndReason.TileClicked, nil, universeId, nil)
        end
        if onActivated then
            onActivated()
        end
    end, { onActivated, tbl1.sduiContext, universeId })

    local var11 = React.useCallback(function()
        if GetInputModeStore(false).getPreferredInputType(false) == Responsive.Input.Pointer then
            var6(true)
        end
    end, {})
    local var12 = React.useCallback(function()
        var6(false)
    end, {})

    local var13 = React.useCallback(function()
        var8(true)
    end, {})
    local var14 = React.useCallback(function()
        var8(false)
    end, {})

    local color3 = var1.Color.Surface.Surface_0.Color3
    local var15 = React.useMemo(function()
        return getSduiFullBleedHeroFades(tbl1.bottomFadeEasingExponent, tbl1.cornerScrimEasingExponent)
    end, { tbl1.bottomFadeEasingExponent, tbl1.cornerScrimEasingExponent })
    local backgroundBottomBleed = tbl1.backgroundBottomBleed or 0
    local bottomFadeHeight = tbl1.bottomFadeHeight or 0
    local var16 = React.useMemo(function()
        return {
            fadePosition = var3:map(function(tbl2)
                local var16 = tbl2.heroHeight + tbl2.topBleed + backgroundBottomBleed
                local var17 = tbl2.heroWidth + tbl2.leftBleed + tbl2.rightBleed
                local mediaHeight = getMediaHeight(math.ceil(var17))
                return UDim2.new(0, 0, 1, -math.max(var16 - mediaHeight, 0))
            end),
            mediaSize = var3:map(function(tbl2): UDim2
                local xOffset = math.ceil(tbl2.heroWidth + tbl2.leftBleed + tbl2.rightBleed)
                return UDim2.fromOffset(xOffset, (getMediaHeight(xOffset)))
            end),
            backgroundPosition = var3:map(function(tbl2): UDim2
                return UDim2.fromOffset(-tbl2.leftBleed, -tbl2.topBleed)
            end),
            backgroundSize = var3:map(function(tbl2): UDim2
                return UDim2.new(1, tbl2.leftBleed + tbl2.rightBleed, 1, tbl2.topBleed + backgroundBottomBleed)
            end)
        }
    end, { var3, backgroundBottomBleed })

    local image = if tbl1.backgroundImage == nil or tbl1.backgroundImage == "" then nil else React.createElement(
        "ImageLabel",
        {
            Size = var16.mediaSize,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = tbl1.backgroundImage,
            ScaleType = Enum.ScaleType.Crop,
            ZIndex = 1
        }
    )
    local background = React.createElement("Frame", {
        BackgroundColor3 = color3,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 1,
        Position = var16.backgroundPosition,
        Size = var16.backgroundSize
    }, {
        Image = image,
        MediaCover = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = var16.mediaSize,
                ZIndex = 2
            },
            {
                Media = React.createElement(SduiGameVideoThumbnail, {
                    sduiContext = tbl1.sduiContext,
                    analyticsContext = tbl1.analyticsContext,
                    videoPlayer = tbl1.videoPlayer,
                    universeId = universeId,
                    placeId = placeId,
                    cornerRadius = 0,
                    isHovered = isHovered,
                    isSelected = isSelected,
                    playbackCandidateRef = var2,
                    isUserIntentModeAutoplayCandidate = tbl1.isUserIntentModeAutoplayCandidate ~= false
                })
            }
        ),
        CornerScrim = React.createElement(
            "Frame",
            {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = color3,
                BorderSizePixel = 0,
                ZIndex = 3
            },
            {
                Gradient = React.createElement(
                    "UIGradient",
                    {
                        Rotation = tbl1.cornerScrimRotation or -70,
                        Transparency = var15.cornerScrimTransparency
                    }
                )
            }
        ),
        BottomFade = React.createElement(
            "Frame",
            {
                AnchorPoint = Vector2.new(0, 1),
                Position = var16.fadePosition,
                Size = UDim2.new(1, 0, 0, bottomFadeHeight),
                BackgroundColor3 = color3,
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                ZIndex = 4
            },
            {
                Gradient = React.createElement("UIGradient", { Rotation = 90, Transparency = var15.bottomFadeTransparency })
            }
        )
    })

    local createElement = React.createElement
    local tbl2 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = tbl1.layoutOrder,
        ref = var2,
        [React.Change.AbsoluteSize] = var9,
        [React.Event.MouseEnter] = var11,
        [React.Event.MouseLeave] = var12,
        [React.Tag] = getTestId(tbl1.testId or "sdui-full-bleed-hero")
    }
    local tbl3 = {
        Background = background,
        TapTarget = React.createElement("TextButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            Selectable = true,
            SelectionImageObject = tbl1.sduiContext.dependencies.cursors.tileCursor,
            ZIndex = 2,
            [React.Event.Activated] = var10,
            [React.Event.SelectionGained] = var13,
            [React.Event.SelectionLost] = var14
        }),
        Content = React.createElement("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 3
        }, {
            ContentComponent = tbl1.contentComponent
        })
    }
    return createElement("Frame", tbl2, tbl3)
end

return SduiFullBleedHero
