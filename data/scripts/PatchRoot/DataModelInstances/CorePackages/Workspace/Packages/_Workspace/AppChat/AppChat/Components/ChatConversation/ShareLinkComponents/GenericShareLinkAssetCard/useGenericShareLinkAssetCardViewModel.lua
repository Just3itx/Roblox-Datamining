-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:32:12Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local React = require(AppChatParent.React)
local useLocalization = require(AppChatParent.Localization).Hooks.useLocalization
local useAssetFetchStatus = require(AppChatParent.RoactUtils).Hooks.useAssetFetchStatus

local AppTelemetryLayer = require(AppChat.Telemetry.Layers.AppTelemetryLayer)
local AssetCardTypes = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardTypes)
local GenericShareLinkTelemetryEvents = require(script.Parent.GenericShareLinkTelemetryEvents)
local GetShareLinkV2Store = require(AppChat.Stores.GetShareLinkV2Store)
local _MessageGroupShape = require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)
local FFlagAppChatGenericShareLinkPreview = require(AppChat.Flags.FFlagAppChatGenericShareLinkPreview)

local _ShareLinkClassification = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkClassification)
local ShareLinkV2Enums = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkV2Enums)
local loadFoundationCloudAsset = require(AppChat.Utils.loadFoundationCloudAsset)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)

local function toAbsoluteUrl(url: string): string -- Luacid: Inlined by compiler; 1 call site recovered
    if string.match(url, "^%a[%w+.-]*://") then
        return url
    end
    return `https://{url}`
end

local function openInApp(str1: string)
    local linkingProtocol = require(AppChatParent.LinkingProtocol)
    local deepLinkSource = linkingProtocol.Enums.DeepLinkSource
    local default = linkingProtocol.LinkingProtocol.default

    if default:isInternalDlicEnabled() then
        local var1 = default:createInternalDlic(str1, deepLinkSource.LuaInternal)
        if var1 ~= nil and var1 ~= "" then
            default:detectDeeplinkIntent(var1)
            return
        end
    end
    default:detectURL(str1)
end

local function useGenericShareLinkAssetCardViewModel(tbl1)
    local var1 = React.useMemo(function(): Content
        local uri = loadFoundationCloudAsset("pictograms/logo")
        return Content.fromUri(uri)
    end, {})

    local var2 = useLocalization({ errorText = "Feature.Chat.Label.ContentLoadingFailed" })

    local var3 = useIsInExperience()

    local current = useTelemetry(AppTelemetryLayer.Context)
    local var5 = React.useRef(current)
    var5.current = current

    local linkId = tbl1.linkId
    local linkType = tbl1.linkType or ShareLinkV2Enums.LinkType.Unknown
    local status = if tbl1.isInvalid then tbl1.status or ShareLinkV2Enums.Status.Invalid else ShareLinkV2Enums.Status.Valid

    React.useEffect(function()
        if GetShareLinkV2Store(false).claimFirstRenderLog(linkId) then
            var5.current.emit(GenericShareLinkTelemetryEvents.Rendered, { linkType = linkType, status = status })
        end
    end, { linkId, linkType, status })

    local url = tbl1.url
    local str1 = toAbsoluteUrl(url)
    local var8, var9 = React.useState(false)

    React.useEffect(function()
        if var3 or tbl1.isInvalid then
            var9(false)
            return nil
        end

        local bool1 = false
        var9(false)

        require(AppChatParent.LinkingProtocol).LinkingProtocol.default:isURLRegistered(str1):catch(function(): boolean
            return false
        end):andThen(function(bool2: boolean)
            if not bool1 then
                var9(bool2 == true)
            end
        end)

        return function()
            bool1 = true
        end
    end, { var3, tbl1.isInvalid, str1 })

    local onActivated = React.useMemo(function(): (() -> ())?
        return if var3 or tbl1.isInvalid or not var8 then nil else function()
            var5.current.emit(GenericShareLinkTelemetryEvents.Tapped, { linkType = linkType })
            openInApp(str1)
        end
    end, {
        var3,
        tbl1.isInvalid,
        var8,
        str1,
        linkType
    })

    local preview = if FFlagAppChatGenericShareLinkPreview then tbl1.preview else nil
    local uri = if preview and preview.assetId then `rbxthumb://type=Asset&id={preview.assetId}&w={420}&h={420}` else nil
    local bool1 = false
    if FFlagAppChatGenericShareLinkPreview then
        local var11 = useAssetFetchStatus(uri)
        bool1 = var11 == Enum.AssetFetchStatus.Failure or var11 == Enum.AssetFetchStatus.TimedOut
    end

    local titleText = if preview then preview.title or preview.description else nil
    local description = if preview and preview.title then preview.description else nil

    return React.useMemo(function()
        if tbl1.isInvalid then
            return {
                status = AssetCardTypes.Status.Error,
                groupShape = tbl1.groupShape,
                errorText = var2.errorText,
                media = { aspectRatio = 2, isSelectable = false }
            }
        end

        local image = if uri and not bool1 then Content.fromUri(uri) else nil
        return {
            status = AssetCardTypes.Status.Ready,
            groupShape = tbl1.groupShape,
            mediaRef = tbl1.mediaRef,
            media = {
                image = image or var1,
                aspectRatio = if uri then 1 else 2,
                isPictogram = image == nil,
                pictogramScale = 1,
                imageScale = if image then 0.75 else nil,
                onActivated = onActivated,
                isSelectable = onActivated ~= nil
            },
            footer = {
                titleText = titleText or url,
                titleMaxLines = 2,
                subtitleText = description,
                onActivated = onActivated
            }
        }
    end, {
        tbl1.isInvalid,
        tbl1.groupShape,
        tbl1.mediaRef,
        var1,
        var2.errorText,
        url,
        onActivated,
        uri,
        bool1,
        titleText,
        description
    })
end

return useGenericShareLinkAssetCardViewModel
