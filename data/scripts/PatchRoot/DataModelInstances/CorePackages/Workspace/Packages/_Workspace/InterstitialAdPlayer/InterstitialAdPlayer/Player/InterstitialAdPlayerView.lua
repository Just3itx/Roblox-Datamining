-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:41:15Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local InterstitialAdPlayerParent = InterstitialAdPlayer.Parent

local VideoPlayer = require(InterstitialAdPlayerParent.VideoPlayer)
local FocusNavigationUtils = require(InterstitialAdPlayerParent.FocusNavigationUtils)
local Foundation = require(InterstitialAdPlayerParent.Foundation)
local Localization = require(InterstitialAdPlayerParent.Localization)
local React = require(InterstitialAdPlayerParent.React)
local ReactFocusNavigation = require(InterstitialAdPlayerParent.ReactFocusNavigation)

local _AdSession = require(InterstitialAdPlayer.AdSession)
local OverMediaControls = require(InterstitialAdPlayer.Components.OverMediaControls)
local PlaybackToggleIndicator = require(InterstitialAdPlayer.Components.PlaybackToggleIndicator)
local ReportAdDialog = require(InterstitialAdPlayer.Components.ReportAdDialog)
local ReportAdErrorBoundary = require(InterstitialAdPlayer.Components.ReportAdErrorBoundary)
local WhyThisAdDialog = require(InterstitialAdPlayer.Components.WhyThisAdDialog)

local Badge = Foundation.Badge
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local Progress = Foundation.Progress
local View = Foundation.View
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeVariant = Foundation.Enums.BadgeVariant
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization
local useMostRecentOrDefaultFocusBehavior = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior

local FFlagLuaAppInterstitialAdVideoUsage = VideoPlayer.FFlagLuaAppInterstitialAdVideoUsage

local vector2 = Vector2.new(320, 320)

local backgroundStyle = {
    Color3 = Color3.new(0, 0, 0),
    Transparency = 0
}
local internalVideoUsage = if FFlagLuaAppInterstitialAdVideoUsage then Enum.InternalVideoUsage:FromName("InterstitialAd") else nil
local ease = {
    duration = 0.4,
    easingStyle = Enum.EasingStyle.Sine
}
local tbl1 = {
    duration = 0.18,
    easingStyle = Enum.EasingStyle.Sine
}
local selectionGroup = {
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop
}

