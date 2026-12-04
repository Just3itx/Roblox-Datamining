-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:01:30Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local SponsoredTilesParent = SponsoredTiles.Parent
local GameTile = require(SponsoredTilesParent.GameTile)

local formatExperienceThumbnail = GameTile.formatExperienceThumbnail
local useIsHoveredTile = GameTile.useIsHoveredTile
local useNavigateToGameDetails = GameTile.useNavigateToGameDetails
local GameTileThumbnailBadges = GameTile.GameTileThumbnailBadges
local getAvailableGameTileOverflowMenuItems = GameTile.getAvailableGameTileOverflowMenuItems
local SpanTileOverflowMenu = require(SponsoredTiles.SpanTileOverflowMenu.SpanTileOverflowMenu)
local TwoByOneTileTelemetry = require(SponsoredTilesParent.SponsoredTilesTelemetry).TwoByOneTileTelemetry
local _types = require(SponsoredTiles.types)
local SponsoredFootnoteLabel = require(SponsoredTiles.SponsoredFootnoteLabel)
local HiddenTileContent = GameTile.HiddenTileContent
local HoverTileCoordinator = GameTile.HoverTileCoordinator

local React = require(SponsoredTilesParent.React)
local Foundation = require(SponsoredTilesParent.Foundation)

local ButtonSize = Foundation.Enums.ButtonSize
local useTokens = Foundation.Hooks.useTokens
local Image = Foundation.Image
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Responsive = require(SponsoredTilesParent.Responsive)
local AppBlox = require(SponsoredTilesParent.AppBlox)
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local useOverflowMenuOpen = AppBlox.useOverflowMenuOpen
local useTriggerFeedback = require(SponsoredTilesParent.InteractionFeedback).useTriggerFeedback
local ImpressionsTagUtility = require(SponsoredTilesParent.Impressions).ImpressionsTagUtility
local GetTextSize = require(SponsoredTilesParent.Style).GetTextSize
local PlayButton = require(SponsoredTilesParent.GamePlayButton).PlayButton
local useOnPlayButtonCallback = require(SponsoredTilesParent.GamePlayButton).useOnPlayButtonCallback
local usePlayButtonState = require(SponsoredTilesParent.GamePlayButton).usePlayButtonState
local useLocalization = require(SponsoredTilesParent.Localization).Hooks.useLocalization
local useRoactService = require(SponsoredTilesParent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(SponsoredTilesParent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local AppSessionService = RoactServiceTags.AppSessionService
local RobloxAppSessionization = require(SponsoredTilesParent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType
local SharedFlags = require(SponsoredTilesParent.SharedFlags)
local sponsoredGamesRecordClick = require(SponsoredTilesParent.DiscoveryAnalytics).Requests.sponsoredGamesRecordClick
local DiscoveryTypes = require(SponsoredTilesParent.DiscoveryTypes)
local GameCollectionItemTypes = DiscoveryTypes.GameCollectionItemTypes
local useValidTileBadges = GameTile.useValidTileBadges
local useTagAsViewportAutoplayCandidate = require(SponsoredTilesParent.VideoUtils).useTagAsViewportAutoplayCandidate
local useTagAsSponsoredAdViewabilityCandidate = require(SponsoredTilesParent.SponsoredAdViewability).useTagAsSponsoredAdViewabilityCandidate
local OmniRecommendationsContentType = DiscoveryTypes.OmniRecommendationsContentType
local SponsoredTilesTelemetry = require(SponsoredTilesParent.SponsoredTilesTelemetry)
local openAdClickoutUrl = require(SponsoredTiles.openAdClickoutUrl)
local useNavigation = require(SponsoredTilesParent.Navigation).useNavigation
local AppPage = require(SponsoredTilesParent.RobloxAppEnums).AppPage

local FFlagLuaAppSponsoredTileBadgeContentPadding = require(SponsoredTiles.Flags.FFlagLuaAppSponsoredTileBadgeContentPadding)
local FFlagLuaAppAdClickoutEvent = require(SponsoredTiles.Flags.FFlagLuaAppAdClickoutEvent)

local maxWidth = game:DefineFastInt("LuaAppTwoByOneTileSmallScreenBreakpoint", 600)

local num2 = game:DefineFastInt("LuaAppTwoByOneTileLogoHeightPercentLandscape", 20)

local num3 = game:DefineFastInt("LuaAppTwoByOneTileLogoHeightPercentSquare", 36)

local num4 = game:DefineFastInt("LuaAppTwoByOneTileGradientStartOpacityPercent", 30)

local num5 = game:DefineFastInt("LuaAppTwoByOneTileGradientEndOpacityPercent", 100)
local num6 = game:DefineFastInt("LuaAppTwoByOneTileGradientWidthPercent", 50)
local FFlagLuaAppHomePageFirstImageLoadObserver = SharedFlags.FFlagLuaAppHomePageFirstImageLoadObserver
local FFlagLuaAppFeatureTileHapticsFix = SharedFlags.FFlagLuaAppFeatureTileHapticsFix
local FFlagLuaAppTileVideoCandidateOnly = SharedFlags.FFlagLuaAppTileVideoCandidateOnly
local FFlagLuaAppDemoModePlayButtonTelemetry = SharedFlags.FFlagLuaAppDemoModePlayButtonTelemetry
local FFlagLuaAppHomeThumbnailPrefetch = SharedFlags.FFlagLuaAppHomeThumbnailPrefetch
local FFlagLuaAppSduiSponsoredTwoByOneTile = SharedFlags.FFlagLuaAppSduiSponsoredTwoByOneTile
local FFlagLuaAppEnableReportExperience = SharedFlags.FFlagLuaAppEnableReportExperience
local FFlagLuaAppSponsoredTileFootnoteText = SharedFlags.FFlagLuaAppSponsoredTileFootnoteText
local FFlagLuaAppEnableFlexibleFeatureTileVariants = SharedFlags.FFlagLuaAppEnableFlexibleFeatureTileVariants
local FFlagLuaAppAdClickoutDeeplink = SharedFlags.FFlagLuaAppAdClickoutDeeplink
local resolveGameTileThumbnailUri = if FFlagLuaAppHomeThumbnailPrefetch then GameTile.resolveGameTileThumbnailUri else nil
local str1 = if FFlagLuaAppFeatureTileHapticsFix then "TileLongPress" else "TwoByOneTileLongPress"
local white = Color3.new(1, 1, 1)
local black = Color3.new(0, 0, 0)

local yScale = num2 / 100
local num7 = num3 / 100
local num8 = num4 / 100
local num9 = num5 / 100
local num10 = num6 / 100

local tbl1 = {
    Default = { ctaStyle = nil, onCtaActivation = "JoinGame", onTileActivation = "OpenEdp" },
    Variant1 = { ctaStyle = nil, onCtaActivation = nil, onTileActivation = "JoinGame" },
    Variant2 = {
        ctaStyle = "StandardLight",
        onCtaActivation = "OpenEdp",
        onTileActivation = "JoinGame"
    },
    Variant3 = {
        ctaStyle = "OverMedia",
        onCtaActivation = "OpenEdp",
        onTileActivation = "JoinGame"
    }
}

return function(tbl2)
    local var1 = useNavigateToGameDetails()
    local var2 = useRoactService(RoactNetworking)
    local var3 = useRoactService(AppSessionService)

    local var4 = useLocalization({ sponsoredText = "Feature.GamePage.Label.Sponsored", joinButtonText = "Common.VisitGame.Label.Play" })
    local bool1 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then tbl2.contentType == OmniRecommendationsContentType.AdLink else nil
    local clickoutUrl = if FFlagLuaAppEnableFlexibleFeatureTileVariants
        and bool1
        and tbl2.clickoutUrl ~= ""
        and tbl2.ctaText ~= nil
        and tbl2.ctaText ~= "" then tbl2.clickoutUrl else nil
    local var5 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then useNavigation() else nil
    local playableText = if tbl2.ctaText then tbl2.ctaText else var4.joinButtonText
    local var7 = tbl1[tbl2.tileVariant] or tbl1.Default
    local bool2 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then not (tbl2.ctaText == nil or tbl2.ctaText == "") and (not bool1 or clickoutUrl ~= nil) else var7.onCtaActivation == "OpenEdp"
    local var8 = useTokens()
    local uDim = UDim.new(0, var8.Radius.Medium)
    local offset, offset2, var9, var10, var11, offset3, var12, yOffset, var13

    if Responsive.useResponsive({{ Key = "Smaller", maxWidth = maxWidth }}) == "Smaller" then
        offset = var8.Padding.Medium
        offset2 = var8.Padding.Medium
        var9 = var8.Typography.TitleLarge
        var10 = var8.Typography.BodySmall
        var11 = var8.Typography.CaptionSmall
        offset3 = var8.Gap.XXSmall
        var12 = ButtonSize.Small
        yOffset = var8.Size.Size_800
        var13 = var8.Typography.TitleSmall
    else
        offset = var8.Padding.Large
        offset2 = var8.Padding.Large
        var9 = var8.Typography.HeadingMedium
        var10 = var8.Typography.BodyMedium
        var11 = var8.Typography.CaptionMedium
        offset3 = var8.Gap.XSmall
        var12 = ButtonSize.Medium
        yOffset = var8.Size.Size_1000
        var13 = var8.Typography.TitleMedium
    end

    local var14 = var8.Padding.Large * 4

    local width = React.useMemo(function(): UDim
        local textSize = GetTextSize(playableText, var13.FontSize, var13.Font, Vector2.new(math.huge, math.huge))

        return UDim.new(0, textSize.X + var14)
    end, { playableText, var13, var14 })

    local color3 = if FFlagLuaAppEnableFlexibleFeatureTileVariants or var7.ctaStyle == "StandardLight" then var8.Color.Extended.White.White_20.Color3 else var8.LightMode.ActionOverMedia.Background.Color3
    local transparency = if FFlagLuaAppEnableFlexibleFeatureTileVariants or var7.ctaStyle == "StandardLight" then var8.Color.Extended.White.White_20.Transparency else var8.LightMode.ActionOverMedia.Background.Transparency
    local var16 = tonumber(tbl2.logoAspectRatio)
    local aspectRatio = if var16 then if var16 > 0 then var16 else 1 else 1
    local yScale2 = if aspectRatio == 3 then yScale else num7
    local universeId = if FFlagLuaAppEnableFlexibleFeatureTileVariants then if tbl2.universeId == "0" then "" else tbl2.universeId or "" else tbl2.universeId
    local placeId = tbl2.placeId

    local var19 = useValidTileBadges(universeId, tbl2.topicId, tbl2.badgeOverride)

    local hoverKey = tbl2.hoverKey
    local isSelected, var21 = React.useState(false)
    local var22 = React.useRef(nil)
    local var23 = useTriggerFeedback()
    local var24 = useOverflowMenuOpen(hoverKey)

    local isHovered = useIsHoveredTile(var22, hoverKey, true)

    local var26 = React.useRef(false)

    local useCallback = React.useCallback
    local function func1()
        if tbl2.isSponsored and tbl2.adId and not (FFlagLuaAppSduiSponsoredTwoByOneTile and tbl2.disableSponsoredClickRecording) then
            sponsoredGamesRecordClick(var2, tbl2.adId)
        end
    end

    local isSponsored = tbl2.isSponsored
    local adId = tbl2.adId
    local disableSponsoredClickRecording = if FFlagLuaAppSduiSponsoredTwoByOneTile then tbl2.disableSponsoredClickRecording else nil
    local var27 = useCallback(func1, { var2, isSponsored, adId, disableSponsoredClickRecording })

    local var28 = React.useCallback(function()
        var26.current = false
    end, {})

    local useCallback2 = React.useCallback
    local function func2()
        if FFlagLuaAppSduiSponsoredTwoByOneTile and tbl2.onOpenGameDetails then
            tbl2.onOpenGameDetails()
        else
            local tbl3 = {
                index = tbl2.index,
                placeIdOverride = tbl2.placeIdOverride,
                experienceJoinData = {
                    launchData = if tbl2.launchDataOverride then tbl2.launchDataOverride else nil,
                    tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
                    nativeAdData = tbl2.adId
                }
            }

            var1(universeId, tbl3)

            if not FFlagLuaAppSduiSponsoredTwoByOneTile then
                TwoByOneTileTelemetry.logTwoByOneTileViewGameDetailsActivated()
            end

            if tbl2.reportGameDetailOpened then
                tbl2.reportGameDetailOpened(tbl2.index, universeId)
            end
        end

        if FFlagLuaAppSduiSponsoredTwoByOneTile then
            TwoByOneTileTelemetry.logTwoByOneTileViewGameDetailsActivated()
        end
    end

    local index = tbl2.index
    local placeIdOverride = tbl2.placeIdOverride
    local launchDataOverride = tbl2.launchDataOverride
    local reportGameDetailOpened = tbl2.reportGameDetailOpened
    local adId2 = tbl2.adId
    local onOpenGameDetails = if FFlagLuaAppSduiSponsoredTwoByOneTile then tbl2.onOpenGameDetails else nil
    local var29 = useCallback2(
        func2,
        {
            var1,
            universeId,
            index,
            placeIdOverride,
            launchDataOverride,
            reportGameDetailOpened,
            adId2,
            onOpenGameDetails
        }
    )

    local var30 = React.useCallback(function()
        var21(true)
        if tbl2.onSelectionGained then
            tbl2.onSelectionGained()
        end
    end, { tbl2.onSelectionGained })

    local var31 = React.useCallback(function()
        var21(false)
        if tbl2.onSelectionLost then
            tbl2.onSelectionLost()
        end
    end, { tbl2.onSelectionLost })

    local isSponsored2 = tbl2.isSponsored
    local useMemo = React.useMemo
    local function func3()
        return getAvailableGameTileOverflowMenuItems({
            isSponsored = isSponsored2,
            enableSponsoredFeedback = tbl2.enableSponsoredFeedback,
            enableReportAd = tbl2.enableReportAd,
            enableReportExperience = if FFlagLuaAppEnableReportExperience and not (FFlagLuaAppEnableFlexibleFeatureTileVariants and bool1) then tbl2.enableReportExperience else nil,
            enableExplicitFeedback = if FFlagLuaAppEnableFlexibleFeatureTileVariants and bool1 then nil else tbl2.enableExplicitFeedback
        })
    end

    local enableSponsoredFeedback = tbl2.enableSponsoredFeedback
    local enableReportAd = tbl2.enableReportAd
    local enableReportExperience = if FFlagLuaAppEnableReportExperience then tbl2.enableReportExperience else nil
    local enableExplicitFeedback = tbl2.enableExplicitFeedback
    local var32 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then bool1 else nil
    local availableMenuItems = useMemo(
        func3,
        {
            isSponsored2,
            enableSponsoredFeedback,
            enableReportAd,
            enableReportExperience,
            enableExplicitFeedback,
            var32
        }
    )

    local useCallback3 = React.useCallback
    local function func4()
        local current = var26.current
        var26.current = true
        if FFlagLuaAppSduiSponsoredTwoByOneTile and current == false and tbl2.onTouchLongPress then
            tbl2.onTouchLongPress()
            return
        end

        if current ~= false or next(availableMenuItems) == nil then
            return
        end

        if var23 and not var24 then
            local tbl3 = {
                universeId = universeId,
                sortId = tbl2.topicId
            }

            var23(str1, "Press", tbl2.appPage or "Unknown", tbl3)
        end
        getOverflowMenuSignalStore().openMenu(hoverKey)
    end

    local appPage = tbl2.appPage
    local topicId = tbl2.topicId
    local onTouchLongPress = if FFlagLuaAppSduiSponsoredTwoByOneTile then tbl2.onTouchLongPress else nil
    local var34 = useCallback3(func4, { hoverKey, appPage, topicId, var23, availableMenuItems, var24, universeId, onTouchLongPress })

    local reportExperienceLaunched = React.useCallback(function(str2: string?)
        if var3 then
            SetGamePlaySession(var3, SessionType.StructuralIdentifier.GamePlayFromHoverTile, true)
        end

        if isHovered then
            HoverTileCoordinator.default:reset()
        end

        if not tbl2.reportExperienceLaunched then
            return
        end

        local tbl3 = {
            placeId = placeId,
            universeId = universeId,
            adId = tbl2.adId,
            tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
            placeIdOverride = tbl2.placeIdOverride,
            launchDataOverride = tbl2.launchDataOverride
        }
        local reportExperienceLaunched = tbl2.reportExperienceLaunched

        local appPage2 = tbl2.appPage
        local twoByOneTile = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile
        local twoByOneTile2 = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile
        local index2 = tbl2.index
        if not FFlagLuaAppDemoModePlayButtonTelemetry then
            str2 = nil
        end

        reportExperienceLaunched(tbl3, appPage2, twoByOneTile, twoByOneTile2, index2, str2)
    end, {
        var3,
        tbl2.reportExperienceLaunched,
        placeId,
        universeId,
        tbl2.appPage,
        tbl2.index,
        tbl2.adId,
        tbl2.placeIdOverride,
        tbl2.launchDataOverride,
        isHovered
    })

    local var36 = usePlayButtonState(var2, universeId)

    local var37 = useOnPlayButtonCallback

    local appPage2 = tbl2.appPage
    local str2 = "TwoByOneTile"
    local var38 = nil
    local str3 = "TwoByOneTile"
    local tbl3 = {
        launchData = tbl2.launchDataOverride,
        tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
        nativeAdData = tbl2.adId
    }
    local var39 = if tbl2.placeIdOverride then tbl2.placeIdOverride else tbl2.placeId
    local var40 = var37(universeId, appPage2, str2, var38, str3, tbl3, var39)

    local onActivated = React.useCallback(function()
        TwoByOneTileTelemetry.logTwoByOneTileGameJoinInitiated()
        TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
        var27()
    end, { var27 })

    local var42 = React.useCallback(function()
        TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
        var27()
        var29()
    end, { var27, var29 })
    local useCallback4 = React.useCallback
    local function func5()
        TwoByOneTileTelemetry.logTwoByOneTileGameJoinInitiated()

        var40(
            if FFlagLuaAppEnableFlexibleFeatureTileVariants then var36.secondaryPlayButtonState or var36.playButtonState else var36.playButtonState,
            reportExperienceLaunched
        )
    end

    local playButtonState = var36.playButtonState
    local secondaryPlayButtonState = if FFlagLuaAppEnableFlexibleFeatureTileVariants then var36.secondaryPlayButtonState else nil
    local var43 = useCallback4(func5, { var40, playButtonState, secondaryPlayButtonState, reportExperienceLaunched })

    local var44 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then React.useCallback(function(detail: string)
        if tbl2.isSponsored and tbl2.adId then
            sponsoredGamesRecordClick(var2, tbl2.adId)
        end
        if FFlagLuaAppAdClickoutEvent and tbl2.adId ~= nil and tbl2.adId ~= "" then
            SponsoredTilesTelemetry.Events.adClickout(
                tbl2.adId,
                GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
                detail
            )
        end

        if FFlagLuaAppAdClickoutDeeplink then
            openAdClickoutUrl(var5, detail)
            return
        end
        var5.navigate(AppPage.GenericWebPage, { detail = detail, extraProps = { showDomainAsTitle = true } })
    end, {
        var5,
        var2,
        tbl2.isSponsored,
        tbl2.adId
    }) else nil

    local var45 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then React.useCallback(function()
        TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
        var44(clickoutUrl)
    end, { clickoutUrl, var44 }) else nil

    local useCallback5 = React.useCallback
    local function func6()
        if var26.current then
            var26.current = false
            return
        end

        if FFlagLuaAppEnableFlexibleFeatureTileVariants and bool1 and clickoutUrl == nil then
            return
        end

        if isHovered then
            HoverTileCoordinator.default:reset()
        end

        if FFlagLuaAppEnableFlexibleFeatureTileVariants and bool1 then
            TwoByOneTileTelemetry.logTwoByOneTileActivated()
            var44(clickoutUrl)
            return
        end

        TwoByOneTileTelemetry.logTwoByOneTileActivated()
        var27()

        if FFlagLuaAppEnableFlexibleFeatureTileVariants then
            var43()
        elseif var7.onTileActivation == "OpenEdp" then
            var29()
        elseif var7.onTileActivation == "JoinGame" then
            var43()
        end
    end

    local onTileActivation = if FFlagLuaAppEnableFlexibleFeatureTileVariants then nil else var7.onTileActivation
    local var46 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then bool1 else nil
    local var47 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then clickoutUrl else nil
    local var48 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then var44 else nil
    local var49 = useCallback5(func6, { isHovered, onTileActivation, var29, var43, var27, var46, var47, var48 })
    local image = if FFlagLuaAppHomeThumbnailPrefetch then resolveGameTileThumbnailUri({
        placeId = placeId,
        useGridTile = true,
        isEmphasized = true,
        perEntryWideAssetId = tbl2.wideAssetId,
        topicId = tbl2.topicId
    }) else formatExperienceThumbnail(
        tbl2.wideAssetId,
        FFlagLuaAppEnableFlexibleFeatureTileVariants and (placeId or "") or placeId,
        true
    )
    local ageRatingLabel = tbl2.ageRatingLabel

    local ref = React.useRef(nil)
    React.useEffect(function()
        ImpressionsTagUtility.AddTag(ref, tbl2.impressionsTag, tbl2.index)
        return function()
            ImpressionsTagUtility.RemoveTag(ref, tbl2.impressionsTag, tbl2.index)
        end
    end, { tbl2.impressionsTag, tbl2.index })

    local var52 = useTagAsViewportAutoplayCandidate

    local videoPlaybackContext = tbl2.videoPlaybackContext
    var52(ref, videoPlaybackContext, not FFlagLuaAppTileVideoCandidateOnly and nil)

    local var53 = nil
    if tbl2.isSponsored and tbl2.adId ~= nil then
        var53 = not tbl2.isHidden
            and {
                encryptedAdTrackingData = tbl2.adId,
                tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
                mediaType = "image"
            }
            or var53
    end

    useTagAsSponsoredAdViewabilityCandidate(ref, var53)

    if tbl2.isHidden then
        local createElement = React.createElement
        local str4 = "Frame"
        local tbl4 = {
            Size = if FFlagLuaAppSduiSponsoredTwoByOneTile then tbl2.rootSize else nil,
            LayoutOrder = tbl2.layoutOrder,
            ZIndex = tbl2.zIndex,
            BackgroundTransparency = 1,
            ref = ref
        }
        local tbl5 = {
            TwoByOneTileContainer = React.createElement("TextButton", {
                Size = tbl2.size or UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                ref = var22,
                Selectable = false,
                SelectionOrder = tbl2.SelectionOrder
            }, {
                HiddenTileContent = if FFlagLuaAppSduiSponsoredTwoByOneTile and tbl2.renderHiddenState then tbl2.renderHiddenState(var22) else React.createElement(
                    HiddenTileContent,
                    {
                        appPage = tbl2.appPage,
                        collectionId = tbl2.topicId,
                        setGameHidden = tbl2.setGameHidden,
                        universeId = universeId,
                        parentRef = var22,
                        isSponsored = isSponsored2
                    }
                )
            })
        }
        return createElement(str4, tbl4, tbl5)
    end

    local footnoteText = tbl2.footnoteText
    local bool3 = not (ageRatingLabel == nil or ageRatingLabel == "") and not (FFlagLuaAppEnableFlexibleFeatureTileVariants and bool1)
    local bool4 = not (footnoteText == nil) and footnoteText ~= ""
    local captionSmall = var8.Typography.CaptionSmall
    local color3_2 = var8.DarkMode.Content.Muted.Color3
    local var54 = normalizeFontFace(captionSmall.Font)

    local createElement = React.createElement
    local str4 = "Frame"
    local tbl4 = {
        Size = if FFlagLuaAppSduiSponsoredTwoByOneTile then tbl2.rootSize else nil,
        LayoutOrder = tbl2.layoutOrder,
        ZIndex = tbl2.zIndex,
        BackgroundTransparency = 1,
        ref = ref
    }
    local tbl5 = { TwoByOneTileContainer = 0 }
    local createElement2 = React.createElement
    local str5 = "TextButton"
    local tbl6 = {
        Size = tbl2.size or UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        ref = var22,
        SelectionOrder = tbl2.SelectionOrder,
        [React.Event.TouchLongPress] = var34,
        [React.Event.Activated] = var49,
        [React.Event.SelectionGained] = var30,
        [React.Event.SelectionLost] = var31,
        [React.Change.GuiState] = var28
    }
    local tbl7 = {
        BackgroundImage = React.createElement(
            "ImageLabel",
            {
                [React.Tag] = if FFlagLuaAppHomePageFirstImageLoadObserver then "observed-image" else nil,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Image = image,
                ScaleType = Enum.ScaleType.Crop,
                ZIndex = 0
            },
            {
                UICorner = React.createElement("UICorner", { CornerRadius = uDim })
            }
        ),
        GradientOverlayLeft = React.createElement("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(num10, 0, 1, 0),
            BackgroundColor3 = white,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ZIndex = 1
        }, {
            UICorner = React.createElement("UICorner", { CornerRadius = uDim }),
            UIGradientLeft = React.createElement("UIGradient", {
                Rotation = 0,
                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, num8), NumberSequenceKeypoint.new(1, num9) }),
                Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, black), ColorSequenceKeypoint.new(1, black) })
            })
        }),
        GradientOverlayBottom = React.createElement("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, num10, 0),
            BackgroundColor3 = white,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ZIndex = 1
        }, {
            UICorner = React.createElement("UICorner", { CornerRadius = uDim }),
            UIGradientBottom = React.createElement("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, num9), NumberSequenceKeypoint.new(1, num8) }),
                Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, black), ColorSequenceKeypoint.new(1, black) })
            })
        }),
        TileBadge = 0,
        ContentOverlay = 0,
        OverflowMenu = 0
    }

    if var19 then
        local createElement3 = React.createElement
        local str6 = "Frame"
        local tbl8 = {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            ZIndex = 2
        }

        local tbl9 = {
            Badge = React.createElement(
                GameTileThumbnailBadges,
                {
                    tileBadgesByPosition = var19,
                    padding = if FFlagLuaAppSponsoredTileBadgeContentPadding then offset else nil
                }
            )
        }
        var19 = createElement3(str6, tbl8, tbl9)
    end

    tbl7.TileBadge = var19

    local createElement3 = React.createElement
    local str6 = "Frame"
    local tbl8 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ZIndex = 3
    }

    local tbl9 = {
        UIPadding = React.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, offset),
            PaddingRight = UDim.new(0, offset),
            PaddingTop = UDim.new(0, offset2),
            PaddingBottom = UDim.new(0, offset2)
        }),
        Logo = tbl2.logoImageAssetId
            and React.createElement(Image, {
                Position = UDim2.new(1, 0, 0, 0),
                AnchorPoint = Vector2.new(1, 0),
                Image = "rbxassetid://" .. tostring(tbl2.logoImageAssetId),
                Size = UDim2.new(1, 0, yScale2, 0),
                aspectRatio = aspectRatio
            }),
        HeaderFrame = React.createElement("Frame", {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = UDim2.new(0, 0, 0.47, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundTransparency = 1
        }, {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, offset3)
                }
            ),
            Headline = React.createElement("TextLabel", {
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Text = tbl2.headline or "",
                FontFace = normalizeFontFace(var9.Font),
                TextSize = var9.FontSize,
                TextColor3 = white,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextWrapped = true
            }),
            Subtitle = React.createElement("TextLabel", {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Text = tbl2.subtitle or "",
                FontFace = normalizeFontFace(var10.Font),
                TextSize = var10.FontSize,
                TextColor3 = white,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextWrapped = true
            })
        }),
        JoinButtonContainer = 0,
        ViewGameDetailsButton = 0,
        BottomRightLabelStack = 0,
        BottomRightLabel = 0
    }

    local bool5 = not FFlagLuaAppEnableFlexibleFeatureTileVariants

    if bool5 then
        if var7.onCtaActivation == "JoinGame" then
            local createElement4 = React.createElement
            local str7 = "Frame"
            local tbl10 = {
                AutomaticSize = Enum.AutomaticSize.XY,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 0, 1, 0),
                AnchorPoint = Vector2.new(0, 1)
            }
            local tbl11 = {
                JoinButton = React.createElement(PlayButton, {
                    universeId = universeId,
                    placeId = if tbl2.placeIdOverride then tbl2.placeIdOverride else placeId,
                    referralSource = tbl2.appPage,
                    eventContext = "TwoByOneTile",
                    launchSource = "TwoByOneTile",
                    playableText = playableText,
                    hidePlayableIcon = true,
                    buttonSize = var12,
                    width = width,
                    preferSecondaryPlayButton = true,
                    onActivated = onActivated,
                    reportExperienceLaunched = reportExperienceLaunched,
                    experienceJoinData = tbl2.launchDataOverride and {
                        launchData = tbl2.launchDataOverride
                    } or nil
                })
            }
            bool5 = createElement4(str7, tbl10, tbl11)
        else
            bool5 = false
        end
    end

    tbl9.JoinButtonContainer = bool5

    if bool2 then
        local createElement4 = React.createElement
        local str7 = "TextButton"
        local tbl10 = {
            Size = UDim2.new(width.Scale, width.Offset, 0, yOffset),
            Position = UDim2.new(0, 0, 1, 0),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = color3,
            BackgroundTransparency = transparency,
            Text = playableText,
            TextColor3 = var8.LightMode.ActionOverMedia.Foreground.Color3,
            FontFace = normalizeFontFace(var13.Font),
            TextSize = var13.FontSize
        }
        local activated = React.Event.Activated

        if FFlagLuaAppEnableFlexibleFeatureTileVariants and bool1 then
            var42 = var45
        end

        tbl10[activated] = var42
        bool2 = createElement4(
            str7,
            tbl10,
            {
                UICorner = React.createElement("UICorner", { CornerRadius = UDim.new(0, var8.Radius.Medium) })
            }
        )
    end

    tbl9.ViewGameDetailsButton = bool2
    local var55

    if FFlagLuaAppSponsoredTileFootnoteText and (bool3 or bool4) then
        local createElement4 = React.createElement
        local str7 = "Frame"
        local tbl10 = {
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1 - width.Scale, -width.Offset - var8.Gap.XSmall, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, 0, 1, 0)
        }
        local tbl11 = {
            UIListLayout = React.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            MaturityLabel = 0,
            FootnoteLabel = 0
        }
        local element

        if bool3 then
            element = React.createElement("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 0, var8.Size.Size_400),
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Text = ageRatingLabel,
                TextSize = captionSmall.FontSize,
                FontFace = Font.new(var54.Family, Enum.FontWeight.Regular, var54.Style),
                TextColor3 = color3_2,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextTruncate = Enum.TextTruncate.SplitWord
            })
        else
            element = nil
        end

        tbl11.MaturityLabel = element

        tbl11.FootnoteLabel = if bool4 then React.createElement(
            SponsoredFootnoteLabel,
            {
                text = footnoteText,
                layoutOrder = 2,
                textXAlignment = Enum.TextXAlignment.Right,
                maxWidth = var8.Size.Size_2500 * 3
            }
        ) else nil
        var55 = createElement4(str7, tbl10, tbl11)
    else
        var55 = nil
    end

    tbl9.BottomRightLabelStack = var55
    local element

    if FFlagLuaAppSponsoredTileFootnoteText or FFlagLuaAppEnableFlexibleFeatureTileVariants and bool1 then
        element = nil
    else
        element = React.createElement("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 0, var11.FontSize * var11.LineHeight),
            BackgroundTransparency = 1,
            Text = ageRatingLabel,
            TextSize = var11.FontSize,
            FontFace = normalizeFontFace(var11.Font),
            TextColor3 = var8.Color.Extended.Gray.Gray_400.Color3,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextTruncate = Enum.TextTruncate.SplitWord,
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, 0, 1, 0)
        })
    end

    tbl9.BottomRightLabel = element
    tbl7.ContentOverlay = createElement3(str6, tbl8, tbl9)
    local var56

    if FFlagLuaAppSduiSponsoredTwoByOneTile and tbl2.renderOverflowMenu then
        var56 = tbl2.renderOverflowMenu({ isHovered = isHovered, isSelected = isSelected, menuKey = hoverKey, parentRef = var22 })
    else
        local createElement4 = React.createElement
        local var57 = SpanTileOverflowMenu
        local tbl10 = {
            hoverKey = hoverKey,
            parentRef = var22,
            zIndex = 4,
            universeId = universeId,
            placeId = placeId,
            adId = tbl2.adId,
            payerName = tbl2.payerName,
            sponsoredUserCohort = tbl2.sponsoredUserCohort,
            appPage = tbl2.appPage,
            topicId = tbl2.topicId,
            isSponsored = tbl2.isSponsored,
            contentType = if FFlagLuaAppEnableFlexibleFeatureTileVariants then tbl2.contentType else nil,
            setGameHidden = tbl2.setGameHidden or function() end,
            isHovered = isHovered,
            isSelected = isSelected,
            availableMenuItems = availableMenuItems
        }
        var56 = createElement4(var57, tbl10)
    end

    tbl7.OverflowMenu = var56
    tbl5.TwoByOneTileContainer = createElement2(str5, tbl6, tbl7)
    return createElement(str4, tbl4, tbl5)
end
