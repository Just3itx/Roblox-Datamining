-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:11:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GameTile = script:FindFirstAncestor("GameTile")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local GameTileView = require(GameTile.GameTileView)
local getGameTileLayoutData = require(GameTile.getGameTileLayoutData)
local _GameTileTypes = require(GameTile.GameTileTypes)
local formatExperienceThumbnail = require(GameTile.formatExperienceThumbnail)
local GameStats = require(GameTile.Footer.GameStats)
local GameTileConstants = require(GameTile.GameTileConstants)
local GameTileViewConfig = require(GameTile.GameTileViewConfig)
local CreatorNameMetadata = require(GameTile.Footer.CreatorNameMetadata)
local AppExperienceActionRow = require(GameTile.AppExperienceActionRow)
local useIsHoveredTile = require(GameTile.useIsHoveredTile)
local GridTileTextFooter = require(GameTile.Footer.GridTileTextFooter)
local ItemLayoutDataParsingUtils = require(GameTile.ItemLayoutDataParsingUtils)
local HoverTileCoordinator = require(GameTile.HoverTileCoordinator)
local getTileBadgeByPositionConfigFromEntry = require(GameTile.getTileBadgeByPositionConfigFromEntry)

local GameTileParent = GameTile.Parent
local GameCollectionItemTypes = require(GameTileParent.DiscoveryTypes).GameCollectionItemTypes
local React = require(GameTileParent.React)
local RoactUtils = require(GameTileParent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local GameInfosReducer = require(GameTileParent.GameInfosRodux).GameInfosReducer
local GameHydrationReact = require(GameTileParent.GameHydrationReact)
local ApiFetchGameDetails = require(GameTileParent.GameDetailRodux).GameDetails.ApiFetchGameDetails
local RoactNetworking = require(GameTileParent.RoactServiceTags).RoactNetworking
local useRoactService = require(GameTileParent.RobloxAppHooks).useRoactService
local ImpressionsTagUtility = require(GameTileParent.Impressions).ImpressionsTagUtility
local useTokens = require(GameTileParent.Foundation).Hooks.useTokens
local useDesignTokens = require(GameTileParent.Style).useDesignTokens
local IsVRAppBuild = require(GameTileParent.AppCommonLib).IsVRAppBuild
local sponsoredGamesRecordClick = require(GameTileParent.DiscoveryAnalytics).Requests.sponsoredGamesRecordClick
local useTagAsViewportAutoplayCandidate = require(GameTileParent.VideoUtils).useTagAsViewportAutoplayCandidate

local GameTileThumbnailBadges = require(GameTile.Overlays.GameTileThumbnailBadges)
local FFlagLuaAppTileVideoCandidateOnly = require(GameTileParent.SharedFlags).FFlagLuaAppTileVideoCandidateOnly
local FFlagLuaAppHomeThumbnailPrefetch = require(GameTileParent.SharedFlags).FFlagLuaAppHomeThumbnailPrefetch
local resolveGameTileThumbnailUri = if FFlagLuaAppHomeThumbnailPrefetch then require(GameTile.resolveGameTileThumbnailUri) else nil

return function(tbl1)
    local var1 = useDesignTokens()
    local var2 = useTokens()

    local universeId = tbl1.entry.universeId

    local game = useSelector(function(arg1)
        return arg1.Personalization[GameInfosReducer.key][universeId]
    end)

    local var4 = GameHydrationReact.useGameInfo(universeId)
    local var5 = GameHydrationReact.useGameVotes(universeId)
    local var6 = useSelector(function(arg1)
        return arg1.GameDetails[universeId]
    end)

    local var7 = useRoactService(RoactNetworking)
    local var8 = useDispatch()
    React.useEffect(function()
        if var6 then
            return
        end

        var8(ApiFetchGameDetails.Fetch(var7, { universeId }))
    end, {
        var6,
        universeId,
        var7,
        var8
    })
    local gameTileLayoutData = getGameTileLayoutData(game, tbl1.topicId)

    local gameTileLayoutType = tbl1.gameTileLayoutType or "Narrow"
    local bool1 = gameTileLayoutType == "Wide" or gameTileLayoutType == "Event"

    local iconUrl = GameHydrationReact.useLargeGameIcon(universeId) or ""
    local var10

    if FFlagLuaAppHomeThumbnailPrefetch then
        var10 = resolveGameTileThumbnailUri({
            iconUrl = iconUrl,
            universeId = universeId,
            placeId = tbl1.entry.placeId,
            useGridTile = bool1,
            isEmphasized = true,
            perEntryWideAssetId = tbl1.entry.primaryWideImageAssetId,
            game = game,
            topicId = tbl1.topicId
        })
    else
        local var11 = (if tbl1.entry.primaryWideImageAssetId then tbl1.entry.primaryWideImageAssetId else ItemLayoutDataParsingUtils.getWideImageAssetId(gameTileLayoutData))
            or game and game.primaryWideAssetId
            or nil
        var10 = formatExperienceThumbnail(var11, tbl1.entry.placeId, true)
        if not bool1 then
            var10 = iconUrl
        end
    end
    local imageAspectRatio = GameTileViewConfig.getImageAspectRatio(gameTileLayoutType)

    local title = gameTileLayoutData and gameTileLayoutData.title or var4 and var4.name or ""

    local bool2 = not not (not IsVRAppBuild() and tbl1.useHoverTile and tbl1.impressionsTag ~= nil)
    local forwardRef = React.useRef(nil)
    local str1 = `{tbl1.impressionsTag or ""}_{tbl1.index}_{gameTileLayoutType}`
    local isHovered = useIsHoveredTile(forwardRef, str1, bool2)

    local var14 = React.useCallback(function()
        if isHovered then
            HoverTileCoordinator.default:reset()
        end

        local tbl2 = {
            source = tbl1.source,
            index = tbl1.index,
            referralSource = tbl1.referralSource,
            onPeekViewClosed = tbl1.onPeekViewClosed,
            experienceJoinData = {
                tileType = tbl1.entry.tileType or GameCollectionItemTypes.GameCollectionItemType.EmphasisTile,
                nativeAdData = tbl1.entry.adId
            }
        }

        tbl1.navigateToGameDetails(universeId, tbl2)

        tbl1.reportGameDetailOpened(tbl1.index, universeId)

        if tbl1.entry.isSponsored then
            sponsoredGamesRecordClick(var7, tbl1.entry.adId)
        end
    end, {
        universeId,
        tbl1.source,
        tbl1.onPeekViewClosed,
        tbl1.entry.isSponsored,
        tbl1.entry.adId,
        tbl1.reportGameDetailOpened,
        var7,
        tbl1.navigateToGameDetails,
        tbl1.referralSource,
        tbl1.index,
        isHovered
    })

    local showDescription = tbl1.showDescription or false

    local upVotes = var5 and var5.upVotes or 0
    local downVotes = var5 and var5.downVotes or 0

    local hasVerifiedBadge = var6 and var6.creator and var6.creator.hasVerifiedBadge
    local description = var6 and var6.description or ""
    local licenseDescription = if var6 then var6.licenseDescription or nil else nil
    local localizedFiatPrice = if var6 then var6.localizedFiatPrice or nil else nil
    local text = licenseDescription or localizedFiatPrice

    local hideGameStats = tbl1.hideGameStats or showDescription or text ~= nil

    local name = var4 and var4.creator and var4.creator.name
    local var3 = name ~= "" and name or var6 and var6.creator and var6.creator.name

    local linesOfText = if text then 2 else 3

    local numLinesForMetadata = React.useMemo(function(): number
        local num2 = 0

        if var3 and var3 ~= "" then
            num2 += 1
        end
        if showDescription then
            num2 += linesOfText
        end
        if not hideGameStats then
            num2 += 1
        end
        if text then
            num2 += 1
        end

        return num2
    end, {
        var3,
        showDescription,
        hideGameStats,
        text,
        linesOfText
    })

    local isContained = tbl1.isContained or false

    local playButtonHeight = GameTileViewConfig.getElementSizes(var1, tbl1.textSizeOffset, 1, var2, true, numLinesForMetadata).playButtonHeight

    local reportExperienceLaunched = React.useCallback(function(...)
        if isHovered then
            HoverTileCoordinator.default:reset()
        end

        if tbl1.reportExperienceLaunched then
            tbl1.reportExperienceLaunched(...)
        end
    end, { isHovered, tbl1.reportExperienceLaunched })

    local var20 = React.useMemo(function()
        return React.createElement(AppExperienceActionRow, {
            universeId = universeId,
            referralSource = tbl1.referralSource,
            launchSource = "FeaturedSearchTile",
            reportExperienceLaunched = reportExperienceLaunched,
            openGameDetails = var14,
            entry = tbl1.entry,
            launchExperienceEventContext = tbl1.launchExperienceEventContext,
            showButtonText = imageAspectRatio > 1,
            horizontalPadding = 0,
            verticalPadding = 0,
            height = playButtonHeight,
            index = tbl1.index,
            isUnifiedGameTileEnabled = true
        })
    end, {
        universeId,
        tbl1.referralSource,
        reportExperienceLaunched,
        var14,
        tbl1.entry,
        tbl1.launchExperienceEventContext,
        playButtonHeight,
        tbl1.index,
        imageAspectRatio
    })

    local footerMetadata = React.useMemo(function()
        local createElement = React.createElement
        local fragment = React.Fragment
        local tbl2 = {}
        local tbl3 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder
                }
            ),
            ExtraMetadata = if text then React.createElement(
                GridTileTextFooter,
                { text = text, LayoutOrder = 1, useLargerFont = true, isUnifiedGameTile = true }
            ) else nil,
            CreatorName = React.createElement(CreatorNameMetadata, { name = var3, hasVerifiedBadge = hasVerifiedBadge, LayoutOrder = 2 }),
            GameStats = React.createElement(GameStats, {
                stats = {
                    totalUpVotes = upVotes,
                    totalDownVotes = downVotes,
                    playerCount = if tbl1.playerCountStyle == GameTileConstants.PlayerCountStyleValues.Footer then tbl1.entry.playerCount else nil
                },
                isGridTile = bool1,
                hideGameStats = hideGameStats,
                gameTileLayoutType = gameTileLayoutType,
                LayoutOrder = 3,
                useLargerFont = true,
                isUnifiedGameTile = true
            }),
            Description = if showDescription then React.createElement(GridTileTextFooter, {
                text = description,
                LayoutOrder = 4,
                linesOfText = linesOfText,
                useLargerFont = true,
                isUnifiedGameTile = true,
                TextYAlignment = Enum.TextYAlignment.Top,
                ClipsDescendants = true,
                TextWrapped = true
            }) else nil
        }
        return createElement(fragment, tbl2, tbl3)
    end, {
        var3,
        upVotes,
        downVotes,
        tbl1.playerCountStyle,
        tbl1.entry.playerCount,
        bool1,
        hideGameStats,
        gameTileLayoutType,
        showDescription,
        description,
        text,
        hasVerifiedBadge,
        linesOfText
    })

    local var22, var23 = React.useState(Vector2.new(0, 0))

    local var24 = React.useMemo(function()
        local tileHeight = GameTileViewConfig.getTileHeight(
            var1,
            var22.X,
            gameTileLayoutType,
            isContained,
            false,
            false,
            tbl1.textSizeOffset,
            nil,
            1,
            numLinesForMetadata,
            var2,
            true
        )

        return var22.Y - tileHeight
    end, {
        var1,
        var22,
        gameTileLayoutType,
        isContained,
        tbl1.textSizeOffset,
        1,
        numLinesForMetadata,
        var2
    })

    local ref = React.useRef(nil)
    React.useEffect(function()
        ImpressionsTagUtility.AddTag(ref, tbl1.impressionsTag, tbl1.index)
        return function()
            ImpressionsTagUtility.RemoveTag(ref, tbl1.impressionsTag, tbl1.index)
        end
    end, { tbl1.impressionsTag, tbl1.index })

    local var26 = useTagAsViewportAutoplayCandidate

    local videoPlaybackContext = tbl1.videoPlaybackContext
    var26(ref, videoPlaybackContext, not FFlagLuaAppTileVideoCandidateOnly and nil)

    local tileBadgesByPosition = getTileBadgeByPositionConfigFromEntry(tbl1.entry)
    local thumbnailOverlay = if tileBadgesByPosition then React.createElement(GameTileThumbnailBadges, { tileBadgesByPosition = tileBadgesByPosition }) else nil
    local createElement = React.createElement
    local str2 = "Frame"
    local tbl2 = {
        BackgroundTransparency = 1,
        LayoutOrder = tbl1.layoutOrder,
        ZIndex = -tbl1.index
    }
    local tbl3 = { EmphasisTileContainer = 0 }
    local createElement2 = React.createElement
    local str3 = "Frame"
    local tbl4 = {
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0),
        Size = tbl1.size,
        BackgroundTransparency = 1,
        ref = ref
    }

    tbl4[React.Change.AbsoluteSize] = function(arg1)
        var23(arg1.AbsoluteSize)
    end
    local tbl5 = { GameTileView = 0 }
    local createElement3 = React.createElement
    local var27 = GameTileView
    local tbl6 = {
        forwardRef = forwardRef,
        SelectionOrder = tbl1.SelectionOrder,
        isDisabled = tbl1.isDisabled,
        onActivated = var14,
        onSelectionGained = tbl1.onSelectionGained,
        onSelectionLost = tbl1.onSelectionLost,
        image = var10,
        title = title,
        numLinesForTitle = 1,
        numLinesForMetadata = numLinesForMetadata,
        isHovered = isHovered,
        footerMetadata = footerMetadata,
        isUnifiedGameTile = true,
        imageAspectRatio = imageAspectRatio,
        isContained = isContained,
        extraFooterContent = 0,
        extraFooterSpace = 0,
        hidePlayButton = true,
        reducedMotion = 0,
        thumbnailOverlay = 0
    }

    if showDescription then
        var20 = nil
    end

    tbl6.extraFooterContent = var20
    if showDescription then
        var24 = nil
    end

    tbl6.extraFooterSpace = var24

    tbl6.reducedMotion = UserGameSettings.ReducedMotion
    tbl6.thumbnailOverlay = thumbnailOverlay
    tbl5.GameTileView = createElement3(var27, tbl6)
    tbl3.EmphasisTileContainer = createElement2(str3, tbl4, tbl5)
    return createElement(str2, tbl2, tbl3)
end