local function InfoPanel(tbl5)
    local var2 = useTokens()
    local view = tbl5.view
    local var3 = useLocalization({
        Ad = "Feature.NativeAds.Label.Ad",
        WhyThisAd = "CoreScripts.Ads.Label.WhyThisAd",
        ReportAd = "CoreScripts.Ads.Label.ReportAd",
        SkipAd = "CoreScripts.Ads.Label.SkipAd",
        SkipIn = {
            "CoreScripts.Ads.Label.SkipIn",
            RBX_NUMBER = view.secondsUntilSkip
        }
    })
    local ref = useFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isAutoFocusRoot = true,
        isFocusable = view.overlay == "Menu"
    })
    local items = {
        {
            id = "WhyThisAd",
            icon = "circle-i",
            text = var3.WhyThisAd
        },
        {
            id = "ReportAd",
            icon = "flag",
            text = var3.ReportAd
        }
    }

    local createElement = React.createElement
    local var5 = View
    local tbl7 = {
        tag = "position-bottom-left anchor-bottom-left size-full-0 auto-y",
        backgroundStyle = var2.Color.Surface.Surface_0,
        padding = {
            top = UDim.new(0, 48),
            bottom = UDim.new(0, var2.Padding.XLarge),
            left = UDim.new(0, var2.Padding.XLarge),
            right = UDim.new(0, var2.Padding.XLarge)
        },
        layout = {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, var2.Gap.Small)
        },
        ZIndex = 2
    }

    local tbl8 = {
        Scrim = React.createElement("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0.1) }),
        Top = React.createElement(View, {
            LayoutOrder = 1,
            tag = "row align-y-bottom gap-large size-full-0 auto-y"
        }, {
            Information = React.createElement(
                View,
                { LayoutOrder = 1, tag = "row align-y-center grow gap-small auto-y" },
                {
                    Ad = React.createElement(Badge, { text = var3.Ad, variant = BadgeVariant.Standard, shape = BadgeShape.Box })
                }
            ),
            ActionRail = React.createElement(View, { LayoutOrder = 2, tag = "col auto-xy" }, {
                Mute = React.createElement(IconButton, {
                    LayoutOrder = 1,
                    testId = "interstitial-ad-player--mute",
                    icon = if view.muted then "speaker-slash" else "speaker",
                    size = InputSize.Large,
                    onActivated = tbl5.onToggleMute
                }),
                More = React.createElement(Menu, {
                    LayoutOrder = 2,
                    ref = ref,
                    selectionGroup = selectionGroup,
                    isOpen = view.overlay == "Menu",
                    items = items,
                    size = InputSize.Large,
                    side = PopoverSide.Left,
                    align = PopoverAlign.End,
                    onPressedOutside = tbl5.onCloseOverlay,
                    onActivated = function(arg1)
                        if arg1 == "WhyThisAd" or arg1 == "ReportAd" then
                            tbl5.onOpenOverlay(arg1)
                        end
                    end
                }, {
                    Button = React.createElement(IconButton, {
                        testId = "interstitial-ad-player--more",
                        icon = "three-dots-vertical",
                        size = InputSize.Large,
                        onActivated = tbl5.onToggleMenu
                    })
                })
            })
        }),
        ProgressRow = React.createElement(View, {
            LayoutOrder = 2,
            tag = "row align-y-center size-full-400"
        }, {
            Progress = React.createElement(Progress, {
                shape = ProgressShape.Bar,
                size = ProgressSize.Small,
                width = UDim.new(1, 0),
                value = tbl5.progress:map(function(num1: number): number
                    return num1 * 100
                end)
            })
        }),
        Actions = 0
    }

    local createElement2 = React.createElement
    local var6 = View
    local tbl9 = {
        LayoutOrder = 3,
        tag = {
            ["row flex-x-between align-y-center size-full-0 auto-y"] = view.hasClickThrough,
            ["row align-x-right align-y-center size-full-0 auto-y"] = not view.hasClickThrough
        }
    }
    local tbl10 = {
        ClickOut = if view.hasClickThrough then React.createElement(
            OverMediaControls.ClickOutButton,
            {
                logo = tbl5.advertiserLogo,
                ctaButtonType = tbl5.ctaButtonType,
                onActivated = tbl5.onClickOut
            }
        ) else nil,
        Skip = if view.isSkippable then React.createElement(
            OverMediaControls.SkipButton,
            {
                text = if view.canSkip then var3.SkipAd else var3.SkipIn,
                isDisabled = not view.canSkip,
                onActivated = tbl5.onSkip
            }
        ) else nil
    }
    tbl8.Actions = createElement2(var6, tbl9, tbl10)
    return createElement(var5, tbl7, tbl8)
end

local function ReportAdFocusRoot(tbl5)
    local var2 = useTokens()
    local ref = useFocusRoot({ surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp, isAutoFocusRoot = true })

    return React.createElement(View, {
        testId = "interstitial-ad-player--report-ad",
        tag = "size-full",
        ZIndex = 5,
        backgroundStyle = var2.Color.Common.Backdrop,
        onActivated = function() end,
        stateLayer = {
            affordance = StateLayerAffordance.None
        },
        selection = { Selectable = false },
        ref = ref
    }, tbl5.children)
end

local function InterstitialAdPlayerView(tbl5)
    local view = tbl5.view
    local video = tbl5.video

    local var2 = useFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        isAutoFocusRoot = true,
        isFocusable = view.overlay == nil or view.overlay == "Browser",
        shouldRestoreFocus = false
    })

    local ref, var1 = useMostRecentOrDefaultFocusBehavior(var2)

    local controls = React.createElement(
        View,
        {
            tag = "size-full",
            ZIndex = 2,
            Visible = tbl5.controlsVisible,
            ref = var1,
            selectionGroup = selectionGroup
        },
        {
            TapToPause = React.createElement(View, {
                ref = ref,
                testId = "interstitial-ad-player--tap",
                tag = "size-full",
                ZIndex = 1,
                onActivated = tbl5.onTogglePause,
                stateLayer = {
                    affordance = StateLayerAffordance.None
                }
            }),
            PlaybackToggle = React.createElement(PlaybackToggleIndicator, { isPlaying = not view.userPaused, toggleCount = view.toggleCount }),
            JoiningServer = React.createElement(
                OverMediaControls.Fade,
                {
                    tag = "position-top-center anchor-top-center size-full-0 auto-y",
                    visible = view.showsJoiningServer,
                    ease = ease
                },
                {
                    JoiningServer = React.createElement(OverMediaControls.JoiningServer)
                }
            ),
            TopLeft = React.createElement(
                OverMediaControls.Fade,
                {
                    tag = "position-top-left anchor-top-left auto-xy padding-xlarge",
                    visible = view.userPaused and view.isActive,
                    ease = tbl1
                },
                {
                    Back = React.createElement(OverMediaControls.BackButton, { onActivated = tbl5.onBack })
                }
            ),
            Info = if view.isActive then React.createElement(InfoPanel, tbl5) else nil,
            MenuBackdrop = if view.overlay == "Menu" then React.createElement(View, {
                testId = "interstitial-ad-player--menu-backdrop",
                tag = "size-full",
                ZIndex = 4,
                onActivated = tbl5.onCloseOverlay,
                stateLayer = {
                    affordance = StateLayerAffordance.None
                },
                selection = { Selectable = false }
            }) else nil
        }
    )

    local videoSize = tbl5.videoSize
    local bool1 = not (videoSize == nil or not (videoSize.X >= vector2.X)) and videoSize.Y >= vector2.Y
    local createElement = React.createElement
    local var5 = View
    local tbl6 = {
        tag = "size-full",
        onAbsoluteSizeChanged = tbl5.onScreenSize
    }
    local tbl7 = { Screen = 0, WhyThisAd = 0, ReportAd = 0, EnterFade = 0 }

    local createElement2 = React.createElement
    local var6 = View
    local tbl8 = { tag = "size-full", backgroundStyle = backgroundStyle }
    local tbl9 = {
        VideoBounds = React.createElement(View, {
            tag = "position-center-center anchor-center-center size-full",
            aspectRatio = {
                AspectRatio = tbl5.videoAspect,
                AspectType = Enum.AspectType.FitWithinMaxSize
            },
            onAbsoluteSizeChanged = tbl5.onVideoSize
        }, {
            Video = React.createElement(video.Component, {
                video = video.content,
                shouldStartPlayback = video.shouldPlay,
                loadImmediately = true,
                preservePlaybackPosition = true,
                showVideoWhenPaused = true,
                muted = video.muted,
                looped = false,
                internalVideoUsage = internalVideoUsage,
                videoPlaybackStateRef = video.playbackStateRef,
                Size = UDim2.fromScale(1, 1),
                ScaleType = Enum.ScaleType.Fit,
                onLoadingStateChanged = video.onLoadingStateChanged,
                onVideoEnded = video.onVideoEnded,
                onAspectRatioChanged = video.onAspectRatioChanged
            })
        }),
        Controls = React.createElement(View, {
            tag = "position-center-center anchor-center-center",
            Size = if bool1 and videoSize then UDim2.fromOffset(videoSize.X, videoSize.Y) else UDim2.fromScale(1, 1),
            ZIndex = 2
        }, { Controls = controls })
    }
    tbl7.Screen = createElement2(var6, tbl8, tbl9)

    tbl7.WhyThisAd = if view.overlay == "WhyThisAd" then React.createElement(WhyThisAdDialog, {
        advertiserName = tbl5.advertiserName,
        payerName = tbl5.payerName,
        learnMoreUrl = tbl5.learnMoreUrl,
        onLearnMore = tbl5.onOpenExternally,
        onClose = tbl5.onCloseOverlay
    }) else nil
    local element2

    if view.overlay == "ReportAd" then
        element2 = React.createElement(ReportAdErrorBoundary, {
            onError = tbl5.onCloseOverlay
        }, {
            Root = React.createElement(ReportAdFocusRoot, nil, {
                Dialog = React.createElement(ReportAdDialog, {
                    illegalContentReportingUrl = tbl5.illegalContentReportingUrl,
                    reportAbuse = tbl5.reportAbuse,
                    onOpenExternally = tbl5.onOpenExternally,
                    onClose = tbl5.onCloseOverlay
                })
            })
        })
    else
        element2 = nil
    end

    tbl7.ReportAd = element2

    tbl7.EnterFade = React.createElement(View, {
        tag = "size-full",
        backgroundStyle = tbl5.enterFade:map(function(num1: number)
            return {
                Color3 = backgroundStyle.Color3,
                Transparency = 1 - num1
            }
        end),
        ZIndex = 10
    })

    return createElement(var5, tbl6, tbl7)
end

return InterstitialAdPlayerView
