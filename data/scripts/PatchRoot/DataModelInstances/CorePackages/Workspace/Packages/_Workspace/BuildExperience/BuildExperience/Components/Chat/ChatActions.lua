-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:41Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local _ModelPickerTypes = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceSingleLineComposer = require(BuildExperience.Flags.FFlagBuildExperienceSingleLineComposer)
local FFlagBuildEnableFTUXChips = require(BuildExperience.Flags.FFlagBuildEnableFTUXChips)
local FFlagBuildExperienceFTUXChipSendGuidance = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local isImageAttachmentSupported = require(BuildExperience.utils.isImageAttachmentSupported)

local Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)

local createGalleryCaptureSource = require(BuildExperienceParent.Moments.createGalleryCaptureSource)

local _chatTypes = require(BuildExperience.Chat.chatTypes)
local ChatCaptureGalleryContainer = require(script.Parent.ChatCaptureGallery.ChatCaptureGalleryContainer)
local ChatComposer = require(script.Parent.ChatComposer)
local ChatImagePreviewList = require(script.Parent.ChatImagePreviewList)
local PromptChipGroup = require(script.Parent.PromptChipGroup)
local ChatResourceAttachmentList = require(script.Parent.ChatResourceAttachmentList)

local View = Foundation.View
local FoundationText = Foundation.Text

local function ChatActions(tbl1)
    local images = tbl1.images or {}
    local attachments = tbl1.resourceAttachments or {}
    local promptChips = tbl1.promptChips or {}
    local bool1 = #images > 0
    local bool2 = #attachments > 0
    local var3 = FFlagBuildEnableFTUXChips and (#promptChips > 0 or tbl1.isPromptChipsLoading == true)
    local var4 = FFlagBuildExperienceFTUXChipSendGuidance and var3 and tbl1.ftuxGuidanceText ~= nil
    local layoutOrder = bool2 and (if bool1 then 3 else 2) or (if bool1 then 2 else 1)
    local var5, var6 = React.useState("unmounted")
    local var7 = React.useRef(nil)
    local var8 = React.useRef(false)
    local isAttachmentSupported = not (tbl1.allowImageAttachments == false) and isImageAttachmentSupported()

    local function setCapturedImages(tbl2)
        if tbl1.onImagesChanged == nil then
            return
        end
        local tbl3 = {}
        for _, capture in tbl2 do
            local var10 = nil
            for _, value2 in images do
                if value2.capture == capture then
                    var10 = value2
                    break
                end
            end

            table.insert(tbl3, var10 or { capture = capture })
        end
        tbl1.onImagesChanged(tbl3)
    end

    local function openCaptureGallery()
        var8.current = true
        var7.current = createGalleryCaptureSource(nil, nil, { Enum.CaptureType.Screenshot })
        var6("open")
    end

    local function requestCloseCaptureGallery() -- Luacid: Inlined by compiler; 1 call site recovered
        var6("closing")
    end

    local function confirmCaptureGallery(tbl2)
        setCapturedImages(tbl2)
        requestCloseCaptureGallery()
    end

    local function handleCaptureGalleryClosed()
        var6("unmounted")
    end

    local function removeImage(num2: number)
        if tbl1.onImagesChanged == nil then
            return
        end
        local var10 = table.clone(images)
        table.remove(var10, num2)
        tbl1.onImagesChanged(var10)
    end

    local initialCaptures = {}
    for _, value in images do
        if value.capture ~= nil then
            table.insert(initialCaptures, value.capture)
        end
    end

    local createElement = React.createElement
    local var10 = View
    local tbl3 = {
        LayoutOrder = tbl1.LayoutOrder,
        tag = "col gap-small size-full-0 auto-y"
    }
    local tbl4 = {
        ResourceAttachments = if bool2 then React.createElement(ChatResourceAttachmentList, {
            LayoutOrder = 1,
            attachments = attachments,
            onRemove = tbl1.onRemoveResourceAttachment,
            onActivateAttachment = tbl1.onActivateResourceAttachment,
            testId = "ChatActions.ResourceAttachments"
        }) else nil,
        Images = if bool1 then React.createElement(ChatImagePreviewList, {
            LayoutOrder = if bool2 then 2 else 1,
            images = images,
            onRemove = removeImage,
            onRetry = tbl1.onRetryImage,
            testId = "ChatActions.Images"
        }) else nil,
        Composer = 0,
        PromptChips = 0,
        FtuxGuidance = 0,
        Gallery = 0
    }

    local createElement2 = React.createElement
    local var11 = ChatComposer
    local tbl5 = {
        LayoutOrder = layoutOrder,
        modelPicker = if FFlagBuildExperienceModelPicker then tbl1.modelPicker else nil,
        text = tbl1.composerText,
        composerErrorText = tbl1.composerErrorText,
        onChanged = tbl1.onComposerChanged,
        placeholder = tbl1.placeholder,
        textBoxRef = tbl1.textBoxRef,
        isAssistantResponding = tbl1.isAssistantResponding,
        canStopAssistantResponse = tbl1.canStopAssistantResponse,
        canSendWhileResponding = tbl1.canSendWhileResponding,
        allowsTypingWhileResponding = tbl1.allowsTypingWhileResponding,
        images = images,
        isSendBlocked = tbl1.isSendBlocked,
        isFtuxSendGated = if FFlagBuildExperienceFTUXChipSendGuidance then tbl1.isFtuxSendGated else nil,
        isReadOnly = tbl1.isReadOnly,
        tracksExternalText = tbl1.tracksExternalText,
        isAttachmentSupported = isAttachmentSupported,
        onOpenCaptureGallery = 0,
        onSend = 0,
        onStop = 0,
        maxLines = 0,
        isSingleLine = 0,
        composerDebug = 0
    }

    if not isAttachmentSupported then
        openCaptureGallery = nil
    end

    tbl5.onOpenCaptureGallery = openCaptureGallery
    tbl5.onSend = tbl1.onSend
    tbl5.onStop = tbl1.onStop
    tbl5.maxLines = tbl1.maxLines
    tbl5.isSingleLine = if FFlagBuildExperienceSingleLineComposer then tbl1.isSingleLine else nil
    tbl5.composerDebug = tbl1.composerDebug
    tbl4.Composer = createElement2(var11, tbl5)
    local element = if var3 then React.createElement(PromptChipGroup, {
        LayoutOrder = layoutOrder + (if var4 then 2 else 1),
        promptChips = promptChips,
        isLoading = tbl1.isPromptChipsLoading,
        onActivated = tbl1.onPromptChipActivated,
        onExhausted = if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then tbl1.onPromptChipExhausted else nil
    }) else nil
    tbl4.PromptChips = element

    tbl4.FtuxGuidance = if var4 then React.createElement(FoundationText, {
        LayoutOrder = layoutOrder + 1,
        Text = tbl1.ftuxGuidanceText,
        tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted"
    }) else nil

    tbl4.Gallery = if var5 == "unmounted" or var7 == nil or var7.current == nil then nil else React.createElement(
        ChatCaptureGalleryContainer,
        {
            captureSource = var7.current,
            initialCaptures = initialCaptures,
            isOpen = var5 == "open",
            maxSelections = 2,
            onClose = handleCaptureGalleryClosed,
            onConfirm = confirmCaptureGallery,
            shouldProgressivelyLoad = var8.current
        }
    )
    return createElement(var10, tbl3, tbl4)
end

return ChatActions
