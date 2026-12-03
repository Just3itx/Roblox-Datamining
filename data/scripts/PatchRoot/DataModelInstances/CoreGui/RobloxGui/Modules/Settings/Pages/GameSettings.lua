-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:12:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local SoundService = game:GetService("SoundService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local var1 = UserSettings()
local GameSettings = var1.GameSettings
local VideoCaptureService = game:GetService("VideoCaptureService")
local UserGameSettings = var1:GetService("UserGameSettings")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local TextChatService = game:GetService("TextChatService")
local SafetyService = game:GetService("SafetyService")
local ExperienceStateCaptureService = if game:GetEngineFeature("CaptureModeEnabled") then game:GetService("ExperienceStateCaptureService") else nil

local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled

local LocalizationService = game:GetService("LocalizationService")
local var2 = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(LocalizationService.RobloxLocaleId)

local getCamMicPermissions = require(RobloxGui.Modules.Settings.getCamMicPermissions)
local isCamEnabledForUserAndPlace = require(RobloxGui.Modules.Settings.isCamEnabledForUserAndPlace)
local renderSettingsHeader = require(RobloxGui.Modules.Settings.Components.renderSettingsHeader)
local renderSettingsDivider = require(RobloxGui.Modules.Settings.Components.renderSettingsDivider)

local renderMoreSettingsBanner = if require(RobloxGui.Modules.Settings.Flags.FFlagEnablePioneerIGMSettingsBanner)
    and require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch() then require(RobloxGui.Modules.Settings.Components.renderMoreSettingsBanner) else nil

local AccountSectionInitializer = if require(RobloxGui.Modules.Settings.Flags.isPioneerIGMAccountSectionEnabled)() then require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.AccountSectionInitializer) else nil

local default = require(CorePackages.Workspace.Packages.PermissionsProtocol).PermissionsProtocol.default
local isVoiceFocused = require(CorePackages.Workspace.Packages.CrossExperience).Utils.isVoiceFocused
local observeIsVoiceFocused = require(CorePackages.Workspace.Packages.CrossExperience).Utils.observeIsVoiceFocused

local cameraDevicePermissionGrantedSignal = require(CoreGui.RobloxGui.Modules.Settings.cameraDevicePermissionGrantedSignal)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty = SharedFlags.GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local GetFFlagSelfViewCameraSettings = SharedFlags.GetFFlagSelfViewCameraSettings
local GetFFlagAlwaysShowVRToggle = require(RobloxGui.Modules.Flags.GetFFlagAlwaysShowVRToggle)

local GetFIntDebounceDisconnectButtonDelay = require(RobloxGui.Modules.Flags.GetFIntDebounceDisconnectButtonDelay)
local GetFIntDebounceAIRephraseSettingDelay = require(RobloxGui.Modules.Flags.GetFIntDebounceAIRephraseSettingDelay)
local GetFIntDebounceChatSummariesSettingDelay = require(RobloxGui.Modules.Flags.GetFIntDebounceChatSummariesSettingDelay)
local TouchEnabled = UserInputService.TouchEnabled
local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice = SharedFlags.GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local FFlagIEMTabFocusNav = SharedFlags.FFlagIEMTabFocusNav
local bool1 = game:DefineFastFlag("ShowAntiHarassmentSettings", false)
local GetFFlagEnablePlayerNamesEnabledSetting = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnablePlayerNamesEnabledSetting)
local FFlagUpdatePeopleNamesSettingCopy = require(RobloxGui.Modules.Settings.Flags.FFlagUpdatePeopleNamesSettingCopy)
local FFlagBadgeVisibilitySettingEnabled = SharedFlags.FFlagBadgeVisibilitySettingEnabled
local bool2 = game:DefineFastFlag("HideVoiceChatSelectorForFae_AEGIS2", false)
local bool3 = game:DefineFastFlag("CenterShiftLockOverride", true)
local bool4 = game:DefineFastFlag("VoiceChatSelectorReconnectFocus2_AEGIS2", false)
local bool5 = game:DefineFastFlag("MicroProfilerReadOnlyInformationLabel", false)
local FFlagEnableModerateChatRemoteEvent = SharedFlags.FFlagEnableModerateChatRemoteEvent
local bool6 = game:DefineFastFlag("VoiceSelectorAvailableAfterFae", false)
local bool7 = game:DefineFastFlag("InGameGraphicsFollowsSavedQuality", false)
local bool8 = game:DefineFastFlag("DifferentiateVoiceSelectorSystemAndUser", false)
local bool9 = game:DefineFastFlag("DeferProgrammaticChange", false)
local FFlagRenameVolumeToMainVolume = require(RobloxGui.Modules.Flags.FFlagRenameVolumeToMainVolume)
local FFlagAIRephraseSettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAIRephraseSettingEnabled
local FFlagChatSummariesSettingEnabled = SharedFlags.FFlagChatSummariesSettingEnabled

local var3 = SharedFlags.FFlagExpChatDictationVoiceTypingModeSetting
    and (SharedFlags.FFlagExpChatDictation or SharedFlags.FFlagExpChatContinuousDictation)
local FFlagVoiceRewarmTelemetry = SharedFlags.FFlagVoiceRewarmTelemetry
local bool10 = game:DefineFastFlag("DebounceVoiceSelectorIndexChange", false)
local bool11 = game:DefineFastFlag("VoiceSelectorIgnoreFailedStateDisconnect", false)
local FFlagAddFromUserToIndexChanged = require(RobloxGui.Modules.Settings.Flags.FFlagAddFromUserToIndexChanged)
local var4 = game:DefineFastFlag("VoiceConnectSelectorUserIntent", false) and FFlagAddFromUserToIndexChanged

local bool12 = game:DefineFastFlag("VoiceConnectSelectorDebounce", false)

local FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider = require(RobloxGui.Modules.Settings.Flags.FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider)

local FFlagFriendsCallingCallVolumeSlider = require(RobloxGui.Modules.Settings.Flags.FFlagFriendsCallingCallVolumeSlider)
local FriendsCallingService = nil
local GetFriendsCallingStore = nil
if FFlagFriendsCallingCallVolumeSlider then
    FriendsCallingService = game:GetService("FriendsCallingService")
    GetFriendsCallingStore = require(CorePackages.Workspace.Packages.FriendsCalling.GetFriendsCallingStore)
end

local bool13 = game:DefineFastFlag("VoiceVolumeControlsFixSliderVisibilityOnEligibleGames", false)

local bool14 = game:DefineFastFlag("VoiceVolumeControlsDisableInteractionWhenNoMasterVolume", false)

local var5 = require(CorePackages.Workspace.Packages.VoiceChatCore).Flags.GetFFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry()

local FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast = require(RobloxGui.Modules.VoiceChat.Flags.FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast)

local bool15 = game:DefineFastFlag("VoiceVolumeControlsSuppressInExperienceUiForPartyVoice", false)

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local default2 = require(CorePackages.Workspace.Packages.CrossExperienceVoice).IXPManager.default
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial

local GameSettingsConstants = require(RobloxGui.Modules.Settings.Resources.GameSettingsConstants)

local hasPartyVoiceVolume = default2 and default2.getHasPartyVoiceVolume()

local Constants = require(
    RobloxGui:WaitForChild("Modules"):WaitForChild("InGameMenu"):WaitForChild("Resources"):WaitForChild("Constants")
)

local tbl1 = {
    ["Enum.SavedQualitySetting.Automatic"] = 0,
    ["Enum.SavedQualitySetting.QualityLevel1"] = 1,
    ["Enum.SavedQualitySetting.QualityLevel2"] = 2,
    ["Enum.SavedQualitySetting.QualityLevel3"] = 3,
    ["Enum.SavedQualitySetting.QualityLevel4"] = 4,
    ["Enum.SavedQualitySetting.QualityLevel5"] = 5,
    ["Enum.SavedQualitySetting.QualityLevel6"] = 6,
    ["Enum.SavedQualitySetting.QualityLevel7"] = 7,
    ["Enum.SavedQualitySetting.QualityLevel8"] = 8,
    ["Enum.SavedQualitySetting.QualityLevel9"] = 9,
    ["Enum.SavedQualitySetting.QualityLevel10"] = 10
}

local function voiceChatVolumeToSlider(voiceChatVolume: number): number -- Luacid: Inlined by compiler; 4 call sites recovered
    return math.floor(voiceChatVolume * 5 + 0.5)
end

local function voiceChatVolumeFromSlider(num1: number): number -- Luacid: Inlined by compiler; 1 call site recovered
    return num1 / 5
end

local tbl2 = {
    DevComputerMovementMode = true,
    DevComputerCameraMode = true,
    DevEnableMouseLock = true
}

local tbl3 = { DevTouchMovementMode = true, DevTouchCameraMode = true }

local tbl4 = { DEFAULT_FOLLOW = "Default (Follow)", DEFAULT_CLASSIC = "Default (Classic)" }

local tbl5 = { Input = "Input", Output = "Output" }

local tbl6 = {
    DEFAULT_THUMBSTICK = "Default (Dynamic Thumbstick)",
    DEFAULT_KEYBOARD = "Default (Keyboard)",
    TAP_TO_MOVE = "Tap to Move",
    CLICK_TO_MOVE = "Click to Move"
}

local var6 = RobloxTranslator:FormatByKey("Feature.SettingsHub.TouchMovementMode.ClassicThumbstick")

local var7 = RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.Unavailable")
local var8 = RobloxTranslator:FormatByKey("CoreScripts.Feedback.EntryPoint.ButtonText")

local tbl7 = { On = 1, Off = 2 }

local function getDefaultCameraMode(): string -- Luacid: unused: defined but never referenced
    return if UserInputService.PreferredInput == Enum.PreferredInput.Touch then "Default (Follow)" else "Default (Classic)"
end

local function getDefaultMovementMode() -- Luacid: unused: defined but never referenced
    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        return RobloxTranslator:FormatByKey(Constants.MovementModeDynamicThumbstickKey)
    end
    return "Default (Keyboard)"
end

local function getDefaultSelectToMove(): string -- Luacid: unused: defined but never referenced
    return if UserInputService.PreferredInput == Enum.PreferredInput.Touch then "Tap to Move" else "Click to Move"
end

local tbl8 = { Disconnected = 1, Connected = 2 }

local SETTINGS_MENU_LAYOUT_ORDER = GameSettingsConstants.SETTINGS_MENU_LAYOUT_ORDER

local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper

local GetFFlagChatTranslationSettingEnabled = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationSettingEnabled)
local GetFStringChatTranslationLayerName = require(RobloxGui.Modules.Flags.GetFStringChatTranslationLayerName)
local GetFFlagChatTranslationHoldoutEnabled = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationHoldoutEnabled)
local GetFFlagChatTranslationWaitForIXP = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationWaitForIXP)
local GetFFlagChatTranslationForceSetting = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationForceSetting)
local GetFFlagChatTranslationNewDefaults = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationNewDefaults)

local engineFeature = game:GetEngineFeature("TextChatServiceSettingsSaved")
local ChatTranslationOptionsWithChatLanguageSwitcherInitializer = require(
    RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.ChatTranslationOptionsWithChatLanguageSwitcherInitializer
)

local engineFeature2 = game:GetEngineFeature("GameBasicSettingsFramerateCap")
local engineFeature3 = game:GetEngineFeature("RUUserScalePreferenceAPI")
local FFlagUIScaleEngineOptions = SharedFlags.FFlagUIScaleEngineOptions
local UIScaleOptions = require(CorePackages.Workspace.Packages.Responsive).UIScaleOptions

local bool16 = game:DefineFastFlag("FramerateCapIOSOptions", false)

local Utility = require(RobloxGui.Modules.Settings.Utility)

local CoreUtility = require(RobloxGui.Modules.CoreUtility)

local PlayerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)
local GetHasGuiHidingPermission = require(RobloxGui.Modules.Common.GetHasGuiHidingPermission)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local Cryo = require(CorePackages.Packages.Cryo)
local GfxReset = require(script.Parent.Parent.GfxReset)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local ThrottleFunctionCall = require(CoreGui.RobloxGui.Modules.Settings.Pages.ShareGame.ThrottleFunctionCall)
local debounce = require(RobloxGui.Modules.Chrome.ChromeShared.Utility.debounce)
local SavedQualityFollower = require(RobloxGui.Modules.Settings.Pages.SavedQualityFollower)
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local Signals = require(CorePackages.Packages.Signals)
local Migration = BuilderIcons.Migration

RobloxGui:WaitForChild("Modules"):WaitForChild("TenFootInterface")
RobloxGui:WaitForChild("Modules"):WaitForChild("Settings"):WaitForChild("SettingsHub")
local isEnabled = require(RobloxGui.Modules.TenFootInterface):IsEnabled()

local LocalPlayer = Players.LocalPlayer
local platform = UserInputService:GetPlatform()
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)
local default3 = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

local VoiceVolumeControlsEligibility = require(CorePackages.Workspace.Packages.VoiceChatCore).VoiceVolumeControlsEligibility
local default4 = require(CorePackages.Workspace.Packages.CrossExperienceVoice).CrossExperienceVoiceManager.default

local getAppFeaturePolicies = require(CorePackages.Workspace.Packages.UniversalAppPolicy).getAppFeaturePolicies

local var9 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Video.SystemDefault")
local var10 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Video.VideoCamera")

local var11 = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)
game:DefineFastInt("RomarkStartWithGraphicQualityLevel", -1)
local fastInt = game:GetFastInt("RomarkStartWithGraphicQualityLevel")

local bool17 = not CachedPolicyService:IsSubjectToChinaPolicies()

local bool18 = platform == Enum.Platform.Windows or platform == Enum.Platform.OSX or platform == Enum.Platform.UWP
local bool19 = platform == Enum.Platform.IOS or platform == Enum.Platform.Android
if isInExperienceUIVREnabled then
    if not (bool19 or bool18) then
        bool17 = isSpatial() and bool17
    end
elseif not bool19 then
    bool17 = bool18 and bool17
end

local GetFIntVoiceChatDeviceChangeDebounceDelay = require(RobloxGui.Modules.Flags.GetFIntVoiceChatDeviceChangeDebounceDelay)
local GetFFlagVoiceChatUILogging = require(RobloxGui.Modules.Flags.GetFFlagVoiceChatUILogging)
local Constants2 = require(RobloxGui.Modules.VoiceChat.Constants)
local GetFFlagEnableUniveralVoiceToasts = require(RobloxGui.Modules.Flags.GetFFlagEnableUniveralVoiceToasts)

local GetFFlagEnableExplicitSettingsChangeAnalytics = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableExplicitSettingsChangeAnalytics)

local GetFFlagFixCyclicFullscreenIndexEvent = require(RobloxGui.Modules.Settings.Flags.GetFFlagFixCyclicFullscreenIndexEvent)
local bool20 = game:DefineFastFlag("DisableFeedbackSoothsayerCheck", false)
local bool21 = game:DefineFastFlag("UserShowGuiHideToggles", false)
local bool22 = game:DefineFastFlag("UserFreecamGuiDestabilization", false)

local bool23 = game:DefineFastFlag("FixDeveloperConsoleButtonSizeAndPositioning", false)
local bool24 = game:DefineFastFlag("EnableTFFeedbackModeEntryCheck", false)

local bool25 = game:DefineFastFlag("FeedbackEntryPointButtonSizeAdjustment2", false)

local bool26 = game:DefineFastFlag("FeedbackEntryPointImprovedStrictnessCheck", false)
local GetFFlagEnableLocalesForExperienceLanguageSwitcher = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableLocalesForExperienceLanguageSwitcher)
local GetFFlagLazyInitiateExperienceLanguageSwitcher = require(RobloxGui.Modules.Settings.Flags.GetFFlagLazyInitiateExperienceLanguageSwitcher)
local ExperienceLanguageSwitcherInitializer = require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.ExperienceLanguageSwitcherInitializer)

local PlayerChoiceTranslationSettingInitializer = require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.PlayerChoiceTranslationSettingInitializer)

local bool27 = game:DefineFastFlag("UpdateVisibilitySettingsCopy", false)
local bool28 = game:DefineFastFlag("ExpChatDebounceRephraseIndexSelection", false)
local bool29 = game:DefineFastFlag("EraseFPSFromDefaultSetting", false)

local function reportSettingsChangeForAnalytics(name, arg2, arg3, arg4)
    if not GetFFlagEnableExplicitSettingsChangeAnalytics() or arg2 == arg3 or arg2 == nil or arg3 == nil then
        return
    end

    local additionalArgs = {
        universe_id = 0,
        name = 0,
        old_value = 0,
        new_value = 0,
        has_touch = 0,
        has_mouse = 0,
        has_gamepad = 0
    }
    local gameId = game.GameId
    additionalArgs.universe_id = tostring(gameId)
    additionalArgs.name = name
    additionalArgs.old_value = tostring(arg2)
    additionalArgs.new_value = tostring(arg3)
    additionalArgs.has_touch = UserInputService.TouchEnabled
    additionalArgs.has_mouse = UserInputService.MouseEnabled
    additionalArgs.has_gamepad = UserInputService.GamepadEnabled

    if arg4 then
        additionalArgs = Cryo.Dictionary.join(additionalArgs, arg4)
    end

    RbxAnalyticsService:SetRBXEventStream(
        Constants.AnalyticsTargetName,
        Constants.AnalyticsInGameMenuName,
        Constants.AnalyticsExplicitSettingsChangeName,
        additionalArgs
    )
end

local function reportSettingsForAnalytics()
    local additionalArgs = ({})
    local bool30 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
    if bool30 then
        additionalArgs.camera_mode_touch = tostring(GameSettings.TouchCameraMovementMode)
    else
        additionalArgs.camera_mode_desktop = tostring(GameSettings.ComputerCameraMovementMode)
    end

    if bool30 then
        additionalArgs.movement_mode_touch = tostring(GameSettings.TouchMovementMode)
    else
        additionalArgs.movement_mode_desktop = tostring(GameSettings.ComputerMovementMode)
    end

    if UserInputService.MouseEnabled then
        additionalArgs.shift_lock_enabled = tostring(GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch)
    end

    if UserInputService.GamepadEnabled and GameSettings.IsUsingGamepadCameraSensitivity then
        local gamepadCameraSensitivity = GameSettings.GamepadCameraSensitivity
        additionalArgs.camera_sensitivity_gamepad = tostring(tonumber(string.format("%.2f", gamepadCameraSensitivity)))
    end
    if UserInputService.MouseEnabled then
        local mouseSensitivityFirstPersonX = GameSettings.MouseSensitivityFirstPerson.X
        additionalArgs.camera_sensitivity_mouse = tostring(tonumber(string.format("%.2f", mouseSensitivityFirstPersonX)))
    end

    additionalArgs.camera_y_inverted = tostring(GameSettings.CameraYInverted)
    additionalArgs.show_performance_stats = tostring(GameSettings.PerformanceStatsVisible)
    additionalArgs.volume = tostring(math.floor(GameSettings.MasterVolume * 10 + 0.5))
    if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
        additionalArgs.voice_chat_volume = tostring((voiceChatVolumeToSlider(GameSettings.VoiceChatVolume)))
    end
    additionalArgs.gfx_quality_level = tostring(settings().Rendering.QualityLevel)
    if engineFeature2 then
        additionalArgs.framerate_cap = tostring(GameSettings.FramerateCap)
    end

    additionalArgs.fullscreen_enabled = tostring(GameSettings:InFullScreen())
    additionalArgs.microprofiler_enabled = tostring(GameSettings.OnScreenProfilerEnabled)
    additionalArgs.microprofiler_webserver_enabled = tostring(GameSettings.MicroProfilerWebServerEnabled)

    additionalArgs.reduced_motion = tostring(GameSettings.ReducedMotion)
    additionalArgs.preferred_transparency = tostring(GameSettings.PreferredTransparency)
    additionalArgs.preferred_text_size = tostring(GameSettings.PreferredTextSize)
    additionalArgs.ui_navigation_key_bind_enabled = tostring(GameSettings.UiNavigationKeyBindEnabled)

    additionalArgs.universeid = tostring(game.GameId)
    if GetFFlagEnablePlayerNamesEnabledSetting() then
        additionalArgs.player_names_enabled = tostring(GameSettings.PlayerNamesEnabled)
    end
    RbxAnalyticsService:SetRBXEventStream(
        Constants.AnalyticsTargetName,
        Constants.AnalyticsInGameMenuName,
        Constants.AnalyticsSettingsChangeName,
        additionalArgs
    )
end

game:DefineFastInt("V1MenuLanguageSelectionFeaturePerMillageRollout", 0)
game:DefineFastString("V1MenuLanguageSelectionFeatureForcedUserIds", "")
local bool30 = game:DefineFastFlag("IGMEnableGFXReset", false)

local function getLastValueChangerFrame(arg1)
    local layoutOrder = nil
    local valueChangerFrame = nil
    for _, row in pairs(arg1:GetRows()) do
        local selectionFrame = row.SelectionFrame

        if not layoutOrder or layoutOrder <= selectionFrame.LayoutOrder then
            layoutOrder = selectionFrame.LayoutOrder
            valueChangerFrame = arg1:getValueChangerFrame(row.ValueChanger)
        end
    end

    return valueChangerFrame
end

local function getFirstValueChangerFrame(arg1)
    if not FFlagIEMTabFocusNav then
        return
    end

    local layoutOrder = nil
    local valueChangerFrame = nil
    for _, row in pairs(arg1:GetRows()) do
        local selectionFrame = row.SelectionFrame

        if not layoutOrder or selectionFrame.LayoutOrder < layoutOrder then
            layoutOrder = selectionFrame.LayoutOrder
            valueChangerFrame = arg1:getValueChangerFrame(row.ValueChanger)
        end
    end

    return valueChangerFrame
end

local function Initialize()
    if bool30 then
        GfxReset.RunGfxReset()
    end

    local var12 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()
    if GetFFlagLazyInitiateExperienceLanguageSwitcher() then
        var12.LanguageSwitcherInitialized = false
    end

    local bool31 = false
    local tbl9 = {}
    local function onVRSettingsReady() -- Luacid: Inlined by compiler; 3 call sites recovered
        local vrEnabled = VRService.VREnabled
        for k, _ in pairs(tbl9) do
            k.Visible = not vrEnabled
        end
    end

    local function onVREnabled() -- Luacid: Inlined by compiler; 1 call site recovered
        if VRService.VREnabled and bool31 then
            onVRSettingsReady()
        end
    end

    VRService:GetPropertyChangedSignal("VREnabled"):connect(onVREnabled)
    onVREnabled()

    local function createGraphicsOptions()
        local num1 = if GameSettings:InFullScreen() then 1 else 2

        local var13 = var12
        local var14 = var12
        local var15 = var12
        local fullscreenFrame, fullscreenLabel, fullscreenEnabler = Utility:AddNewRow(var12, "Fullscreen", "Selector", { "On", "Off" }, num1)
        var13.FullscreenFrame = fullscreenFrame
        var14.FullscreenLabel = fullscreenLabel
        var15.FullscreenEnabler = fullscreenEnabler

        var12.FullscreenFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FullScreenFrame

        tbl9[var12.FullscreenFrame] = true

        var12.FullscreenEnabler.IndexChanged:connect(function(arg1)
            local var19 = GameSettings:InFullScreen()
            if arg1 == 1 then
                if not GameSettings:InFullScreen() then
                    GuiService:ToggleFullscreen()
                    if not GetFFlagFixCyclicFullscreenIndexEvent() or var12.FullscreenEnabler.GetSelectedIndex() ~= 1 then
                        var12.FullscreenEnabler:SetSelectionIndex(1)
                    end
                end
            elseif arg1 == 2 and GameSettings:InFullScreen() then
                GuiService:ToggleFullscreen()
                if not GetFFlagFixCyclicFullscreenIndexEvent() or var12.FullscreenEnabler.GetSelectedIndex() ~= 2 then
                    var12.FullscreenEnabler:SetSelectionIndex(2)
                end
            end

            spawn(function()
                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    reportSettingsChangeForAnalytics("fullscreen_enabled", var19, GameSettings:InFullScreen())
                end
                reportSettingsForAnalytics()
            end)
        end)

        GameSettings.FullscreenChanged:connect(function(isFullscreen: boolean)
            if isFullscreen then
                if var12.FullscreenEnabler:GetSelectedIndex() ~= 1 then
                    var12.FullscreenEnabler:SetSelectionIndex(1)
                end
            elseif var12.FullscreenEnabler:GetSelectedIndex() ~= 2 then
                var12.FullscreenEnabler:SetSelectionIndex(2)
            end

            RbxAnalyticsService:SetRBXEventStream(
                Constants.AnalyticsTargetName,
                Constants.AnalyticsInGameMenuName,
                Constants.AnalyticsFullscreenModeName,
                { enabled = isFullscreen }
            )
        end)

        local num2 = if GameSettings.SavedQualityLevel == Enum.SavedQualitySetting.Automatic then 1 else 2

        local var19 = var12
        local var20 = var12
        local var21 = var12
        local graphicsEnablerFrame, graphicsEnablerLabel, graphicsQualityEnabler = Utility:AddNewRow(var12, "Graphics Mode", "Selector", { "Automatic", "Manual" }, num2)
        var19.GraphicsEnablerFrame = graphicsEnablerFrame
        var20.GraphicsEnablerLabel = graphicsEnablerLabel
        var21.GraphicsQualityEnabler = graphicsQualityEnabler

        var12.GraphicsEnablerFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.GraphicsEnablerFrame

        local var25 = var12
        local var26 = var12
        local var27 = var12
        local graphicsQualityFrame, graphicsQualityLabel, graphicsQualitySlider = Utility:AddNewRow(var12, "Graphics Quality", "Slider", 10, 1)
        var25.GraphicsQualityFrame = graphicsQualityFrame
        var26.GraphicsQualityLabel = graphicsQualityLabel
        var27.GraphicsQualitySlider = graphicsQualitySlider

        var12.GraphicsQualityFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.GraphicsQualityFrame
        var12.GraphicsQualitySlider:SetMinStep(1)

        if engineFeature2 and not VRService.VREnabled then
            local framerateCaps = Constants.FramerateCaps
            if bool16 and platform == Enum.Platform.IOS then
                framerateCaps = Constants.FramerateCapsIOS
            end

            local var31 = table.clone(framerateCaps)
            local tbl10 = { if bool29 then RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.Default") else RobloxTranslator:FormatByKey(
                    "Feature.SettingsHub.GameSettings.FramerateCapDefaultEntry",
                    {
                        Frames = GameSettings:GetDefaultFramerateCap()
                    }
                ) }

            for _, frames in var31 do
                table.insert(
                    tbl10,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.FramerateEntry", { Frames = frames })
                )
            end

            table.insert(var31, 1, -1)

            task.defer(function()
                local var32 = var12
                local var33 = var12
                local var34 = var12
                local framerateCapFrame, framerateCapLabel, framerateCapMode = Utility:AddNewRow(
                    var12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MaximumFramerate"),
                    "DropDown",
                    tbl10,
                    if bool16 then table.find(var31, GameSettings.FramerateCap) or 1 else table.find(var31, GameSettings.FramerateCap),
                    nil,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MaximumFramerate.Description")
                )
                var32.FramerateCapFrame = framerateCapFrame
                var33.FramerateCapLabel = framerateCapLabel
                var34.FramerateCapMode = framerateCapMode

                var12.FramerateCapFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FramerateCap

                var12.FramerateCapMode.IndexChanged:Connect(function(arg1)
                    local framerateCap = GameSettings.FramerateCap
                    GameSettings.FramerateCap = var31[arg1]

                    if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                        reportSettingsChangeForAnalytics("framerate_cap", framerateCap, GameSettings.FramerateCap)
                    end

                    reportSettingsForAnalytics()
                end)
            end)
        end

        settings().Rendering.EnableFRM = true
        local savedQualityFollower = if bool7 then SavedQualityFollower.new(var12.GraphicsQualityEnabler, var12.GraphicsQualitySlider) else nil

        function SetGraphicsQuality(savedQualityLevel, arg2)
            if bool7 and savedQualityFollower:isShowing() then
                return
            end
            if bool30 then
                local var31, qualityLevel = GfxReset.TemporaryOverride(savedQualityLevel)
                if var31 then
                    settings().Rendering.QualityLevel = qualityLevel
                    return
                end
            end

            local var31 = savedQualityLevel / 10
            local num3 = math.floor((settings().Rendering:GetMaxQualityLevel() - 1) * var31)
            if num3 == 20 then
                num3 = 21
            elseif savedQualityLevel == 1 then
                num3 = 1
            elseif savedQualityLevel < 1 and not arg2 then
                savedQualityLevel = 1
                num3 = 1
            elseif settings().Rendering:GetMaxQualityLevel() < num3 then
                num3 = settings().Rendering:GetMaxQualityLevel() - 1
            end

            GameSettings.SavedQualityLevel = savedQualityLevel
            settings().Rendering.QualityLevel = num3
        end

        local function setGraphicsToAuto() -- Luacid: Inlined by compiler; 3 call sites recovered
            var12.GraphicsQualitySlider:SetZIndex(1)
            var12.GraphicsQualityLabel.ZIndex = 1
            var12.GraphicsQualitySlider:SetInteractable(false)

            SetGraphicsQuality(Enum.QualityLevel.Automatic.Value, true)
        end

        local function setGraphicsToManual(arg1)
            var12.GraphicsQualitySlider:SetZIndex(2)
            var12.GraphicsQualityLabel.ZIndex = 2
            var12.GraphicsQualitySlider:SetInteractable(true)

            if var12.GraphicsQualitySlider:GetValue() == arg1 then
                SetGraphicsQuality(arg1)
                return
            end
            var12.GraphicsQualitySlider:SetValue(arg1)
        end

        local bool32 = false
        var12.GraphicsQualitySlider.ValueChanged:connect(function(arg1)
            SetGraphicsQuality(arg1)
            if bool32 == true and not (bool7 and savedQualityFollower:isShowing()) then
                reportSettingsForAnalytics()
            end
            bool32 = true
        end)

        var12.GraphicsQualityEnabler.IndexChanged:connect(function(arg1)
            local tbl10 = {
                Automatic = { Name = "Automatic", Value = 1 },
                Manual = { Name = "Manual", Value = 2 }
            }
            local automaticName = tbl10.Automatic.Name
            local manualName = tbl10.Manual.Name
            if arg1 == tbl10.Automatic.Value then
                automaticName = tbl10.Manual.Name
                manualName = tbl10.Automatic.Name
                setGraphicsToAuto()
            elseif arg1 == tbl10.Manual.Value then
                setGraphicsToManual(var12.GraphicsQualitySlider:GetValue())
            end
            if not (bool7 and savedQualityFollower:isShowing()) then
                reportSettingsForAnalytics()
                reportSettingsChangeForAnalytics("gfx_mode", automaticName, manualName)
            end
        end)

        game.GraphicsQualityChangeRequest:Connect(function(betterQuality: boolean)
            if GameSettings.SavedQualityLevel ~= Enum.SavedQualitySetting.Automatic then
                local value = var12.GraphicsQualitySlider:GetValue()
                local var31 = if betterQuality then value + 1 else value - 1
                var12.GraphicsQualitySlider:SetValue(var31)
            end
        end)

        if fastInt >= 0 then
            if fastInt == 0 then
                var12.GraphicsQualityEnabler:SetSelectionIndex(1)
                setGraphicsToAuto()
            else
                var12.GraphicsQualityEnabler:SetSelectionIndex(2)
                setGraphicsToManual(fastInt)
            end
        elseif GameSettings.SavedQualityLevel == Enum.SavedQualitySetting.Automatic then
            var12.GraphicsQualitySlider:SetValue(5)
            setGraphicsToAuto()
        else
            local str1 = tostring(GameSettings.SavedQualityLevel)
            local var31 = if tbl1[str1] then tbl1[str1] else 10

            SetGraphicsQuality(var31)
            spawn(function()
                var12.GraphicsQualitySlider:SetValue(var31)
            end)
        end

        if bool7 then
            GameSettings:GetPropertyChangedSignal("SavedQualityLevel"):Connect(function()
                savedQualityFollower:show(GameSettings.SavedQualityLevel)
            end)
        end
    end

    local function createReducedMotionOptions()
        local num1 = if GameSettings.ReducedMotion then 1 else 2

        local var13 = RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.ReducedMotion")
        local var14 = RobloxTranslator:FormatByKey("Feature.Accessibility.Description.ReducedMotion")
        local var15 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local var16 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

        local var17 = var12
        local var18 = var12
        local var19 = var12
        local reducedMotionFrame, reducedMotionLabel, reducedMotionMode = Utility:AddNewRow(var12, var13, "Selector", { var15, var16 }, num1, nil, var14)
        var17.ReducedMotionFrame = reducedMotionFrame
        var18.ReducedMotionLabel = reducedMotionLabel
        var19.ReducedMotionMode = reducedMotionMode

        var12.ReducedMotionFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ReducedMotionFrame

        var12.ReducedMotionMode.IndexChanged:connect(function(arg1)
            local reducedMotion = GameSettings.ReducedMotion
            GameSettings.ReducedMotion = arg1 == 1

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("reduced_motion", reducedMotion, GameSettings.ReducedMotion)
            end
            reportSettingsForAnalytics()
        end)
    end

    local function createPlayerNamesEnabledOptions()
        local var13 = if bool27 then RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PeoplesNames") elseif FFlagUpdatePeopleNamesSettingCopy then RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PeopleNames") else RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PlayerNames")
        local var14 = if FFlagUpdatePeopleNamesSettingCopy then RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.PeopleNames.Description") else nil

        local function GetPlayerNamesEnabledStartIndex(): number -- Luacid: unused: defined but never referenced
            return if GameSettings.PlayerNamesEnabled then 1 else 2
        end

        local num1 = if GameSettings.PlayerNamesEnabled then tbl7.On else tbl7.Off
        local var15 = if bool27 then RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Show") else RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local var16 = if bool27 then RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Hide") else RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")
        local var17 = var12
        local var18 = var12
        local var19 = var12
        local playerNamesEnabledFrame, playerNamesEnabledLabel, playerNamesEnabledMode = Utility:AddNewRow(var12, var13, "Selector", { var15, var16 }, num1, nil, var14)
        var17.PlayerNamesEnabledFrame = playerNamesEnabledFrame
        var18.playerNamesEnabledLabel = playerNamesEnabledLabel
        var19.playerNamesEnabledMode = playerNamesEnabledMode

        var12.PlayerNamesEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PlayerNamesEnabledFrame

        var12.playerNamesEnabledMode.IndexChanged:connect(function(arg1)
            local playerNamesEnabled = GameSettings.PlayerNamesEnabled
            GameSettings.PlayerNamesEnabled = arg1 == 1

            reportSettingsChangeForAnalytics("player_names_enabled", playerNamesEnabled, GameSettings.PlayerNamesEnabled)
            reportSettingsForAnalytics()
        end)
    end

    local function createPreferredTransparencyOptions()
        local num1 = 10 - math.clamp(math.floor(GameSettings.PreferredTransparency * 10 + 0.5), 0, 10)

        local var13 = RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.PreferredTransparency")

        local var14 = RobloxTranslator:FormatByKey("Feature.Accessibility.Description.PreferredTransparency")

        local var15 = RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTransparency.Transparent")

        local var16 = RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTransparency.Opaque")

        local var17 = var12
        local var18 = var12
        local var19 = var12
        local preferredTransparencyFrame, preferredTransparencyLabel, preferredTransparencySlider = Utility:AddNewRow(var12, var13, "Slider", 10, num1, nil, var14, var15, var16)
        var17.PreferredTransparencyFrame = preferredTransparencyFrame
        var18.PreferredTransparencyLabel = preferredTransparencyLabel
        var19.PreferredTransparencySlider = preferredTransparencySlider

        var12.PreferredTransparencyFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PreferredTransparencyFrame

        var12.PreferredTransparencySlider.ValueChanged:connect(function(arg1)
            arg1 = (10 - math.clamp(math.floor(arg1), 0, 10)) / 10
            local preferredTransparency = GameSettings.PreferredTransparency
            GameSettings.PreferredTransparency = arg1

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("preferred_transparency", preferredTransparency, GameSettings.PreferredTransparency)
            end
            reportSettingsForAnalytics()
        end)
    end

    local function createPreferredTextSizeOptions()
        local enumItems = Enum.PreferredTextSize:GetEnumItems()
        local var13 = GameSettings.PreferredTextSize.Value - 1

        local var14 = RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.PreferredTextSize")

        local var15 = RobloxTranslator:FormatByKey("Feature.Accessibility.Description.PreferredTextSize")

        local var16 = RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTextSize.Default")

        local var17 = RobloxTranslator:FormatByKey("Feature.Accessibility.PreferredTextSize.Largest")

        local var18 = var12
        local var19 = var12
        local var20 = var12
        local preferredTextSizeFrame, preferredTextSizeLabel, preferredTextSizeSlider = Utility:AddNewRow(var12, var14, "Slider", 3, var13, nil, var15, var16, var17)
        var18.PreferredTextSizeFrame = preferredTextSizeFrame
        var19.PreferredTextSizeLabel = preferredTextSizeLabel
        var20.PreferredTextSizeSlider = preferredTextSizeSlider

        var12.PreferredTextSizeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PreferredTextSizeFrame

        var12.PreferredTextSizeSlider.ValueChanged:connect(function(arg1)
            local preferredTextSize = GameSettings.PreferredTextSize
            GameSettings.PreferredTextSize = enumItems[arg1 + 1]
            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("preferred_text_size", preferredTextSize, GameSettings.PreferredTextSize)
            end
            reportSettingsForAnalytics()
        end)
    end

    local var13 = nil
    local var14 = nil

    local function createUIScaleOptionsImpl()
        local autoUiScaleHundredths = GuiService:GetAutoUIScaleHundredths()
        local rawScreenScale = GuiService:GetRawScreenScale()
        local currentCamera = workspace.CurrentCamera
        if not currentCamera then
            return
        end
        local num1 = currentCamera.ViewportSize.Y * rawScreenScale * GuiService:GetEffectiveUIScaleHundredths() / 100

        local num2 = math.ceil(100 / rawScreenScale / 25) * 25
        local num3 = math.floor(num1 / (540 * rawScreenScale) * 4) / 4 * 100
        local num4 = math.round((num3 - num2) / 25)

        if num4 <= 0 then
            var13 = nil
            var14 = nil
            if var12.UIScaleModeFrame then
                var12.UIScaleModeFrame:Destroy()
                var12.UIScaleModeFrame = nil
            end
            if var12.UIScaleFrame then
                var12.UIScaleFrame:Destroy()
                var12.UIScaleFrame = nil
            end

            return
        end

        if var12.UIScaleModeFrame and num2 == var13 and num3 == var14 then
            return
        end

        var13 = num2
        var14 = num3

        if var12.UIScaleModeFrame then
            var12.UIScaleModeFrame:Destroy()
            var12.UIScaleModeFrame = nil
        end
        if var12.UIScaleFrame then
            var12.UIScaleFrame:Destroy()
            var12.UIScaleFrame = nil
        end

        local function indexToHundredths(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
            return num2 + arg1 * 25
        end

        local function hundredthsToIndex(arg1): number -- Luacid: Inlined by compiler; 2 call sites recovered
            return math.clamp(math.round((arg1 - num2) / 25), 0, num4)
        end

        local uiScaleMultiplierHundredths = UserGameSettings.UIScaleMultiplierHundredths
        local bool32 = uiScaleMultiplierHundredths ~= 0

        local num5 = if bool32 then hundredthsToIndex(uiScaleMultiplierHundredths) else 0

        local var15 = var12
        local var16 = var12
        local var17 = var12
        local uiScaleModeFrame, uiScaleModeLabel, uiScaleModeSelector = Utility:AddNewRow(
            var12,
            var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleMode"),
            "Selector",
            { var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeAuto"), var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeManual") },
            if bool32 then 2 else 1
        )
        var15.UIScaleModeFrame = uiScaleModeFrame
        var16.UIScaleModeLabel = uiScaleModeLabel
        var17.UIScaleModeSelector = uiScaleModeSelector

        var12.UIScaleModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UIScaleModeFrame

        local var21 = var12
        local var22 = var12
        local var23 = var12
        local uiScaleFrame, uiScaleLabel, uiScaleSlider = Utility:AddNewRow(
            var12,
            var2:Format("CoreScripts.InGameMenu.GameSettings.UIScale"),
            "Slider",
            num4,
            num5,
            nil,
            nil,
            var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleSmallest"),
            var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleLargest")
        )
        var21.UIScaleFrame = uiScaleFrame
        var22.UIScaleLabel = uiScaleLabel
        var23.UIScaleSlider = uiScaleSlider

        var12.UIScaleFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UIScaleFrame
        var12.UIScaleFrame.Visible = bool32

        var12.UIScaleModeSelector.IndexChanged:connect(function(arg1)
            local bool33 = arg1 == 2
            var12.UIScaleFrame.Visible = bool33
            if bool33 then
                local multiplierHundredths = math.clamp(math.round(autoUiScaleHundredths / 25) * 25, num2, (indexToHundredths(num4)))
                var12.UIScaleSlider:SetValue((hundredthsToIndex(multiplierHundredths)))
                GuiService:SetUIScaleMultiplier(multiplierHundredths)
                reportSettingsChangeForAnalytics("ui_scale_mode", "auto", "manual")
            else
                GuiService:SetUIScaleMultiplier(0)
                reportSettingsChangeForAnalytics("ui_scale_mode", "manual", "auto")
            end
            reportSettingsForAnalytics()
        end)

        var12.UIScaleSlider.ValueChanged:connect(function(arg1)
            local uiScaleMultiplierHundredths2 = UserGameSettings.UIScaleMultiplierHundredths
            local multiplierHundredths = indexToHundredths(arg1)
            GuiService:SetUIScaleMultiplier(multiplierHundredths)
            reportSettingsChangeForAnalytics("ui_scale_value", uiScaleMultiplierHundredths2, multiplierHundredths)
            reportSettingsForAnalytics()
        end)
    end

    local function createUIScaleOptions() -- Luacid: Inlined by compiler; 3 call sites recovered
        local success, result = pcall(createUIScaleOptionsImpl)
        if not success then
            warn("createUIScaleOptions failed: " .. tostring(result))
        end
    end

    local var15 = nil
    local bool32 = false

    local function getUIScaleModeIndex(arg1): number -- Luacid: Inlined by compiler; 2 call sites recovered
        return if arg1.savedHundredths == 0 then 1 else 2
    end

    local function refreshUIScaleRows()
        local var16 = UIScaleOptions.get(GuiService)

        if not var12.UIScaleModeFrame or not var16 or var15 and UIScaleOptions.equal(var16, var15) then
            return
        end

        var15 = var16
        local uIScaleModeIndex = getUIScaleModeIndex(var16)
        local selectedIndex = var16.selectedIndex
        bool32 = true
        var12.UIScaleFrame.Visible = uIScaleModeIndex == 2
        if var12.UIScaleModeSelector:GetSelectedIndex() ~= uIScaleModeIndex then
            var12.UIScaleModeSelector:SetSelectionIndex(uIScaleModeIndex)
        end
        var12.UIScaleSlider:SetEnabledSteps(var16.enabled)
        var12.UIScaleSlider:SetValue(selectedIndex)
        bool32 = false
    end

    local function onUIScaleModeChanged(arg1)
        if bool32 or arg1 ~= var12.UIScaleModeSelector:GetSelectedIndex() then
            return
        end
        local bool33 = arg1 == 2
        local var16 = UIScaleOptions.get(GuiService)
        local multiplierHundredths = if var16 then UIScaleOptions.valueForMode(var16, bool33) else nil

        if multiplierHundredths == nil then
            return
        end
        GuiService:SetUIScaleMultiplier(multiplierHundredths)
        reportSettingsChangeForAnalytics(
            "ui_scale_mode",
            if bool33 then "auto" else "manual",
            if bool33 then "manual" else "auto"
        )
        refreshUIScaleRows()
    end

    local function onUIScaleSliderChanged(arg1)
        if bool32 then
            return
        end
        local var16 = UIScaleOptions.get(GuiService)
        if not var16 then
            return
        end
        local multiplierHundredths = UIScaleOptions.valueFromSlider(arg1, var12.UIScaleSlider:GetValue(), var15, var16)

        if multiplierHundredths then
            GuiService:SetUIScaleMultiplier(multiplierHundredths)
            reportSettingsChangeForAnalytics("ui_scale_value", var16.savedHundredths, multiplierHundredths)
        end

        refreshUIScaleRows()
    end

    local function createUIScaleRows()
        local var16 = UIScaleOptions.get(GuiService)
        if not var16 then
            return
        end
        local var17 = var12
        local var18 = var12
        local var19 = var12
        local uiScaleModeFrame, uiScaleModeLabel, uiScaleModeSelector = Utility:AddNewRow(
            var12,
            var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleMode"),
            "Selector",
            { var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeAuto"), var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeManual") },
            getUIScaleModeIndex(var16),
            nil,
            var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeDescription")
        )
        var17.UIScaleModeFrame = uiScaleModeFrame
        var18.UIScaleModeLabel = uiScaleModeLabel
        var19.UIScaleModeSelector = uiScaleModeSelector

        var12.UIScaleModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UIScaleEngineModeFrame
        local var23 = var12
        local var24 = var12
        local var25 = var12
        local uiScaleFrame, uiScaleLabel, uiScaleSlider = Utility:AddNewRow(
            var12,
            var2:Format("CoreScripts.InGameMenu.GameSettings.UIScale"),
            "Slider",
            #var16.values,
            var16.selectedIndex,
            nil,
            var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleDescription"),
            var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleSmallest"),
            var2:Format("CoreScripts.InGameMenu.GameSettings.UIScaleLargest")
        )
        var23.UIScaleFrame = uiScaleFrame
        var24.UIScaleLabel = uiScaleLabel
        var25.UIScaleSlider = uiScaleSlider

        var12.UIScaleFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UIScaleEngineFrame
        var12.UIScaleSlider:SetMinStep(1)

        var12.UIScaleModeSelector.IndexChanged:Connect(onUIScaleModeChanged)
        var12.UIScaleSlider.ValueChanged:connect(onUIScaleSliderChanged)

        refreshUIScaleRows()
    end

    local function createUiNavigationKeyBindOptions()
        local tbl10 = { On = 1, Off = 2 }

        local num1 = if GameSettings.UiNavigationKeyBindEnabled then 1 else 2

        local var16 = RobloxTranslator:FormatByKey("Feature.Accessibility.Heading.UiNavigationKeyBind")

        local var17 = RobloxTranslator:FormatByKey(
            "Feature.Accessibility.Description.UiNavigationKeyBind",
            {
                uiNavigationKey = UserInputService:GetStringForKeyCode(Enum.KeyCode.BackSlash)
            }
        )
        local var18 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local var19 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

        local var20 = var12
        local var21 = var12
        local var22 = var12
        local uiNavigationKeyBindEnabledFrame, uiNavigationKeyBindEnabledLabel, uiNavigationKeyBindEnabledMode = Utility:AddNewRow(var12, var16, "Selector", { var18, var19 }, num1, nil, var17)
        var20.UiNavigationKeyBindEnabledFrame = uiNavigationKeyBindEnabledFrame
        var21.UiNavigationKeyBindEnabledLabel = uiNavigationKeyBindEnabledLabel
        var22.UiNavigationKeyBindEnabledMode = uiNavigationKeyBindEnabledMode

        var12.UiNavigationKeyBindEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UiNavigationKeyBindEnabledFrame

        var12.UiNavigationKeyBindEnabledMode.IndexChanged:connect(function(arg1)
            local uiNavigationKeyBindEnabled = GameSettings.UiNavigationKeyBindEnabled
            GameSettings.UiNavigationKeyBindEnabled = arg1 == 1

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics(
                    "ui_navigation_key_bind_enabled",
                    uiNavigationKeyBindEnabled,
                    GameSettings.UiNavigationKeyBindEnabled
                )
            end
            reportSettingsForAnalytics()
        end)
        local function updateUiNavigationKeyBindVisibility() -- Luacid: unused: defined but never referenced
            local keyboardEnabled = UserInputService.KeyboardEnabled
            if not var12.UiNavigationKeyBindEnabledFrame then
                return
            end

            var12.UiNavigationKeyBindEnabledFrame.Visible = keyboardEnabled
            if keyboardEnabled then
                var12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(if GameSettings.UiNavigationKeyBindEnabled then 1 else 2)
                return
            end
            var12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(2)
            GameSettings.UiNavigationKeyBindEnabled = false
        end

        local keyboardEnabled = UserInputService.KeyboardEnabled
        if var12.UiNavigationKeyBindEnabledFrame then
            var12.UiNavigationKeyBindEnabledFrame.Visible = keyboardEnabled
            if keyboardEnabled then
                var12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(
                    if GameSettings.UiNavigationKeyBindEnabled then tbl10.On or tbl10.Off else tbl10.Off
                )
            else
                var12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(tbl10.Off)
                GameSettings.UiNavigationKeyBindEnabled = false
            end
        end

        UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(function()
            local keyboardEnabled2 = UserInputService.KeyboardEnabled
            if not var12.UiNavigationKeyBindEnabledFrame then
                return
            end

            var12.UiNavigationKeyBindEnabledFrame.Visible = keyboardEnabled2
            if keyboardEnabled2 then
                var12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(
                    GameSettings.UiNavigationKeyBindEnabled and tbl10.On or tbl10.Off
                )
                return
            end
            var12.UiNavigationKeyBindEnabledMode:SetSelectionIndex(tbl10.Off)
            GameSettings.UiNavigationKeyBindEnabled = false
        end)
    end

    local function createPerformanceStatsOptions()
        local var16 = var12
        local var17 = var12
        local var18 = var12
        var12.PerformanceStatsFrame = nil
        var16.PerformanceStatsLabel = nil
        var17.PerformanceStatsMode = nil
        var18.PerformanceStatsOverrideText = nil

        function GetDesiredPerformanceStatsIndex(): number
            return if GameSettings.PerformanceStatsVisible then 1 else 2
        end

        local desiredPerformanceStatsIndex = GetDesiredPerformanceStatsIndex()

        local var19 = var12
        local var20 = var12
        local var21 = var12
        local performanceStatsFrame, performanceStatsLabel, performanceStatsMode = Utility:AddNewRow(var12, "Performance Stats", "Selector", { "On", "Off" }, desiredPerformanceStatsIndex)
        var19.PerformanceStatsFrame = performanceStatsFrame
        var20.PerformanceStatsLabel = performanceStatsLabel
        var21.PerformanceStatsMode = performanceStatsMode

        var12.PerformanceStatsFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PerformanceStatsFrame

        local var25 = var12
        var25.PerformanceStatsOverrideText = Create("TextLabel")({
            Name = "PerformanceStatsLabel",
            Text = "Set by Developer",
            TextColor3 = Color3.new(1, 1, 1),
            Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
            FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
            BackgroundTransparency = 1,
            Size = if bool3 then UDim2.new(0.6, 0, 1, 0) else UDim2.new(0, 200, 1, 0),
            Position = if bool3 then UDim2.new(1, 0, 0.5, 0) else UDim2.new(1, -350, 0, 0),
            AnchorPoint = if bool3 then Vector2.new(1, 0.5) else nil,
            Visible = false,
            ZIndex = 2,
            Parent = var12.PerformanceStatsFrame
        })

        var12.PerformanceStatsMode.IndexChanged:connect(function(arg1)
            local performanceStatsVisible = if GetFFlagEnableExplicitSettingsChangeAnalytics() then GameSettings.PerformanceStatsVisible else nil

            if arg1 == 1 then
                GameSettings.PerformanceStatsVisible = true
            else
                GameSettings.PerformanceStatsVisible = false
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics(
                    "show_performance_stats",
                    performanceStatsVisible,
                    GameSettings.PerformanceStatsVisible
                )
            end
            reportSettingsForAnalytics()
        end)

        GameSettings.PerformanceStatsVisibleChanged:connect(function()
            local desiredPerformanceStatsIndex2 = GetDesiredPerformanceStatsIndex()
            if desiredPerformanceStatsIndex2 ~= var12.PerformanceStatsMode.CurrentIndex then
                var12.PerformanceStatsMode:SetSelectionIndex(desiredPerformanceStatsIndex2)
            end
        end)
    end

    local function createWebServerInformationRow()
        local var16 = var12
        local var17 = var12
        local var18 = var12
        local informationFrame, informationLabel, informationTextBox = Utility:AddNewRow(var12, "MicroProfiler Information", "TextBox", nil, nil, 5, nil, nil, nil, not bool5 and nil)
        var16.InformationFrame = informationFrame
        var17.InformationLabel = informationLabel
        var18.InformationTextBox = informationTextBox

        var12.InformationFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.InformationFrame

        var12.InformationFrame.Position = UDim2.new(0.5, 0, 0.5, 0)

        if TouchEnabled then
            var12.InformationText = Create("TextLabel")({
                Name = "InformationLabel",
                Text = "Information Loading",
                Font = Theme.font(Enum.Font.SourceSans),
                FontSize = Theme.fontSize(Enum.FontSize.Size18),
                BackgroundTransparency = 1,
                Size = UDim2.new(0, 800, 1, 0),
                Position = UDim2.new(0, 5, 0, 0),
                Visible = true,
                ZIndex = 2,
                Parent = var12.InformationFrame
            })
        else
            var12.InformationText = Create("TextLabel")({
                Name = "InformationLabel",
                Text = "Information Loading",
                Font = Theme.font(Enum.Font.SourceSans),
                FontSize = Theme.fontSize(Enum.FontSize.Size14),
                BackgroundTransparency = 1,
                Size = UDim2.new(0, 800, 1, 0),
                Position = UDim2.new(1, -650, 0, 20),
                Visible = true,
                ZIndex = 2,
                Parent = var12.InformationFrame
            })
        end

        return var12.InformationFrame, var12.InformationText
    end

    local function createMicroProfilerOptions()
        local var16 = var12
        local var17 = var12
        local var18 = var12
        var12.MicroProfilerFrame = nil
        var16.MicroProfilerLabel = nil
        var17.MicroProfilerMode = nil
        var18.MicroProfilerOverrideText = nil

        local function tryContentLabel(): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
            local microProfilerWebServerPort = GameSettings.MicroProfilerWebServerPort
            if microProfilerWebServerPort == 0 then
                return false
            end

            local var19 = var12
            local var20 = var12
            local informationFrame, informationText = createWebServerInformationRow()
            var19.InformationFrame = informationFrame
            var20.InformationText = informationText
            var12.InformationText.Text = GameSettings.MicroProfilerWebServerIP .. microProfilerWebServerPort
            return true
        end

        local function setMicroProfilerIndex(arg1)
            local function hideContentLabel() -- Luacid: Inlined by compiler; 2 call sites recovered
                GameSettings.MicroProfilerWebServerEnabled = false

                if not var12.InformationFrame and not var12.InformationText then
                    return
                end

                var12.InformationFrame.Visible = false
                var12.InformationFrame.Parent = nil
                var12.InformationText.Parent = nil
                var12.InformationFrame = nil
                var12.InformationText = nil
            end

            local var19 = nil
            local var20 = nil
            local var21 = nil

            if bool19 then
                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    var20 = GameSettings.MicroProfilerWebServerEnabled
                    var19 = "webserver"
                end

                if arg1 == 1 then
                    GameSettings.MicroProfilerWebServerEnabled = true
                    local num1 = 30

                    while num1 >= 1 and not tryContentLabel() do
                        num1 -= 1
                        wait(0.1)
                    end

                    if num1 <= 0 then
                        var12.MicroProfilerMode:SetSelectionIndex(2)
                        hideContentLabel()
                    end
                else
                    hideContentLabel()
                end

                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    var21 = GameSettings.MicroProfilerWebServerEnabled
                end
            elseif bool18 or isInExperienceUIVREnabled and isSpatial() then
                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    var20 = GameSettings.OnScreenProfilerEnabled
                    var19 = "regular"
                end

                GameSettings.OnScreenProfilerEnabled = arg1 == 1

                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    var21 = GameSettings.OnScreenProfilerEnabled
                end
            end

            RbxAnalyticsService:ReportCounter("MicroprofilerSettingsPressed")

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("microprofiler_enabled", var20, var21, { microprofiler_type = var19 })
            end

            reportSettingsForAnalytics()
        end

        local function GetDesiredWebServerIndex(): number -- Luacid: Inlined by compiler; 1 call site recovered
            if bool19 then
                if GameSettings.MicroProfilerWebServerEnabled then
                    return 1
                end

                return 2
            end

            if bool18 or isInExperienceUIVREnabled and isSpatial() then
                if GameSettings.OnScreenProfilerEnabled then
                    return 1
                end

                return 2
            end

            return 2
        end

        local desiredWebServerIndex = GetDesiredWebServerIndex()

        local var19 = RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MicroProfiler")
        local var20 = var12
        local var21 = var12
        local var22 = var12
        local microProfilerFrame, microProfilerLabel, microProfilerMode = Utility:AddNewRow(var12, var19, "Selector", { "On", "Off" }, desiredWebServerIndex)
        var20.MicroProfilerFrame = microProfilerFrame
        var21.MicroProfilerLabel = microProfilerLabel
        var22.MicroProfilerMode = microProfilerMode

        var12.MicroProfilerFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.MicroProfilerFrame
        tryContentLabel()
        local bool33 = false

        GameSettings:GetPropertyChangedSignal("OnScreenProfilerEnabled"):Connect(function()
            bool33 = true

            if GameSettings.OnScreenProfilerEnabled then
                var12.MicroProfilerMode:SetSelectionIndex(1)
                return
            end
            var12.MicroProfilerMode:SetSelectionIndex(2)
        end)

        var12.MicroProfilerMode.IndexChanged:connect(function(...) -- name: onIndexChanged
            if bool33 then
                bool33 = false
                return
            end
            setMicroProfilerIndex(...)
        end)
    end
    local function createCameraModeOptions(arg1)
        local var16 = var12
        local var17 = var12
        local var18 = var12
        var12.ShiftLockFrame = nil
        var16.ShiftLockLabel = nil
        var17.ShiftLockMode = nil
        var18.ShiftLockOverrideText = nil

        local num1 = if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch then 1 else 2

        local var19 = var12
        local var20 = var12
        local var21 = var12
        local shiftLockFrame, shiftLockLabel, shiftLockMode = Utility:AddNewRow(var12, "Shift Lock Switch", "Selector", { "On", "Off" }, num1)
        var19.ShiftLockFrame = shiftLockFrame
        var20.ShiftLockLabel = shiftLockLabel
        var21.ShiftLockMode = shiftLockMode

        var12.ShiftLockFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ShiftLockFrame

        tbl9[var12.ShiftLockFrame] = true

        local var25 = var12
        var25.ShiftLockOverrideText = Create("TextLabel")({
            Name = "ShiftLockOverrideLabel",
            Text = "Set by Developer",
            TextColor3 = Color3.new(1, 1, 1),
            Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
            FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
            BackgroundTransparency = 1,
            Size = if bool3 then UDim2.new(0.6, 0, 1, 0) else UDim2.new(0, 200, 1, 0),
            Position = if bool3 then UDim2.new(1, 0, 0.5, 0) else UDim2.new(1, -350, 0, 0),
            AnchorPoint = if bool3 then Vector2.new(1, 0.5) else nil,
            Visible = false,
            ZIndex = 2,
            Parent = var12.ShiftLockFrame
        })

        var12.ShiftLockMode.IndexChanged:connect(function(arg2)
            local bool33 = if GetFFlagEnableExplicitSettingsChangeAnalytics() then GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch else nil

            if arg2 == 1 then
                GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
            else
                GameSettings.ControlMode = Enum.ControlMode.Classic
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics(
                    "shift_lock_enabled",
                    bool33,
                    GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
                )
            end
            reportSettingsForAnalytics()
        end)

        local function setShiftLockSelectorVisible(bool33: boolean) -- Luacid: Inlined by compiler; 7 call sites recovered
            local devEnableMouseLock = bool33 and LocalPlayer.DevEnableMouseLock
            if var12.ShiftLockMode then
                var12.ShiftLockMode.SelectorFrame.Visible = devEnableMouseLock
                var12.ShiftLockMode:SetInteractable(devEnableMouseLock)
            end
        end

        local function applyDevOverrideShiftLockSelector() -- Luacid: Inlined by compiler; 6 call sites recovered
            local bool33 = not LocalPlayer.DevEnableMouseLock
            if var12.ShiftLockOverrideText then
                var12.ShiftLockOverrideText.Visible = bool33
                setShiftLockSelectorVisible(not bool33)
            end
        end

        local function updateShiftLockVisibility() -- Luacid: Inlined by compiler; 3 call sites recovered
            local keyboardEnabled = UserInputService.MouseEnabled and UserInputService.KeyboardEnabled
            if var12.ShiftLockFrame then
                var12.ShiftLockFrame.Visible = keyboardEnabled
            end

            applyDevOverrideShiftLockSelector()
        end

        updateShiftLockVisibility()

        UserInputService:GetPropertyChangedSignal("MouseEnabled"):Connect(function()
            updateShiftLockVisibility()
        end)

        UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(function()
            updateShiftLockVisibility()
        end)

        function cameraModeIsUserChoice(): boolean
            if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                return LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice
            end

            return LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice
        end

        function setCameraModeVisible(visible)
            if var12.CameraMode then
                var12.CameraMode.SelectorFrame.Visible = visible
                var12.CameraMode:SetInteractable(visible)
                var12.CameraModeOverrideText.Visible = not visible
            end
        end

        local var26 = CoreUtility.waitForChildOfClass(LocalPlayer, "PlayerScripts")

        local tbl10 = {}
        local tbl11 = ({})

        local function updateCurrentCameraMovementIndex(arg2): boolean
            local var27 = nil
            if not pcall(function()
                var27 = tbl11[tbl10[arg2]]
            end) or var27 == nil then
                return false
            end

            local var28 = nil
            local bool33

            if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    var28 = GameSettings.TouchCameraMovementMode.Value
                end

                bool33 = GameSettings.TouchCameraMovementMode.Value ~= var27
                GameSettings.TouchCameraMovementMode = var27
            else
                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    var28 = GameSettings.ComputerCameraMovementMode.Value
                end

                bool33 = GameSettings.ComputerCameraMovementMode.Value ~= var27
                GameSettings.ComputerCameraMovementMode = var27
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() and bool33 then
                reportSettingsChangeForAnalytics("camera_mode", var28, var27)
            end

            return bool33
        end

        local function updateCameraMovementModes()
            local var27 = if var26 then if UserInputService.PreferredInput == Enum.PreferredInput.Touch then var26:GetRegisteredTouchCameraMovementModes() else var26:GetRegisteredComputerCameraMovementModes() else {}
            tbl10 = {}
            tbl11 = {}

            if #var27 <= 0 then
                setCameraModeVisible(false)
                return
            end

            for i = 1, #var27 do
                local var28 = var27[i]
                local name = var28.Name
                if name == "Default" then
                    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                        name = tbl4.DEFAULT_FOLLOW
                    else
                        name = tbl4.DEFAULT_CLASSIC
                    end
                end

                tbl10[#tbl10 + 1] = name
                tbl11[name] = var28.Value
            end

            if var12.CameraMode then
                var12.CameraMode:UpdateOptions(tbl10)
            end

            local bool33 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
            local value = if bool33 then GameSettings.TouchCameraMovementMode.Value else GameSettings.ComputerCameraMovementMode.Value

            if value > -1 then
                if bool33 or GameSettings.ComputerCameraMovementMode ~= Enum.ComputerCameraMovementMode.CameraToggle then
                    value += 1
                end
                updateCurrentCameraMovementIndex(value)
                var12.CameraMode:SetSelectionIndex(value)
            end
            setCameraModeVisible(cameraModeIsUserChoice())
        end

        local var27 = var12
        local var28 = var12
        local var29 = var12
        local cameraModeFrame, cameraModeLabel, cameraMode = Utility:AddNewRow(var12, "Camera Mode", "Selector", tbl10, 1)
        var27.CameraModeFrame = cameraModeFrame
        var28.CameraModeLabel = cameraModeLabel
        var29.CameraMode = cameraMode

        var12.CameraModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.CameraModeFrame

        tbl9[var12.CameraMode] = true

        var12.CameraModeOverrideText = Create("TextLabel")({
            Name = "CameraDevOverrideLabel",
            Text = "Set by Developer",
            TextColor3 = Color3.new(1, 1, 1),
            Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
            FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
            BackgroundTransparency = 1,
            Size = UDim2.new(0.6, 0, 1, 0),
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            Visible = false,
            ZIndex = 2,
            Parent = var12.CameraModeFrame
        })

        if var26 then
            var26.TouchCameraMovementModeRegistered:connect(function(_)
                if UserInputService.TouchEnabled then
                    updateCameraMovementModes()
                end
            end)

            var26.ComputerCameraMovementModeRegistered:connect(function(_)
                if UserInputService.MouseEnabled then
                    updateCameraMovementModes()
                end
            end)
        end

        UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
            updateCameraMovementModes()
        end)

        local bool33 = false
        var12.CameraMode.IndexChanged:connect(function(arg2)
            if not updateCurrentCameraMovementIndex(arg2) then
                return
            end

            if bool33 then
                reportSettingsForAnalytics()
            end
            bool33 = true
        end)

        updateCameraMovementModes()

        local bool34 = false
        local function createVROption()
            if bool34 then
                return
            end

            bool34 = true

            local tbl12 = GameSettings.VREnabled and { "On", "Off (restart pending)" } or { "On (restart pending)", "Off" }

            local var33 = var12
            local var34 = var12
            local var35 = var12
            local vrEnabledFrame, vrEnabledLabel, vrEnabledSelector = Utility:AddNewRow(var12, "VR", "Selector", tbl12, if GameSettings.VREnabled then 1 else 2)
            var33.VREnabledFrame = vrEnabledFrame
            var34.VREnabledLabel = vrEnabledLabel
            var35.VREnabledSelector = vrEnabledSelector

            var12.VREnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VREnabledFrame

            var12.VREnabledSelector.IndexChanged:connect(function(arg2)
                local tbl13 = {
                    On = { Name = "On", Value = 1 },
                    Off = { Name = "Off", Value = 2 }
                }
                local vrEnabled = arg2 == tbl13.On.Value
                if GameSettings.VREnabled == vrEnabled then
                    return
                end

                GameSettings.VREnabled = vrEnabled
                local var39 = tbl12[tbl13.On.Value]
                local var40 = tbl12[arg2]
                if var40 == tbl12[tbl13.On.Value] then
                    var39 = tbl12[tbl13.Off.Value]
                end
                reportSettingsChangeForAnalytics("vr_mode", var39, var40)
            end)
        end

        local function onVREnabledChanged() -- Luacid: Inlined by compiler; 1 call site recovered
            if VRService.VREnabled then
                GameSettings.HasEverUsedVR = true
                createVROption()
            elseif GameSettings.HasEverUsedVR then
                createVROption()
            end
        end

        if GetFFlagAlwaysShowVRToggle() and getAppFeaturePolicies().getIsLinkedVRModeAvailable() then
            createVROption()
        else
            onVREnabledChanged()
            VRService:GetPropertyChangedSignal("VREnabled"):connect(onVREnabledChanged)
        end

        local tbl12 = {}
        local tbl13 = ({})
        local tbl14 = ({})
        local tbl15 = ({})

        local function func1(_: boolean) end

        local function setMovementModeVisible(bool35: boolean) -- Luacid: Inlined by compiler; 5 call sites recovered
            if var12.MovementMode then
                local bool36 = bool35 and #tbl12 > 0
                var12.MovementMode.SelectorFrame.Visible = bool36
                var12.MovementMode:SetInteractable(bool36)
                var12.MovementModeOverrideText.Visible = not bool36
            end
        end

        if arg1 then
            local var33 = CoreUtility.waitForChildOfClass(LocalPlayer, "PlayerScripts")

            local function getDisplayName(arg2) -- Luacid: Inlined by compiler; 1 call site recovered
                if arg2 == "Default" then
                    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                        return (RobloxTranslator:FormatByKey(Constants.MovementModeDynamicThumbstickKey))
                    end
                    return tbl6.DEFAULT_KEYBOARD
                elseif arg2 == "KeyboardMouse" then
                    return "Keyboard + Mouse"
                elseif arg2 == "ClickToMove" then
                    return if UserInputService.PreferredInput == Enum.PreferredInput.Touch then tbl6.TAP_TO_MOVE else tbl6.CLICK_TO_MOVE
                elseif arg2 == "DynamicThumbstick" then
                    return "Dynamic Thumbstick"
                end

                if arg2 == "Thumbstick" then
                    arg2 = var6
                end

                return arg2
            end

            local var34 = var12
            local var35 = var12
            local var36 = var12
            local movementModeFrame, movementModeLabel, movementMode = Utility:AddNewRow(var12, "Movement Mode", "Selector", {}, 1)
            var34.MovementModeFrame = movementModeFrame
            var35.MovementModeLabel = movementModeLabel
            var36.MovementMode = movementMode

            var12.MovementModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.MovementModeFrame

            tbl9[var12.MovementMode] = true

            var12.MovementModeOverrideText = Create("TextLabel")({
                Name = "MovementDevOverrideLabel",
                Text = "Set by Developer",
                TextColor3 = Color3.new(1, 1, 1),
                Font = Theme.font(Enum.Font.SourceSans, "GameSettings"),
                FontSize = Theme.fontSize(Enum.FontSize.Size24, "GameSettings"),
                BackgroundTransparency = 1,
                Size = UDim2.new(0.6, 0, 1, 0),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                Visible = false,
                ZIndex = 2,
                Parent = var12.MovementModeFrame
            })

            local function setMovementMode(enumItem)
                local var40 = nil
                if enumItem.EnumType == Enum.TouchMovementMode then
                    if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                        var40 = GameSettings.TouchMovementMode
                    end
                    GameSettings.TouchMovementMode = enumItem
                else
                    if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                        var40 = GameSettings.ComputerMovementMode
                    end
                    GameSettings.ComputerMovementMode = enumItem
                end
                if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                    reportSettingsChangeForAnalytics("movement_mode", var40, enumItem)
                end
            end
            func1 = function(bool35: boolean)
                local bool36 = if bool35 then LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice else LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice
                setMovementModeVisible(bool36)

                if var12.MovementModeOverrideText then
                    var12.MovementModeOverrideText.Visible = not bool36
                end
            end
            local function updateMovementModes()
                local bool35 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
                if var33 then
                    if bool35 then
                        tbl12 = var33:GetRegisteredTouchMovementModes()
                    else
                        tbl12 = var33:GetRegisteredComputerMovementModes()
                    end
                end
                tbl13 = {}
                tbl14 = {}
                tbl15 = {}
                if #tbl12 <= 0 then
                    if var12.MovementMode then
                        var12.MovementMode.SelectorFrame.Visible = false
                        var12.MovementMode:SetInteractable(false)
                        var12.MovementModeOverrideText.Visible = true
                    end

                    return
                end

                setMovementModeVisible(true)

                for value, value2 in tbl12 do
                    tbl14[value] = value2
                    tbl15[value] = getDisplayName(value2.Name)
                    tbl13[value2] = value
                end

                if var12.MovementMode then
                    var12.MovementMode:UpdateOptions(tbl15)
                end

                local enumItem = if bool35 then GameSettings.TouchMovementMode else GameSettings.ComputerMovementMode

                if enumItem then
                    setMovementMode(enumItem)
                    var12.MovementMode:SetSelectionIndex(tbl13[enumItem])
                end
                func1(bool35)
            end

            updateMovementModes()

            if var33 then
                var33.TouchMovementModeRegistered:connect(function(_)
                    if UserInputService.TouchEnabled then
                        updateMovementModes()
                    end
                end)

                var33.ComputerMovementModeRegistered:connect(function(_)
                    if UserInputService.MouseEnabled then
                        updateMovementModes()
                    end
                end)
            end

            UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
                updateMovementModes()
            end)

            var12.MovementMode.IndexChanged:connect(function(arg2)
                setMovementMode(tbl14[arg2])
                reportSettingsForAnalytics()
            end)
        end

        local bool35 = UserInputService.PreferredInput == Enum.PreferredInput.Touch

        if not (if bool35 then LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice else LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice) then
            var12.CameraModeOverrideText.Visible = true
            setCameraModeVisible(false)
        else
            var12.CameraModeOverrideText.Visible = false
            setCameraModeVisible(true)
        end

        local bool36 = if bool35 then LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice else LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice

        if var12.MovementModeOverrideText then
            if not bool36 then
                var12.MovementModeOverrideText.Visible = true

                if var12.MovementMode then
                    var12.MovementMode.SelectorFrame.Visible = false
                    var12.MovementMode:SetInteractable(false)
                    var12.MovementModeOverrideText.Visible = true
                end
            else
                var12.MovementModeOverrideText.Visible = false
                setMovementModeVisible(true)
            end
        end

        applyDevOverrideShiftLockSelector()

        local function updateUserSettingsMenu(property: string)
            if property == "DevEnableMouseLock" then
                applyDevOverrideShiftLockSelector()
                return
            elseif property == "DevComputerCameraMode" then
                local bool37 = LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice
                setCameraModeVisible(bool37)
                var12.CameraModeOverrideText.Visible = not bool37
                return
            elseif property == "DevComputerMovementMode" then
                if func1 ~= nil then
                    func1(false)
                    return
                end

                local bool37 = LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice
                setMovementModeVisible(bool37)

                if var12.MovementModeOverrideText then
                    var12.MovementModeOverrideText.Visible = not bool37
                end

                return
            end

            if property ~= "DevTouchMovementMode" then
                if property == "DevTouchCameraMode" then
                    local bool37 = LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice
                    setCameraModeVisible(bool37)
                    var12.CameraModeOverrideText.Visible = not bool37
                end

                return
            end

            if func1 ~= nil then
                func1(true)
                return
            end
            local bool37 = LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice
            setMovementModeVisible(bool37)

            if var12.MovementModeOverrideText then
                var12.MovementModeOverrideText.Visible = not bool37
            end
        end

        LocalPlayer.Changed:connect(function(property: string)
            if tbl3[property] then
                updateUserSettingsMenu(property)
            end
            if tbl2[property] then
                updateUserSettingsMenu(property)
            end
        end)
    end

    local function createFeedbackModeOptions()
        local url = Url.ROLES_URL .. "v1/users/authenticated/roles"
        local var17 = HttpService:RequestInternal({ Url = url, Method = "GET" })

        local function rolesCheckCallback(bool33: boolean)
            if not bool33 then
                return
            end
            if not bool26 and game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") and not var12.FeedbackEntryPointEnabled then
                return
            end

            local function onToggleFeedbackMode()
                if bool26 and game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") and not var12.FeedbackEntryPointEnabled then
                    return
                end

                var12.HubRef:PopMenu(false, true)
                if game:GetEngineFeature("SafetyServiceCaptureModeReportProp") then
                    SafetyService.IsCaptureModeForReport = false
                end
                if ExperienceStateCaptureService ~= nil then
                    ExperienceStateCaptureService:ToggleCaptureMode()
                end
                reportSettingsChangeForAnalytics("translation_feedback", "", "pressed")
            end

            local var18, var19

            if bool25 then
                var18, var19 = Utility:MakeStyledButton("toggleFeedbackModeButton", var8, UDim2.new(1, 0, 1, -20), onToggleFeedbackMode, var12)

                var18.Size = UDim2.new(0.6, 0, 0, 40)
                var18.Position = UDim2.new(0.4, 0, 0.5, 0)
                var18.AnchorPoint = Vector2.new(0, 0.5)
            else
                var18, var19 = Utility:MakeStyledButton("toggleFeedbackModeButton", var8, UDim2.new(0, 300, 1, -20), onToggleFeedbackMode, var12)

                var18.Size = UDim2.new(0, 300, 0, 30)
                var18.Position = UDim2.new(0.4, 0, 0.5, 0)
                var18.AnchorPoint = Vector2.new(0, 0.5)
            end

            var18.ZIndex = 2
            var18.Selectable = true
            var19.ZIndex = 2

            if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") then
                var12.toggleFeedbackModeButton = var18
                var12.toggleFeedbackModeText = var19
            end

            if bool25 then
                Utility:AddNewRowObject(
                    var12,
                    RobloxTranslator:FormatByKey("CoreScripts.Feedback.EntryPoint.OptionText"),
                    var18,
                    nil,
                    true
                ).LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FeedbackModeButton
                return
            end
            Utility:AddNewRowObject(var12, RobloxTranslator:FormatByKey("CoreScripts.Feedback.EntryPoint.OptionText"), var18).LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FeedbackModeButton
        end

        if bool20 then
            rolesCheckCallback(true)
            return
        end
        var17:Start(function(arg1, arg2)
            local bool33 = false
            local success = false
            local result

            if arg1 then
                if arg2.StatusCode == 401 then
                    result = "Roles Api Request: Unauthorized"
                elseif arg2.StatusCode < 200 or arg2.StatusCode >= 400 then
                    result = "Roles Api Status code: " .. arg2.StatusCode
                else
                    success, result = pcall(function()
                        local var18 = HttpService:JSONDecode(arg2.Body)

                        for _, value in pairs(var18.roles) do
                            if value == "Soothsayer" then
                                bool33 = true
                            end
                        end
                    end)
                end
            else
                result = "Roles Api Request: Connection error"
            end

            if not success then
                var11:warning("Feedback Mode initialization api call failed with url: " .. url .. " and with error message: " .. result)
            end

            rolesCheckCallback(bool33)
        end)
    end

    local function createTranslationOptions()
        local num1 = 1
        local num2 = 1
        local bool33 = false

        local languageCode = nil
        local localeCode = nil
        local localeId = Players.LocalPlayer.LocaleId
        local languageCode2 = nil

        local var16 = nil
        local tbl10 = ({})
        local tbl11 = ({})
        local tbl12 = ({})
        local tbl13 = ({})

        local tbl14 = {}

        local url = Url.LOCALE_URL .. string.format("v1/locales?displayValueLocale=%s", Players.LocalPlayer.LocaleId:gsub("-", "_"))
        local var18 = HttpService:RequestInternal({ Url = url, Method = "GET" })

        local var17 = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/source-language/games/%d", game.GameId)
        local var20 = HttpService:RequestInternal({ Url = var17, Method = "GET" })

        local var19 = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/supported-languages/games/%d/in-experience-language-selection", game.GameId)
        local var22 = HttpService:RequestInternal({ Url = var19, Method = "GET" })

        local var21 = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/user-localization-settings/universe/%d", game.GameId)
        local var24 = HttpService:RequestInternal({ Url = var21, Method = "GET" })

        local function userExperienceLanguageSettingsCallback(bool34: boolean, arg1)
            if not bool34 then
                var11:warning(
                    "GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
                        .. (if arg1 == nil then "Execution path did not set earliest error to non-nil value." else arg1)
                )

                local var25 = var12
                local var26 = var12
                local var27 = var12
                local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                    var12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                    "DropDown",
                    { var7 },
                    1
                )
                var25.LanguageSelectorFrame = languageSelectorFrame
                var26.LanguageSelectorLabel = languageSelectorLabel
                var27.LanguageSelectorMode = languageSelectorMode

                var12.LanguageSelectorMode:SetInteractable(false)
                var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                return
            end

            local bool35 = false

            table.insert(tbl14, tbl12[languageCode].languageName .. " (Original)")

            for _, value in pairs(tbl10) do
                if value == var16 then
                    bool35 = true
                end

                if value ~= languageCode then
                    table.insert(tbl14, tbl12[value].languageName)
                end
            end

            if bool35 == true then
                for k, value in pairs(tbl14) do
                    if k ~= 1 and tbl11[value] == var16 then
                        num1 = k
                        num2 = k
                    end
                end
            end

            local var25 = var12
            local var26 = var12
            local var27 = var12
            local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                var12,
                RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                "DropDown",
                tbl14,
                num1
            )
            var25.LanguageSelectorFrame = languageSelectorFrame
            var26.LanguageSelectorLabel = languageSelectorLabel
            var27.LanguageSelectorMode = languageSelectorMode

            var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame

            if num1 == 1 then
                LocalPlayer:SetExperienceSettingsLocaleId(localeCode)
            else
                local var31 = tbl11[tbl14[num1]]
                LocalPlayer:SetExperienceSettingsLocaleId(tbl12[var31].localeCode)
            end

            var12.LanguageSelectorMode.CurrentLanguage = var12.LanguageSelectorMode.DropDownFrame.DropDownFrameTextLabel.Text

            var12.LanguageSelectorMode.IndexChanged:connect(function(arg2) -- name: toggleTranslation
                var12.LanguageSelectorMode:SetInteractable(false)
                local id = if arg2 == 1 then tbl12[languageCode].id else tbl12[tbl11[tbl14[arg2]]].id
                local currentLanguage = var12.LanguageSelectorMode.CurrentLanguage
                local var23 = tbl14[arg2]
                if currentLanguage ~= var23 then
                    var12.LanguageSelectorMode.CurrentLanguage = var23
                    reportSettingsChangeForAnalytics("experience_language", currentLanguage, var23)
                end

                local var28 = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/user-localization-settings/universe/%d", game.GameId)
                local var33 = HttpService:RequestInternal({
                    Url = var28,
                    Method = "POST",
                    Headers = { ["Content-Type"] = "application/json" },
                    Body = HttpService:JSONEncode({ settingValue = { settingType = "LanguageFamily", settingTargetId = id } })
                })

                local function callback(bool36: boolean, arg3) -- Luacid: Inlined by compiler; 2 call sites recovered
                    if bool36 then
                        num2 = arg2
                        if arg2 == 1 then
                            LocalPlayer:SetExperienceSettingsLocaleId(localeCode)
                        else
                            local var34 = tbl11[tbl14[arg2]]
                            LocalPlayer:SetExperienceSettingsLocaleId(tbl12[var34].localeCode)
                        end
                    else
                        var11:warning(
                            "Request to update user experience language status failed, keeping language toggle disabled for the remainder of the session. Error: " .. arg3
                        )

                        bool33 = true
                        var12.LanguageSelectorMode:SetSelectionIndex(num2)
                    end

                    var12.LanguageSelectorMode:SetInteractable(true)
                end

                if RunService:IsStudio() then
                    callback(true, nil)
                    return
                end

                if bool33 then
                    bool33 = false
                    callback(true, nil)
                    return
                end

                var33:Start(function(arg3, arg4)
                    local bool36 = false
                    local var34 = nil
                    if arg3 then
                        if arg4.StatusCode == 401 then
                            var34 = "User Experience Language Settings Update Request: Unauthorized"
                        elseif arg4.StatusCode < 200 or arg4.StatusCode >= 400 then
                            var34 = "User Experience Language Settings Update Request Status Code: " .. arg4.StatusCode
                        else
                            var11:info("User Experience Language Settings Update Request succeeded with code: " .. arg4.StatusCode)
                            bool36 = true
                        end
                    else
                        var34 = "User Experience Language Settings Update Request: Connection error"
                    end

                    if not bool36 then
                        var11:warning(
                            "GameSettings language selector toggle: Failed to update user experience language status from GameInternationalization API for " .. var28 .. " with error message: " .. var34
                        )
                    end
                    callback(bool36, var34)
                end)
            end)
        end
        local function experienceSupportedLanguagesCallback(bool34: boolean, arg1) -- Luacid: Inlined by compiler; 3 call sites recovered
            if not bool34 then
                var11:warning(
                    "GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
                        .. (if arg1 == nil then "Execution path did not set earliest error to non-nil value." else arg1)
                )

                local var25 = var12
                local var26 = var12
                local var27 = var12
                local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                    var12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                    "DropDown",
                    { var7 },
                    1
                )
                var25.LanguageSelectorFrame = languageSelectorFrame
                var26.LanguageSelectorLabel = languageSelectorLabel
                var27.LanguageSelectorMode = languageSelectorMode

                var12.LanguageSelectorMode:SetInteractable(false)
                var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame

                return
            end

            var24:Start(function(arg2, arg3)
                local success = false
                local result

                if arg2 then
                    if arg3.StatusCode == 401 then
                        result = "User Experience Language Setting Request: Unauthorized"
                    elseif arg3.StatusCode < 200 or arg3.StatusCode >= 400 then
                        result = "User Experience Language Setting Request Status code: " .. arg3.StatusCode
                    else
                        success, result = pcall(function()
                            local userUniverseLocalizationSettingValue = HttpService:JSONDecode(arg3.Body).userUniverseLocalizationSettingValue
                            if userUniverseLocalizationSettingValue == nil then
                                var16 = languageCode2
                                return
                            end

                            if userUniverseLocalizationSettingValue.settingType == "SourceOrTranslation" then
                                if userUniverseLocalizationSettingValue.settingTargetId == 1 then
                                    var16 = languageCode
                                else
                                    var16 = languageCode2
                                end
                            end

                            if userUniverseLocalizationSettingValue.settingType ~= "LanguageFamily" then
                                return
                            end

                            if tbl13[userUniverseLocalizationSettingValue.settingTargetId] == nil then
                                var16 = languageCode2
                                return
                            end
                            var16 = tbl13[userUniverseLocalizationSettingValue.settingTargetId]
                        end)
                    end
                else
                    result = "User Experience Language Setting Request: Connection error"
                end

                if not success then
                    var11:warning(
                        "GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. var21 .. " with error message: " .. result
                    )
                end
                userExperienceLanguageSettingsCallback(success, result)
            end)
        end

        local function experienceSourceLanguageCallback(arg1, arg2) -- Luacid: unused: defined but never referenced
            if not arg1 then
                local var25 = arg2
                var11:warning(
                    "GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
                        .. (if var25 == nil then "Execution path did not set earliest error to non-nil value." else var25)
                )

                local var26 = var12
                local var27 = var12
                local var28 = var12
                local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                    var12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                    "DropDown",
                    { var7 },
                    1
                )
                var26.LanguageSelectorFrame = languageSelectorFrame
                var27.LanguageSelectorLabel = languageSelectorLabel
                var28.LanguageSelectorMode = languageSelectorMode

                var12.LanguageSelectorMode:SetInteractable(false)
                var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                return
            end

            var22:Start(function(arg3, arg4)
                local success = false
                local result

                if arg3 then
                    if arg4.StatusCode == 401 then
                        result = "Experience Supported Language Request: Unauthorized"
                    elseif arg4.StatusCode < 200 or arg4.StatusCode >= 400 then
                        result = "Experience Supported Language Request Status code: " .. arg4.StatusCode
                    else
                        success, result = pcall(function()
                            local var25 = HttpService:JSONDecode(arg4.Body)

                            for k, value in pairs(var25.data) do
                                tbl10[k] = value.languageCode
                            end
                        end)
                    end
                else
                    result = "Experience Supported Language Request: Connection error"
                end

                if not success then
                    var11:warning(
                        "GameSettings language selector initialization: Failed to get response from Localization API for " .. var19 .. " with error message: " .. result
                    )
                end

                if arg2 == nil then
                    arg2 = result
                end

                local var25 = arg2

                if success and arg1 then
                    experienceSupportedLanguagesCallback(true, nil)
                    return
                end

                var11:warning(
                    "GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
                        .. (if var25 == nil then "Execution path did not set earliest error to non-nil value." else var25)
                )

                local var26 = var12
                local var27 = var12
                local var28 = var12
                local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                    var12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                    "DropDown",
                    { var7 },
                    1
                )
                var26.LanguageSelectorFrame = languageSelectorFrame
                var27.LanguageSelectorLabel = languageSelectorLabel
                var28.LanguageSelectorMode = languageSelectorMode

                var12.LanguageSelectorMode:SetInteractable(false)
                var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
            end)
        end

        local function localeCodeToLanguageCodeMappingCallback(arg1, arg2) -- Luacid: unused: defined but never referenced
            if not arg1 then
                local var25 = arg2
                var11:warning(
                    "GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
                        .. (if var25 == nil then "Execution path did not set earliest error to non-nil value." else var25)
                )

                local var26 = var12
                local var27 = var12
                local var28 = var12
                local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                    var12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                    "DropDown",
                    { var7 },
                    1
                )
                var26.LanguageSelectorFrame = languageSelectorFrame
                var27.LanguageSelectorLabel = languageSelectorLabel
                var28.LanguageSelectorMode = languageSelectorMode

                var12.LanguageSelectorMode:SetInteractable(false)
                var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                return
            end

            var20:Start(function(arg3, arg4)
                local success = false
                local result

                if arg3 then
                    if arg4.StatusCode == 401 then
                        result = "Experience Source Language Request: Unauthorized"
                    elseif arg4.StatusCode < 200 or arg4.StatusCode >= 400 then
                        result = "Experience Source Language Status code: " .. arg4.StatusCode
                    else
                        success, result = pcall(function()
                            languageCode = HttpService:JSONDecode(arg4.Body).languageCode
                            localeCode = tbl12[languageCode].localeCode
                        end)
                    end
                else
                    result = "Experience Source Language Request: Connection error"
                end

                if not success then
                    var11:warning(
                        "GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. var17 .. " with error message: " .. result
                    )
                end

                if arg2 == nil then
                    arg2 = result
                end

                local var25 = success and arg1
                local var26 = arg2

                if not var25 then
                    local var27 = var26
                    var11:warning(
                        "GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
                            .. (if var27 == nil then "Execution path did not set earliest error to non-nil value." else var27)
                    )

                    local var28 = var12
                    local var29 = var12
                    local var30 = var12
                    local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                        var12,
                        RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                        "DropDown",
                        { var7 },
                        1
                    )
                    var28.LanguageSelectorFrame = languageSelectorFrame
                    var29.LanguageSelectorLabel = languageSelectorLabel
                    var30.LanguageSelectorMode = languageSelectorMode

                    var12.LanguageSelectorMode:SetInteractable(false)
                    var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                    return
                end

                var22:Start(function(arg5, arg6)
                    local success2 = false
                    local result2

                    if arg5 then
                        if arg6.StatusCode == 401 then
                            result2 = "Experience Supported Language Request: Unauthorized"
                        elseif arg6.StatusCode < 200 or arg6.StatusCode >= 400 then
                            result2 = "Experience Supported Language Request Status code: " .. arg6.StatusCode
                        else
                            success2, result2 = pcall(function()
                                local var27 = HttpService:JSONDecode(arg6.Body)

                                for k, value in pairs(var27.data) do
                                    tbl10[k] = value.languageCode
                                end
                            end)
                        end
                    else
                        result2 = "Experience Supported Language Request: Connection error"
                    end

                    if not success2 then
                        var11:warning(
                            "GameSettings language selector initialization: Failed to get response from Localization API for " .. var19 .. " with error message: " .. result2
                        )
                    end

                    if var26 == nil then
                        var26 = result2
                    end

                    local var27 = var26

                    if success2 and var25 then
                        experienceSupportedLanguagesCallback(true, nil)
                        return
                    end

                    var11:warning(
                        "GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
                            .. (if var27 == nil then "Execution path did not set earliest error to non-nil value." else var27)
                    )

                    local var28 = var12
                    local var29 = var12
                    local var30 = var12
                    local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                        var12,
                        RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                        "DropDown",
                        { var7 },
                        1
                    )
                    var28.LanguageSelectorFrame = languageSelectorFrame
                    var29.LanguageSelectorLabel = languageSelectorLabel
                    var30.LanguageSelectorMode = languageSelectorMode

                    var12.LanguageSelectorMode:SetInteractable(false)
                    var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                end)
            end)
        end
        var18:Start(function(arg1, arg2)
            local success = false
            local result

            if arg1 then
                if arg2.StatusCode == 401 then
                    result = "Locale Code to Language Code Mapping Request: Unauthorized"
                elseif arg2.StatusCode < 200 or arg2.StatusCode >= 400 then
                    result = "Locale Code to Language Code Mapping Request Status code: " .. arg2.StatusCode
                else
                    success, result = pcall(function()
                        local var25 = HttpService:JSONDecode(arg2.Body)

                        for _, value in pairs(var25.data) do
                            local languageCode3 = value.locale.language.languageCode
                            local locale = value.locale.locale
                            local name = value.locale.language.name
                            local id = value.locale.language.id
                            tbl12[languageCode3] = {
                                localeCode = locale,
                                languageName = name,
                                id = id
                            }

                            tbl13[id] = languageCode3
                            tbl11[name] = languageCode3

                            if value.locale.locale == localeId:gsub("-", "_") then
                                languageCode2 = value.locale.language.languageCode
                            end
                        end
                    end)
                end
            else
                result = "Locale Code to Language Code Mapping Request: Connection error"
            end

            if not success then
                var11:warning(
                    "GameSettings language selector initialization: Failed to get response from Localization API for " .. url .. " with error message: " .. result
                )
            end

            if not success then
                local var25 = result
                var11:warning(
                    "GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
                        .. (if var25 == nil then "Execution path did not set earliest error to non-nil value." else var25)
                )

                local var26 = var12
                local var27 = var12
                local var28 = var12
                local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                    var12,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                    "DropDown",
                    { var7 },
                    1
                )
                var26.LanguageSelectorFrame = languageSelectorFrame
                var27.LanguageSelectorLabel = languageSelectorLabel
                var28.LanguageSelectorMode = languageSelectorMode

                var12.LanguageSelectorMode:SetInteractable(false)
                var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                return
            end

            var20:Start(function(arg3, arg4)
                local success2 = false
                local result2

                if arg3 then
                    if arg4.StatusCode == 401 then
                        result2 = "Experience Source Language Request: Unauthorized"
                    elseif arg4.StatusCode < 200 or arg4.StatusCode >= 400 then
                        result2 = "Experience Source Language Status code: " .. arg4.StatusCode
                    else
                        success2, result2 = pcall(function()
                            languageCode = HttpService:JSONDecode(arg4.Body).languageCode
                            localeCode = tbl12[languageCode].localeCode
                        end)
                    end
                else
                    result2 = "Experience Source Language Request: Connection error"
                end

                if not success2 then
                    var11:warning(
                        "GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. var17 .. " with error message: " .. result2
                    )
                end

                if result == nil then
                    result = result2
                end

                local bool34 = success2 and success
                local var25 = result

                if not bool34 then
                    local var26 = var25
                    var11:warning(
                        "GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
                            .. (if var26 == nil then "Execution path did not set earliest error to non-nil value." else var26)
                    )

                    local var27 = var12
                    local var28 = var12
                    local var29 = var12
                    local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                        var12,
                        RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                        "DropDown",
                        { var7 },
                        1
                    )
                    var27.LanguageSelectorFrame = languageSelectorFrame
                    var28.LanguageSelectorLabel = languageSelectorLabel
                    var29.LanguageSelectorMode = languageSelectorMode

                    var12.LanguageSelectorMode:SetInteractable(false)
                    var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                    return
                end

                var22:Start(function(arg5, arg6)
                    local success3 = false
                    local result3

                    if arg5 then
                        if arg6.StatusCode == 401 then
                            result3 = "Experience Supported Language Request: Unauthorized"
                        elseif arg6.StatusCode < 200 or arg6.StatusCode >= 400 then
                            result3 = "Experience Supported Language Request Status code: " .. arg6.StatusCode
                        else
                            success3, result3 = pcall(function()
                                local var26 = HttpService:JSONDecode(arg6.Body)

                                for k, value in pairs(var26.data) do
                                    tbl10[k] = value.languageCode
                                end
                            end)
                        end
                    else
                        result3 = "Experience Supported Language Request: Connection error"
                    end

                    if not success3 then
                        var11:warning(
                            "GameSettings language selector initialization: Failed to get response from Localization API for " .. var19 .. " with error message: " .. result3
                        )
                    end

                    if var25 == nil then
                        var25 = result3
                    end

                    local var26 = var25

                    if success3 and bool34 then
                        experienceSupportedLanguagesCallback(true, nil)
                        return
                    end

                    var11:warning(
                        "GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: "
                            .. (if var26 == nil then "Execution path did not set earliest error to non-nil value." else var26)
                    )

                    local var27 = var12
                    local var28 = var12
                    local var29 = var12
                    local languageSelectorFrame, languageSelectorLabel, languageSelectorMode = Utility:AddNewRow(
                        var12,
                        RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
                        "DropDown",
                        { var7 },
                        1
                    )
                    var27.LanguageSelectorFrame = languageSelectorFrame
                    var28.LanguageSelectorLabel = languageSelectorLabel
                    var29.LanguageSelectorMode = languageSelectorMode

                    var12.LanguageSelectorMode:SetInteractable(false)
                    var12.LanguageSelectorFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageSelectorFrame
                end)
            end)
        end)
    end

    local function getChatTranslationLayerData(arg1)
        local tbl10 = { ChatTranslationEnabled = false, ChatTranslationToggleEnabled = false }

        if not arg1 or arg1 == "" then
            return tbl10
        end

        if arg1 == "override" then
            tbl10.ChatTranslationEnabled = true
            return tbl10
        end

        if GetFFlagChatTranslationWaitForIXP() then
            IXPServiceWrapper:WaitForInitialization()
        end

        local success, result = pcall(function()
            return IXPServiceWrapper:GetLayerData(arg1)
        end)

        if success then
            if GetFFlagChatTranslationNewDefaults() then
                tbl10.ChatTranslationEnabled = result.ChatTranslationEnabled or true
                tbl10.ChatTranslationToggleEnabled = result.ChatTranslationToggleEnabled or false
                return tbl10
            end
            tbl10.ChatTranslationEnabled = result.chatTranslationEnabled or false
            tbl10.ChatTranslationToggleEnabled = result.chatTranslationToggleEnabled or false
        end

        return tbl10
    end

    local function createVolumeOptions()
        local num1 = math.floor(GameSettings.MasterVolume * 10)
        local var16 = var12
        local var17 = var12
        local var18 = var12
        local volumeFrame, volumeLabel, volumeSlider = Utility:AddNewRow(
            var12,
            if FFlagRenameVolumeToMainVolume then RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.MainVolume") else "Volume",
            "Slider",
            10,
            num1
        )
        var16.VolumeFrame = volumeFrame
        var17.VolumeLabel = volumeLabel
        var18.VolumeSlider = volumeSlider

        var12.VolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VolumeFrame

        local volumeChangeSound = Instance.new("Sound", game:GetService("CoreGui").RobloxGui.Sounds)
        volumeChangeSound.Name = "VolumeChangeSound"
        volumeChangeSound.SoundId = "rbxasset://sounds/uuhhh.mp3"

        var12.VolumeSlider.ValueChanged:connect(function(arg1)
            local var22 = if GetFFlagEnableExplicitSettingsChangeAnalytics() then math.floor(GameSettings.MasterVolume * 10 + 0.5) else nil
            local var23 = arg1 / 10
            volumeChangeSound.Volume = var23
            volumeChangeSound:Play()
            GameSettings.MasterVolume = var23

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("volume", var22, math.floor(GameSettings.MasterVolume * 10 + 0.5))
            end
            reportSettingsForAnalytics()
        end)
    end

    local function createPartyVoiceVolumeOptions()
        local num1 = math.floor(GameSettings.PartyVoiceVolume * 10)

        local var16 = var12
        local var17 = var12
        local var18 = var12
        local partyVoiceVolumeFrame, partyVoiceVolumeLabel, partyVoiceVolumeSlider = Utility:AddNewRow(var12, "Party Voice Volume", "Slider", 10, num1)
        var16.PartyVoiceVolumeFrame = partyVoiceVolumeFrame
        var17.PartyVoiceVolumeLabel = partyVoiceVolumeLabel
        var18.PartyVoiceVolumeSlider = partyVoiceVolumeSlider

        var12.PartyVoiceVolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.PartyVoiceVolumeFrame

        if GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty() then
            var12.PartyVoiceVolumeFrame.Visible = default4.hasExperienceStarted
            default4.ExperienceJoined.Event:Connect(function()
                var12.PartyVoiceVolumeFrame.Visible = true
            end)
            default4.ExperienceLeft.Event:Connect(function()
                var12.PartyVoiceVolumeFrame.Visible = false
            end)
        end

        var12.PartyVoiceVolumeSlider.ValueChanged:connect(function(arg1)
            local var22 = if GetFFlagEnableExplicitSettingsChangeAnalytics() then if num1 == nil then 0 else math.floor(num1 * 10 + 0.5) else nil
            GameSettings.PartyVoiceVolume = arg1 / 10

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("party_voice_volume", var22, math.floor(arg1 * 10 + 0.5))
            end
            reportSettingsForAnalytics()
        end)
    end

    local function createCallVolumeOptions()
        if FriendsCallingService == nil or GetFriendsCallingStore == nil then
            return
        end
        local friendsCallingStore = GetFriendsCallingStore(false)

        local num1 = 10
        local var16 = var12
        local var17 = var12
        local callVolumeFrame, var19, callVolumeSlider = Utility:AddNewRow(var12, "Call Volume", "Slider", 10, num1)
        var16.CallVolumeFrame = callVolumeFrame
        _ = var19
        var17.CallVolumeSlider = callVolumeSlider

        var12.CallVolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.CallVolumeFrame
        var12.CallVolumeFrame.Visible = false

        local callId = nil
        var12.CallVolumeDisposeEffect = Signals.createEffect(function(arg1)
            local call = friendsCallingStore.getCall(arg1)
            local var21 = call and call.phase == Enum.FriendsCallingPhase.Active and call or nil
            var12.CallVolumeFrame.Visible = var21 ~= nil

            if var21 and var21.callId ~= callId then
                callId = var21.callId
                num1 = math.floor(var21.volume * 10 + 0.5)
                var12.CallVolumeSlider:SetValue(num1)
            end
        end)

        var12.CallVolumeSlider.ValueChanged:connect(function(arg1)
            if arg1 == num1 then
                return
            end
            local var21 = num1
            num1 = arg1
            FriendsCallingService:SetVolume(arg1 / 10)

            reportSettingsChangeForAnalytics("call_volume", var21, arg1)
            reportSettingsForAnalytics()
        end)
    end

    local function createVoiceChatVolumeOptions()
        local num1 = voiceChatVolumeToSlider(GameSettings.VoiceChatVolume)
        local success, result = pcall(function()
            return var2:Format("CoreScripts.InGameMenu.GameSettings.VoiceChatVolume")
        end)
        if not success then
            var11:debug(
                "[GameSettings] createVoiceChatVolumeOptions failed to get translation for Voice Chat Volume label, using placeholder text instead"
            )
            result = "Voice Chat Volume"
        end

        local var16 = var12
        local var17 = var12
        local var18 = var12
        local voiceChatVolumeFrame, voiceChatVolumeLabel, voiceChatVolumeSlider = Utility:AddNewRow(var12, result, "Slider", 10, num1)
        var16.VoiceChatVolumeFrame = voiceChatVolumeFrame
        var17.VoiceChatVolumeLabel = voiceChatVolumeLabel
        var18.VoiceChatVolumeSlider = voiceChatVolumeSlider

        var12.VoiceChatVolumeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VoiceChatVolumeFrame
        var12.VoiceChatVolumeFrame.Visible = false

        if bool14 then
            local function updateVoiceChatVolumeSliderInteractable(num2: number?)
                if if num2 == nil then GameSettings.MasterVolume == 0 else num2 == 0 then
                    var12.VoiceChatVolumeSlider:SetZIndex(1)
                    var12.VoiceChatVolumeLabel.ZIndex = 1
                    var12.VoiceChatVolumeSlider:SetInteractable(false)
                    return
                end
                var12.VoiceChatVolumeSlider:SetZIndex(2)
                var12.VoiceChatVolumeLabel.ZIndex = 2
                var12.VoiceChatVolumeSlider:SetInteractable(true)
            end

            updateVoiceChatVolumeSliderInteractable()
            var12.VolumeSlider.ValueChanged:connect(updateVoiceChatVolumeSliderInteractable)
        end

        var12.VoiceChatVolumeSlider.ValueChanged:connect(function(arg1)
            local var22 = if GetFFlagEnableExplicitSettingsChangeAnalytics() then voiceChatVolumeToSlider(GameSettings.VoiceChatVolume) else nil
            GameSettings.VoiceChatVolume = voiceChatVolumeFromSlider(arg1)
            if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast and var12.maxVoiceChatVolumeDuringSession ~= nil then
                local var23 = var12
                var23.maxVoiceChatVolumeDuringSession = math.max(var12.maxVoiceChatVolumeDuringSession, GameSettings.VoiceChatVolume)
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("voice_chat_volume", var22, (voiceChatVolumeToSlider(GameSettings.VoiceChatVolume)))
            end

            reportSettingsForAnalytics()
        end)
    end

    local function createHapticsToggle()
        local num1 = if GameSettings.HapticStrength == 0 then 1 else 2

        local var16 = if getAppFeaturePolicies().getShouldUseVibrationInsteadOfHaptics() then var2:Format("CoreScripts.InGameMenu.Vibration") else "Haptics"

        local var17 = var12
        local var18 = var12
        local hapticsFrame, var20, hapticsSelector = Utility:AddNewRow(var12, var16, "Selector", { "Off", "On" }, num1)
        var17.HapticsFrame = hapticsFrame
        _ = var20
        var18.HapticsSelector = hapticsSelector

        var12.HapticsFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.HapticsFrame

        var12.HapticsSelector.IndexChanged:connect(function(arg1)
            local hapticStrength = GameSettings.HapticStrength

            if arg1 == 2 then
                GameSettings.HapticStrength = 1
            else
                GameSettings.HapticStrength = 0
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("haptics_toggle", hapticStrength, GameSettings.HapticStrength)
            end
            reportSettingsForAnalytics()
        end)
    end

    local function createCameraInvertedOptions()
        local num1 = 1
        if pcall(function()
            if GameSettings.CameraYInverted == true then
                num1 = 2
            end
        end) == false then
            return
        end

        local var16 = var12
        local var17 = var12
        local cameraInvertedFrame, var19, cameraInvertedSelector = Utility:AddNewRow(var12, "Camera Inverted", "Selector", { "Off", "On" }, num1)
        var16.CameraInvertedFrame = cameraInvertedFrame
        _ = var19
        var17.CameraInvertedSelector = cameraInvertedSelector

        var12.CameraInvertedFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.CameraInvertedFrame
        tbl9[var12.CameraInvertedFrame] = true

        var12.CameraInvertedSelector.IndexChanged:connect(function(arg1)
            local cameraYInverted = if GetFFlagEnableExplicitSettingsChangeAnalytics() then GameSettings.CameraYInverted else nil

            if arg1 == 2 then
                GameSettings.CameraYInverted = true
            else
                GameSettings.CameraYInverted = false
            end

            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                reportSettingsChangeForAnalytics("camera_y_inverted", cameraYInverted, GameSettings.CameraYInverted)
            end
            reportSettingsForAnalytics()
        end)
    end

    local function setCameraSensitivity(gamepadCameraSensitivity: number?)
        local var16 = nil
        local var17 = nil
        if UserInputService.GamepadEnabled and GameSettings.IsUsingGamepadCameraSensitivity then
            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                var17 = GameSettings.GamepadCameraSensitivity
                var16 = "gamepad"
            end
            GameSettings.GamepadCameraSensitivity = gamepadCameraSensitivity
        end
        if UserInputService.MouseEnabled then
            if GetFFlagEnableExplicitSettingsChangeAnalytics() then
                var17 = GameSettings.MouseSensitivityFirstPerson.X
                var16 = "mouse"
            end

            local vector2 = Vector2.new(gamepadCameraSensitivity, gamepadCameraSensitivity)
            GameSettings.MouseSensitivityFirstPerson = vector2
            GameSettings.MouseSensitivityThirdPerson = vector2
        end

        if GetFFlagEnableExplicitSettingsChangeAnalytics()
            and typeof(var17) == "number"
            and typeof(gamepadCameraSensitivity) == "number"
        then
            reportSettingsChangeForAnalytics(
                "camera_sensitivity",
                tonumber(string.format("%.2f", var17)),
                tonumber(string.format("%.2f", gamepadCameraSensitivity)),
                { sensitivity_type = var16 }
            )
        end

        reportSettingsForAnalytics()
    end

    local function createMouseOptions()
        local function translateEngineMouseSensitivityToGui(arg1): boolean | number -- Luacid: Inlined by compiler; 3 call sites recovered
            local var16 = arg1 <= 1 and math.floor((arg1 - 0.2) / 0.16 + 0.5) or math.floor((arg1 + 2) / 0.6 + 0.5)

            return if arg1 <= 0.2 then 0 else var16
        end

        local function translateGuiMouseSensitivityToEngine(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
            local var16 = arg1 <= 5 and 0.16 * arg1 + 0.2 or 0.6 * arg1 - 2
            return if var16 <= 0.2 then 0.2 else var16
        end

        local var16 = translateEngineMouseSensitivityToGui(GameSettings.MouseSensitivity)

        local bool33 = true
        tostring(GameSettings.MouseSensitivityFirstPerson.X)

        local var17 = var12
        local var18 = var12
        local var19 = var12
        local mouseAdvancedFrame, mouseAdvancedLabel, mouseAdvancedEntry = Utility:AddNewRow(var12, "Camera Sensitivity", "Slider", 10, var16)
        var17.MouseAdvancedFrame = mouseAdvancedFrame
        var18.MouseAdvancedLabel = mouseAdvancedLabel
        var19.MouseAdvancedEntry = mouseAdvancedEntry

        var12.MouseAdvancedFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.MouseAdvancedFrame
        tbl9[var12.MouseAdvancedFrame] = true

        var12.MouseAdvancedEntry.SliderFrame.Size = UDim2.new(
            var12.MouseAdvancedEntry.SliderFrame.Size.X.Scale,
            var12.MouseAdvancedEntry.SliderFrame.Size.X.Offset - 60 - 20,
            var12.MouseAdvancedEntry.SliderFrame.Size.Y.Scale,
            var12.MouseAdvancedEntry.SliderFrame.Size.Y.Offset - 6
        )
        var12.MouseAdvancedEntry.SliderFrame.Position = UDim2.new(
            var12.MouseAdvancedEntry.SliderFrame.Position.X.Scale,
            var12.MouseAdvancedEntry.SliderFrame.Position.X.Offset - 60 - 20,
            var12.MouseAdvancedEntry.SliderFrame.Position.Y.Scale,
            var12.MouseAdvancedEntry.SliderFrame.Position.Y.Offset
        )
        var12.MouseAdvancedLabel.ZIndex = 2
        var12.MouseAdvancedEntry:SetInteractable(true)

        local var23 = Create("TextBox")({
            Name = "CameraSensitivityTextBox",
            TextColor3 = Color3.new(1, 1, 1),
            BorderColor3 = Color3.new(0.8, 0.8, 0.8),
            BackgroundColor3 = Color3.new(0.2, 0.2, 0.2),
            Font = Theme.font(Enum.Font.SourceSans),
            TextSize = Theme.textSize(18),
            Size = UDim2.new(0, 60, 0.8, 0),
            Position = UDim2.new(1, 10, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            ZIndex = 3,
            Selectable = false,
            Parent = var12.MouseAdvancedEntry.SliderFrame,
            BorderSizePixel = 0
        })

        Create("UICorner")({ CornerRadius = Theme.DefaultCornerRadius, Parent = var23 })

        local function setMouseSensitivityText(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
            arg1 = math.floor(arg1 * 1000 + 0.5) / 1000
            local str1 = string.format("%.3f", arg1)

            local var24 = var23
            var24.Text = tostring(tonumber(str1))
        end

        setMouseSensitivityText(GameSettings.MouseSensitivityFirstPerson.X)

        var12.MouseAdvancedEntry:SetValue((translateEngineMouseSensitivityToGui(GameSettings.MouseSensitivityFirstPerson.X)))

        function clampMouseSensitivity(arg1)
            if arg1 < 0 then
                arg1 = -arg1
            end

            if arg1 > 100 then
                return 100
            end

            return if arg1 < 0.001 then 0.001 else arg1
        end

        function setMouseSensitivity(gamepadCameraSensitivity, mouseAdvancedEntry)
            if not bool33 then
                return
            end

            setCameraSensitivity(gamepadCameraSensitivity)

            bool33 = false

            if mouseAdvancedEntry ~= var12.MouseAdvancedEntry then
                var12.MouseAdvancedEntry:SetValue((translateEngineMouseSensitivityToGui(gamepadCameraSensitivity)))
            end

            setMouseSensitivityText(gamepadCameraSensitivity)
            bool33 = true
        end

        var23.FocusLost:connect(function()
            var12.MouseAdvancedEntry:SetInteractable(true)

            local var24 = tonumber((string.match(var23.Text, "([%d%.]+)")))

            if var24 then
                setMouseSensitivity(clampMouseSensitivity(var24), var23)
                return
            end
            setMouseSensitivity(GameSettings.MouseSensitivityFirstPerson.X, var23)
        end)

        var23.Focused:connect(function()
            var12.MouseAdvancedEntry:SetInteractable(false)
        end)

        var12.MouseAdvancedEntry.ValueChanged:connect(function(arg1)
            arg1 = translateGuiMouseSensitivityToEngine((clampMouseSensitivity(arg1)))

            setMouseSensitivity(arg1, var12.MouseAdvancedEntry)
        end)
    end

    local function createGamepadOptions()
        local function translateEngineGamepadSensitivityToGui(gamepadCameraSensitivity): boolean | number -- Luacid: Inlined by compiler; 1 call site recovered
            local var16 = gamepadCameraSensitivity <= 1 and math.floor((gamepadCameraSensitivity - 0.2) / 0.16 + 0.5)
                or math.floor((gamepadCameraSensitivity + 2) / 0.6 + 0.5)

            return if gamepadCameraSensitivity <= 0.2 then 0 else var16
        end
        local function translateGuiGamepadSensitivityToEngine(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
            local var16 = arg1 <= 5 and 0.16 * arg1 + 0.2 or 0.6 * arg1 - 2
            return if var16 <= 0.2 then 0.2 else var16
        end
        local var16 = translateEngineGamepadSensitivityToGui(GameSettings.GamepadCameraSensitivity)

        local var17 = var12
        local var18 = var12
        local var19 = var12
        local gamepadSensitivityFrame, gamepadSensitivityLabel, gamepadSensitivitySlider = Utility:AddNewRow(var12, "Camera Sensitivity", "Slider", 10, var16)
        var17.GamepadSensitivityFrame = gamepadSensitivityFrame
        var18.GamepadSensitivityLabel = gamepadSensitivityLabel
        var19.GamepadSensitivitySlider = gamepadSensitivitySlider

        var12.GamepadSensitivityFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.GamepadSensitivityFrame
        var12.GamepadSensitivitySlider.ValueChanged:connect(function(arg1)
            setCameraSensitivity((translateGuiGamepadSensitivityToEngine(arg1)))
        end)
    end

    local function createOverscanOption()
        local function func1()
            local settingsHub = require(RobloxGui.Modules.Settings.SettingsHub)

            local overscan = require(RobloxGui.Modules.Shell.Components.Overscan10ft.Overscan)
            local var16 = require(RobloxGui.Modules.Settings.Components.OverscanWrapper)(overscan)

            local roact = require(CorePackages.Packages.Roact)
            local var17 = nil

            local tbl10 = {
                onUnmount = function()
                    if var17 then
                        roact.unmount(var17)

                        ContextActionService:UnbindCoreAction("RbxStopOverscanMovement")
                        settingsHub:SetVisibility(true, true)
                    end
                end,
                ImageVisible = false,
                BackgroundTransparency = 0.2
            }

            settingsHub:SetVisibility(false, true)

            ContextActionService:BindCoreAction("RbxStopOverscanMovement", function() end, false, Enum.UserInputType.Gamepad1, Enum.UserInputType.Gamepad2, Enum.UserInputType.Gamepad3, Enum.UserInputType.Gamepad4)

            local element = roact.createElement(var16, tbl10)
            var17 = roact.mount(element, RobloxGui, tostring(var16))
        end

        local var16, var17, var18 = Utility:MakeStyledButton("AdjustButton", "Adjust", UDim2.new(0, 300, 1, -20), func1, var12)
        var17.Font = Theme.font(Enum.Font.SourceSans)
        var16.Position = UDim2.new(1, -400, 0, 12)
        var16.Size = UDim2.new(0, 300, 0, 40)
        var16.Position = UDim2.new(1, -400, 0.5, 0)
        var16.AnchorPoint = Vector2.new(0, 0.5)

        if RunService:IsStudio() then
            var16.Selectable = false
            var16.Active = false
            var16.Enabled.Value = false
            var17.TextColor3 = Color3.fromRGB(100, 100, 100)
        end

        local var19 = Utility:AddNewRowObject(var12, "Safe Zone", var16)
        var19.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.OverscanAdjustButton
        var18(var19)
    end

    local function createDeveloperConsoleOption()
        local function makeDevConsoleOption()
            local function onOpenDevConsole()
                local devConsoleMaster = require(script.Parent.Parent.Parent.DevConsoleMaster)
                if not devConsoleMaster then
                    return
                end

                devConsoleMaster:SetVisibility(true)

                local settingsHub = require(script.Parent.Parent.SettingsHub)
                if settingsHub then
                    settingsHub:SetVisibility(false)
                end
                reportSettingsChangeForAnalytics("dev_console", "", "pressed")
            end

            if bool23 then
                local var16, var17, var18 = Utility:MakeStyledButton("DevConsoleButton", "Open", UDim2.new(1, 0, 1, -20), onOpenDevConsole, var12)

                var17.Font = Theme.font(Enum.Font.SourceSans)
                var16.Size = UDim2.new(0.6, -10, 0, 35)
                var16.Position = UDim2.new(0.4, 10, 0.5, 0)
                var16.AnchorPoint = Vector2.new(0, 0.5)

                local var19 = Utility:AddNewRowObject(var12, "Developer Console", var16, nil, true)
                var19.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.DeveloperConsoleButton
                var18(var19)
                return
            end
            local var16, var17, var18 = Utility:MakeStyledButton("DevConsoleButton", "Open", UDim2.new(0, 300, 1, -20), onOpenDevConsole, var12)

            var17.Font = Theme.font(Enum.Font.SourceSans)
            var16.Size = UDim2.new(0.6, -10, 0, 35)
            var16.Position = UDim2.new(1, -400, 0.5, 0)
            var16.AnchorPoint = Vector2.new(0, 0.5)

            local var19 = Utility:AddNewRowObject(var12, "Developer Console", var16)
            var19.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.DeveloperConsoleButton
            var18(var19)
        end

        if RunService:IsStudio() then
            makeDevConsoleOption()
            return
        end
        spawn(function()
            if PlayerPermissionsModule.CanPlayerManagePlaceAsync(Players.LocalPlayer) then
                makeDevConsoleOption()
            end
        end)
    end

    local function createUiToggleOptions()
        if not (bool22 or bool21) then
            local var16 = var12
            local var17 = var12
            local var18 = var12
            local uiToggleRow, uiToggleFrame, uiToggleSelector = Utility:AddNewRow(var12, "BillboardGui Visibility", "Selector", { "All visible", "Hide nameplates/bubble chat" }, 1)
            var16.uiToggleRow = uiToggleRow
            var17.uiToggleFrame = uiToggleFrame
            var18.uiToggleSelector = uiToggleSelector

            var12.uiToggleRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.UiToggleRow

            var12.uiToggleSelector.IndexChanged:connect(function(_)
                GuiService:ToggleGuiIsVisibleIfAllowed(Enum.GuiType.PlayerNameplates)
            end)

            return
        end

        local tbl10 = {
            {
                label = "Custom",
                type = Enum.GuiType.Custom,
                layoutOrderKey = "UiToggleRowCustom"
            },
            {
                label = "CustomBillboards",
                type = Enum.GuiType.CustomBillboards,
                layoutOrderKey = "UiToggleRowBillboards"
            },
            {
                label = "PlayerNameplates",
                type = Enum.GuiType.PlayerNameplates,
                layoutOrderKey = "UiToggleRowNameplates"
            }
        }

        local var16 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local var17 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

        var12.uiToggleSelectors = {}

        for _, value in tbl10 do
            local var18 = RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.GuiVisibility.ShowGuiType", { GuiType = value.label })

            local row, frame, selector = Utility:AddNewRow(var12, var18, "Selector", { var16, var17 }, 1)
            row.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER[value.layoutOrderKey]

            selector.IndexChanged:Connect(function(arg1)
                if (if GuiService:GetGuiIsVisible(value.type) then 1 else 2) ~= arg1 then
                    GuiService:ToggleGuiIsVisibleIfAllowed(value.type)
                end
            end)

            local uiToggleSelectors = var12.uiToggleSelectors
            local label = value.label
            uiToggleSelectors[label] = {
                label = var18,
                type = value.type,
                row = row,
                frame = frame,
                selector = selector
            }
        end

        local var18 = RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.GuiVisibility.Freecam")
        local var19 = var12
        local var20 = var12
        local var21 = var12
        local freecamRow, freecamFrame, freecamSelector = Utility:AddNewRow(var12, var18, "Selector", { var17, var16 }, 1)
        var19.freecamRow = freecamRow
        var20.freecamFrame = freecamFrame
        var21.freecamSelector = freecamSelector

        var12.freecamRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.FreecamToggleRow

        var12.freecamSelector.IndexChanged:Connect(function(arg1)
            local bool33 = arg1 == 2
            local freecamScript = LocalPlayer:FindFirstChild("FreecamScript", true)
            if not freecamScript then
                warn("Freecam not present")
                return
            end

            freecamScript:SetAttribute("FreecamEnabled", bool33)
        end)
    end

    local function updateUiToggleSelection()
        if not bool22 and not bool21 then
            if not var12.uiToggleSelector then
                return
            end

            local num1 = if GuiService:GetGuiIsVisible(Enum.GuiType.PlayerNameplates) then 1 else 2

            if num1 == var12.uiToggleSelector:GetSelectedIndex() then
                return
            end

            var12.uiToggleSelector:SetSelectionIndex(num1)
            return
        end

        if not var12.uiToggleSelectors then
            return
        end

        for _, uiToggleSelector in var12.uiToggleSelectors do
            local num1 = if GuiService:GetGuiIsVisible(uiToggleSelector.type) then 1 else 2

            if num1 ~= uiToggleSelector.selector:GetSelectedIndex() then
                uiToggleSelector.selector:SetSelectionIndex(num1)
            end
        end

        local freecamScript = LocalPlayer:FindFirstChild("FreecamScript", true)
        if freecamScript then
            local num1 = if freecamScript:GetAttribute("FreecamEnabled") then 2 else 1
            var12.freecamSelector:SetSelectionIndex(num1)
        end
    end

    local function isValidDeviceList(arg1, arg2, arg3) -- Luacid: Inlined by compiler; 2 call sites recovered
        return arg1 and arg2 and arg3 and #arg1 > 0 and arg3 > 0 and arg3 <= #arg1 and #arg1 == #arg2
    end

    local function SwitchOutputDevice(name: string, guid: string) -- Luacid: Inlined by compiler; 1 call site recovered
        SoundService:SetOutputDevice(name, guid)
        var11:info("[SwitchOutputDevice] Setting SS Speaker Device To {} {}", name, guid)
    end

    local function createDeviceOptions(str1: string)
        local var16 = var12[str1 .. "DeviceIndex"] or 0
        local var17 = var12[str1 .. "DeviceNames"] or {}
        local var18 = var12[str1 .. "DeviceGuids"] or {}

        local var19 = str1 == "Input" and RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.InputDevice")
            or RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.OutputDevice")
        local var20 = var12
        local var21 = str1 .. "DeviceFrame"
        local var22 = var12
        local var23 = str1 .. "DeviceSelector"
        local var24, var25, var26 = Utility:AddNewRow(var12, var19, "Selector", var17, var16)
        var20[var21] = var24
        _ = var25
        var22[var23] = var26

        var12[str1 .. "DeviceFrame"].LayoutOrder = str1 == "Input" and SETTINGS_MENU_LAYOUT_ORDER.DeviceFrameInput or SETTINGS_MENU_LAYOUT_ORDER.DeviceFrameOutput

        local var27 = var12
        local var28 = str1 .. "DeviceInfo"
        var27[var28] = {
            Name = if var16 > 0 then var17[var16] or nil else nil,
            Guid = if var16 > 0 then var18[var16] or nil else nil
        }

        var12[str1 .. "PrevDeviceName"] = var12[str1 .. "DeviceInfo"].Name

        local num1 = 0
        local fIntVoiceChatDeviceChangeDebounceDelay = GetFIntVoiceChatDeviceChangeDebounceDelay()
        var12[str1 .. "DeviceSelector"].IndexChanged:connect(function(arg1)
            if var12[str1 .. "DeviceInfo"].Name == var12[str1 .. "DeviceNames"][arg1]
                and var12[str1 .. "DeviceInfo"].Guid == var12[str1 .. "DeviceGuids"][arg1]
            then
                return
            end

            local var29 = num1 + 1
            num1 = var29
            wait(fIntVoiceChatDeviceChangeDebounceDelay)
            if var29 ~= num1 then
                return
            end

            num1 = 0
            var12[str1 .. "DeviceInfo"] = {
                Name = var12[str1 .. "DeviceNames"][arg1],
                Guid = var12[str1 .. "DeviceGuids"][arg1]
            }

            local name = var12[str1 .. "DeviceInfo"].Name
            local guid = var12[str1 .. "DeviceInfo"].Guid

            if var12.VoiceChatOptionsEnabled then
                default3:SwitchDevice(str1, name, guid)
            else
                SwitchOutputDevice(name, guid)
            end

            if GetFFlagEnableCrossExpVoice() then
                var11:debug("[GameSettings] Changing {} device to {} {} ", str1, name, guid)
                if str1 == "Input" then
                    default4:changeInputDevice(name, guid)
                else
                    default4:changeOutputDevice(name, guid)
                end
            end
            reportSettingsChangeForAnalytics(str1, var12[str1 .. "PrevDeviceName"], name)
            var12[str1 .. "PrevDeviceName"] = name
        end)
    end

    local function createBadgeVisibilityOptions() -- Luacid: Inlined by compiler; 1 call site recovered
        spawn(function()
            local num1 = if PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(LocalPlayer) then 1 else 2

            local var16 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Show")
            local var17 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Hide")
            local var18 = if bool27 then RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.MyBadges") else RobloxTranslator:FormatByKey("Feature.SettingsHub.GameSettings.DisplayBadges")
            local var19 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Description.PeoplesNames")
            local var20 = var12
            local var21 = var12
            local var22 = var12
            local badgeVisibleRow, badgeVisibleFrame, badgeVisibleSelector = Utility:AddNewRow(var12, var18, "Selector", { var17, var16 }, num1, nil, var19)
            var20.badgeVisibleRow = badgeVisibleRow
            var21.badgeVisibleFrame = badgeVisibleFrame
            var22.badgeVisibleSelector = badgeVisibleSelector

            var12.badgeVisibleRow.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.BadgeVisibilityFrame

            var12.badgeVisibleSelector.IndexChanged:connect(function(arg1)
                GameSettings.BadgeVisible = arg1 == 2
                PlayerPermissionsModule.SetPlayerInExperienceNameEnabled(LocalPlayer, arg1 == 1)
            end)
        end)
    end

    local function createChatModerationOptions()
        local var16 = var12
        local var17 = var12
        local chatModerationFrame, var19, chatModerationSelector = Utility:AddNewRow(
            var12,
            var2:Format("CoreScripts.InGameMenu.GameSettings.ReadOnlyView"),
            "Selector",
            { var2:Format("InGame.CommonUI.Label.Off"), var2:Format("InGame.CommonUI.Label.On") },
            1,
            nil,
            var2:Format("CoreScripts.InGameMenu.GameSettings.ReadOnlyViewDescription")
        )
        var16.ChatModerationFrame = chatModerationFrame
        _ = var19
        var17.ChatModerationSelector = chatModerationSelector

        var12.ChatModerationFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ChatModerationFrame
        var12.ChatModerationFrame.Visible = false

        local var21 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetChatModerationStore(false)

        var12.ChatModerationDisposeEffect = Signals.createEffect(function(arg1)
            var12.ChatModerationFrame.Visible = var21.getIsSettingVisible(arg1)

            local num1 = if var21.getIsSettingEnabled(arg1) then 2 else 1
            if var12.ChatModerationSelector:GetSelectedIndex() ~= num1 then
                var12.ChatModerationSelector:SetSelectionIndex(num1)
            end
        end)
        var12.ChatModerationSelector.IndexChanged:connect(function(arg1)
            local bool33 = arg1 == 2
            var21.setIsSettingEnabled(bool33)
            reportSettingsChangeForAnalytics("moderate_chat", not bool33, bool33)
        end)

        var21.initialize()
    end

    local function createAIRephraseSettingOptions()
        local var16 = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AIRephraseMessages")
        local var17 = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AIRephraseMessagesDescription")
        local var18 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local var19 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

        local var20 = var12
        local var21 = var12
        local aiRephraseFrame, var23, aiRephraseSelector = Utility:AddNewRow(var12, var16, "Selector", { var19, var18 }, 1, nil, var17)
        var20.AIRephraseFrame = aiRephraseFrame
        _ = var23
        var21.AIRephraseSelector = aiRephraseSelector

        var12.AIRephraseFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AIRephraseFrame
        var12.AIRephraseFrame.Visible = false

        local var25 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetUserChatSettingsStore.getAIRephraseSettingStore(false)
        local fIntDebounceAiRephraseSettingDelay = GetFIntDebounceAIRephraseSettingDelay()
        local bool33 = fIntDebounceAiRephraseSettingDelay > 0
        local num1 = if var25.getIsSettingEnabled(false) then 2 else 1

        var12.AIRephraseDisposeEffect = Signals.createEffect(function(arg1)
            var12.AIRephraseFrame.Visible = var25.getIsSettingVisible(arg1)

            local num2 = if var25.getIsSettingEnabled(arg1) then 2 else 1
            if var12.AIRephraseSelector:GetSelectedIndex() ~= num2 then
                num1 = num2
                var12.AIRephraseSelector:SetSelectionIndex(num2)
            end
        end)

        local function func1(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
            if arg1 == num1 then
                return
            end
            local bool34 = arg1 == 2

            task.spawn(function()
                if TextChatService:OnUserChatSettingUpdateAsync("allowAIRephrase", if bool34 then "Enabled" else "Disabled") then
                    var25.setIsSettingEnabled(bool34)
                    num1 = arg1
                    reportSettingsChangeForAnalytics("ai_rephrase", not bool34, bool34)
                    return
                end
                var12.AIRephraseSelector:SetSelectionIndex(num1)
            end)
        end

        if not bool28 then
            var12.AIRephraseSelector.IndexChanged:connect(
                if bool33 then ThrottleFunctionCall(fIntDebounceAiRephraseSettingDelay, func1) else func1
            )
            return
        end

        if not bool33 then
            var12.AIRephraseSelector.IndexChanged:connect(func1)
            return
        end

        local var26 = nil
        var12.AIRephraseSelector.IndexChanged:connect(function(arg1)
            if var26 then
                task.cancel(var26)
            end
            var26 = task.delay(fIntDebounceAiRephraseSettingDelay, function()
                var26 = nil
                func1(arg1)
            end)
        end)
    end
    local function createChatSummariesSettingOptions()
        local var16 = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.ChatSummaries")
        local var17 = RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.ChatSummariesDescription")
        local var18 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local var19 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

        local var20 = var12
        local var21 = var12
        local chatSummariesFrame, var23, chatSummariesSelector = Utility:AddNewRow(var12, var16, "Selector", { var19, var18 }, 1, nil, var17)
        var20.ChatSummariesFrame = chatSummariesFrame
        _ = var23
        var21.ChatSummariesSelector = chatSummariesSelector

        var12.ChatSummariesFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ChatSummariesFrame
        var12.ChatSummariesFrame.Visible = false

        local var25 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetUserChatSettingsStore.getChatSummariesSettingStore(false)
        local fIntDebounceChatSummariesSettingDelay = GetFIntDebounceChatSummariesSettingDelay()
        local bool33 = fIntDebounceChatSummariesSettingDelay > 0
        local num1 = if var25.getIsSettingEnabled(false) then 2 else 1

        var12.ChatSummariesDisposeEffect = Signals.createEffect(function(arg1)
            var12.ChatSummariesFrame.Visible = var25.getIsSettingVisible(arg1)

            local num2 = if var25.getIsSettingEnabled(arg1) then 2 else 1
            if var12.ChatSummariesSelector:GetSelectedIndex() ~= num2 then
                num1 = num2
                var12.ChatSummariesSelector:SetSelectionIndex(num2)
            end
        end)

        local function func1(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
            if arg1 == num1 then
                return
            end
            local bool34 = arg1 == 2

            task.spawn(function()
                if TextChatService:OnUserChatSettingUpdateAsync("AllowThirdPartySummary", if bool34 then "Enabled" else "Disabled") then
                    var25.setIsSettingEnabled(bool34)
                    num1 = arg1
                    reportSettingsChangeForAnalytics("chat_summaries", not bool34, bool34)
                    return
                end
                var12.ChatSummariesSelector:SetSelectionIndex(num1)
            end)
        end

        if not bool33 then
            var12.ChatSummariesSelector.IndexChanged:connect(func1)
            return
        end

        local var26 = nil
        var12.ChatSummariesSelector.IndexChanged:connect(function(arg1)
            if var26 then
                task.cancel(var26)
            end
            var26 = task.delay(fIntDebounceChatSummariesSettingDelay, function()
                var26 = nil
                func1(arg1)
            end)
        end)
    end
    local function createVoiceTypingModeSettingOptions()
        local tbl10 = { "standard", "continuous" }

        local function formatWithFallback(str1: string, str2: string) -- Luacid: unused: defined but never referenced
            local success, result = pcall(function()
                return var2:Format(str1)
            end)
            if success then
                return result
            end

            var11:debug("[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}", str1)
            return str2
        end

        local var16 = var12
        local var17 = var12
        local var18 = Utility
        local var19 = var12
        local str1 = "CoreScripts.InGameMenu.GameSettings.VoiceTypingMode"

        local success, result = pcall(function()
            return var2:Format(str1)
        end)
        if not success then
            var11:debug(
                "[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}",
                "CoreScripts.InGameMenu.GameSettings.VoiceTypingMode"
            )
            result = "Voice typing mode"
        end

        local str2 = "Selector"
        local str3 = "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeStandard"

        local success2, result2 = pcall(function()
            return var2:Format(str3)
        end)
        if not success2 then
            var11:debug(
                "[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}",
                "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeStandard"
            )
            result2 = "Manual Send"
        end

        local str4 = "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeContinuous"

        local success3, result3 = pcall(function()
            return var2:Format(str4)
        end)
        if not success3 then
            var11:debug(
                "[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}",
                "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeContinuous"
            )
            result3 = "Auto Send"
        end

        local tbl11 = { result2, result3 }
        local voiceTypingModeFrame, var21, voiceTypingModeSelector = var18:AddNewRow(var19, result, str2, tbl11, 1)
        var16.VoiceTypingModeFrame = voiceTypingModeFrame
        _ = var21
        var17.VoiceTypingModeSelector = voiceTypingModeSelector

        var12.VoiceTypingModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VoiceTypingModeFrame

        local var23 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetDictationModeSettingStore(false)

        var12.VoiceTypingModeDisposeEffect = Signals.createEffect(function(arg1)
            local num1 = table.find(tbl10, var23.getMode(arg1)) or 1
            if var12.VoiceTypingModeSelector:GetSelectedIndex() ~= num1 then
                var12.VoiceTypingModeSelector:SetSelectionIndex(num1)
            end
        end)

        var12.VoiceTypingModeSelector.IndexChanged:connect(function(arg1)
            local mode = var23.getMode(false)
            local var24 = tbl10[arg1]
            if var24 == nil or var24 == mode then
                return
            end
            var23.setMode(var24)
            reportSettingsChangeForAnalytics("voice_typing_mode", mode, var24)
        end)
    end

    local function createChatNotificationsSettingOptions()
        local toastNotification = require(CorePackages.Workspace.Packages.ToastNotification)
        local default5 = toastNotification.ToastNotificationSnoozeManager.default
        local notificationGroups = toastNotification.NotificationGroups
        local toastNotificationTypeModule = toastNotification.ToastNotificationTypeModule
        local notificationSnoozedSignal = toastNotification.Signals.NotificationSnoozedSignal
        local notificationTypeEnum = toastNotificationTypeModule.NotificationTypeEnum
        local snoozeActionEnum = toastNotificationTypeModule.SnoozeActionEnum

        local tbl10 = { Off = 1, On = 2 }

        local var16 = RobloxTranslator:FormatByKey("Feature.Chat.Label.InGameFriendsChatNotifications")
        local var17 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.On")
        local var18 = RobloxTranslator:FormatByKey("InGame.CommonUI.Label.Off")

        local function getSelectorIndex(): number -- Luacid: unused: defined but never referenced
            return if default5:isSnoozedNotificationType(notificationTypeEnum.ChatNewMessage) then 1 else 2
        end

        local num1 = if default5:isSnoozedNotificationType(notificationTypeEnum.ChatNewMessage) then tbl10.Off else tbl10.On
        local var19 = var12
        local var20 = var12
        local chatNotificationsFrame, var22, chatNotificationsSelector = Utility:AddNewRow(var12, var16, "Selector", { var18, var17 }, num1)
        var19.ChatNotificationsFrame = chatNotificationsFrame
        _ = var22
        var20.ChatNotificationsSelector = chatNotificationsSelector

        var12.ChatNotificationsFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ChatNotificationsFrame

        var12.ChatNotificationsSelector.IndexChanged:connect(function(arg1)
            if arg1 == num1 then
                return
            end

            local bool33 = num1 == 2
            local bool34 = arg1 == 2
            num1 = arg1

            if bool34 then
                default5:unmuteNotification(
                    {
                        notificationType = notificationGroups.ChatLandingNotificationsGroup,
                        context = "InGameSettings"
                    }
                )
            else
                default5:snoozeNotification({
                    notificationType = notificationGroups.ChatLandingNotificationsGroup,
                    durationMinutes = -1,
                    context = "InGameSettings"
                })
            end

            reportSettingsChangeForAnalytics("chat_notifications", bool33, bool34)
        end)

        notificationSnoozedSignal:connect(function(arg1)
            if arg1.notificationType ~= notificationTypeEnum.ChatNewMessage then
                return
            end

            local num2 = if arg1.actionType == snoozeActionEnum.Mute then 1 else 2

            if var12.ChatNotificationsSelector:GetSelectedIndex() ~= num2 then
                num1 = num2
                var12.ChatNotificationsSelector:SetSelectionIndex(num2)
            end
        end)

        var12.Displayed.Event:Connect(function()
            local num2 = if default5:isSnoozedNotificationType(notificationTypeEnum.ChatNewMessage) then tbl10.Off else tbl10.On

            if var12.ChatNotificationsSelector:GetSelectedIndex() ~= num2 then
                num1 = num2
                var12.ChatNotificationsSelector:SetSelectionIndex(num2)
            end
        end)
    end

    local function createCameraDeviceOptions()
        local cameraDeviceIndex = var12.CameraDeviceIndex or 1
        local cameraDeviceNames = var12.CameraDeviceNames or {}
        local var16 = var12.CameraDeviceGuids or {}

        local var17 = var12
        local var18 = var12
        local cameraDeviceFrame, var20, cameraDeviceSelector = Utility:AddNewRow(var12, var10, "Selector", cameraDeviceNames, cameraDeviceIndex)
        var17.CameraDeviceFrame = cameraDeviceFrame
        _ = var20
        var18.CameraDeviceSelector = cameraDeviceSelector

        var12.CameraDeviceFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.CameraDeviceFrame

        local var22 = var12
        var22.CameraDeviceInfo = {
            Name = if cameraDeviceIndex > 0 then cameraDeviceNames[cameraDeviceIndex] or nil else nil,
            Guid = cameraDeviceIndex > 0 and var16[cameraDeviceIndex] or nil
        }

        var12.prevCameraDeviceName = var12.CameraDeviceInfo.Name

        var12.CameraDeviceSelector.IndexChanged:connect(function(arg1)
            if var12.CameraDeviceInfo.Name == var12.CameraDeviceNames[arg1]
                and var12.CameraDeviceInfo.Guid == var12.CameraDeviceGuids[arg1]
            then
                return
            end

            var12.CameraDeviceInfo = {
                Name = var12.CameraDeviceNames[arg1],
                Guid = var12.CameraDeviceGuids[arg1]
            }

            local guid = var12.CameraDeviceInfo.Guid
            var11:info("Changed webcam to: {}", guid)
            UserGameSettings.DefaultCameraID = guid
            reportSettingsChangeForAnalytics("video_camera", var12.prevCameraDeviceName or "None", var12.CameraDeviceInfo.Name)

            var12.prevCameraDeviceName = var12.CameraDeviceInfo.Name
        end)
    end

    local function updateAudioDevices(str1: string)
        local success, result, result2, result3 = pcall(function()
            if str1 == "Input" then
                return SoundService:GetInputDevices()
            end
            return SoundService:GetOutputDevices()
        end)

        if success and isValidDeviceList(result, result2, result3) then
            if result2[1] == "" then
                result[1] = var2:Format("CoreScripts.InGameMenu.GameSettings.Default") .. " (" .. result[1] .. ")"
            end

            var12[str1 .. "DeviceNames"] = result
            var12[str1 .. "DeviceGuids"] = result2
            var12[str1 .. "DeviceIndex"] = result3
        else
            if GetFFlagVoiceChatUILogging() then
                var11:warning("Errors in get {} device info", str1)
            end
            var12[str1 .. "DeviceNames"] = {}
            var12[str1 .. "DeviceGuids"] = {}
            var12[str1 .. "DeviceIndex"] = 0
        end

        if not var12[str1 .. "DeviceSelector"] then
            createDeviceOptions(str1)
            return
        end
        var12[str1 .. "DeviceSelector"]:UpdateOptions(result)
        var12[str1 .. "DeviceSelector"]:SetSelectionIndex(result3)
    end

    local function updateVoiceChatDevices(str1: string)
        if str1 ~= "Input" and str1 ~= "Output" and GetFFlagVoiceChatUILogging() then
            var11:warning("{} is not supported in VoiceChat devices", str1)
        end

        local success, result, result2, result3 = pcall(function()
            if str1 == "Input" then
                return SoundService:GetInputDevices()
            end
            return SoundService:GetOutputDevices()
        end)

        if success and isValidDeviceList(result, result2, result3) then
            if result2[1] == "" then
                result[1] = var2:Format("CoreScripts.InGameMenu.GameSettings.Default") .. " (" .. result[1] .. ")"
            end

            var12[str1 .. "DeviceNames"] = result
            var12[str1 .. "DeviceGuids"] = result2
            var12[str1 .. "DeviceIndex"] = result3
        else
            if GetFFlagVoiceChatUILogging() then
                if #result > 0 then
                    var11:warning("Errors in get {} device info success: {}", str1, success)
                else
                    var11:warning("Empty deviceNames list for {}", str1)
                end
            end
            var12[str1 .. "DeviceNames"] = {}
            var12[str1 .. "DeviceGuids"] = {}
            var12[str1 .. "DeviceIndex"] = 0
        end

        if not var12[str1 .. "DeviceSelector"] then
            createDeviceOptions(str1)
        else
            var12[str1 .. "DeviceSelector"]:UpdateOptions(result)
            var12[str1 .. "DeviceSelector"]:SetSelectionIndex(result3)
        end

        if not var12[str1 .. "DeviceFrame"] then
            return
        end

        if #result > 0 then
            var12[str1 .. "DeviceFrame"].Visible = true
            return
        end
        var12[str1 .. "DeviceFrame"].Visible = false
    end

    local function updateCameraDevices()
        local cameraDevices = VideoCaptureService:GetCameraDevices()
        local cameraDeviceNames = {}
        local cameraDeviceGuids = {}
        local num1 = 1
        table.insert(cameraDeviceNames, var9)
        table.insert(cameraDeviceGuids, "{DefaultDeviceGuid}")
        for k, value in pairs(cameraDevices) do
            if k == UserGameSettings.DefaultCameraID then
                num1 = #cameraDeviceNames + 1
            end
            table.insert(cameraDeviceNames, value)
            table.insert(cameraDeviceGuids, k)
        end

        var12.CameraDeviceNames = cameraDeviceNames
        var12.CameraDeviceGuids = cameraDeviceGuids
        var12.CameraDeviceIndex = 0

        if not var12.CameraDeviceSelector then
            createCameraDeviceOptions()
        else
            var12.CameraDeviceSelector:UpdateOptions(cameraDeviceNames)
        end
        var12.CameraDeviceSelector:SetSelectionIndex(num1)
    end

    local connection = nil
    local connection2 = nil

    local function updateAudioOptions()
        if var12.VoiceChatOptionsEnabled then
            updateVoiceChatDevices("Input")
            updateVoiceChatDevices("Output")
            return
        end
        if GetFFlagEnableCrossExpVoice() and default4:getIsConnected() then
            updateAudioDevices("Input")
        end
        updateAudioDevices("Output")
    end

    local function setupDeviceChangedListener() -- Luacid: Inlined by compiler; 1 call site recovered
        if not SoundService.DeviceListChanged then
            return
        end

        connection = SoundService.DeviceListChanged:Connect(function()
            if var12.PageOpen then
                updateAudioOptions()
            end
        end)
    end

    local function setupVideoCameraDeviceChangedListener() -- Luacid: Inlined by compiler; 2 call sites recovered
        if not VideoCaptureService.DevicesChanged then
            return
        end

        connection2 = VideoCaptureService.DevicesChanged:Connect(function()
            if var12.PageOpen then
                updateCameraDevices()
            end
        end)
    end

    local function teardownDeviceChangedListener() -- Luacid: Inlined by compiler; 1 call site recovered
        if SoundService.DeviceListChanged and connection then
            connection:Disconnect()
        end
    end

    local function teardownVideoCameraDeviceChangedListener() -- Luacid: Inlined by compiler; 1 call site recovered
        if VideoCaptureService.DevicesChanged and connection2 then
            connection2:Disconnect()
            connection2 = nil
        end
    end

    local connection3 = nil
    local connection4 = nil
    local connection5 = nil

    local function setupUIScaleViewportChangedListener()
        if not engineFeature3 then
            return
        end

        if FFlagUIScaleEngineOptions and not connection3 then
            local num1 = 0
            connection3 = RunService.Heartbeat:Connect(function(deltaTime: number)
                num1 += deltaTime
                if num1 >= 0.1 and var12.PageOpen then
                    num1 = 0
                    refreshUIScaleRows()
                end
            end)
        end

        local function rebindToCurrentCamera()
            if connection4 then
                connection4:Disconnect()
                connection4 = nil
            end
            local currentCamera = workspace.CurrentCamera
            if not currentCamera then
                return
            end
            connection4 = currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
                if not var12.PageOpen then
                    return
                end

                if FFlagUIScaleEngineOptions then
                    refreshUIScaleRows()
                    return
                end

                createUIScaleOptions()
            end)
        end
        rebindToCurrentCamera()

        connection5 = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(rebindToCurrentCamera)
    end

    local function teardownUIScaleViewportChangedListener() -- Luacid: Inlined by compiler; 1 call site recovered
        if connection3 then
            connection3:Disconnect()
            connection3 = nil
        end
        if connection4 then
            connection4:Disconnect()
            connection4 = nil
        end
        if connection5 then
            connection5:Disconnect()
            connection5 = nil
        end

        var13 = nil
        var14 = nil
    end

    local function checkVoiceChatOptions() -- Luacid: Inlined by compiler; 1 call site recovered
        if default3:VoiceChatAvailable() then
            var12.VoiceChatOptionsEnabled = true
        end
    end

    local function updateInputDeviceVisibility() -- Luacid: unused: defined but never referenced
        local var16 = var12.VoiceChatOptionsEnabled or GetFFlagEnableCrossExpVoice() and default4:getIsConnected()
        if var12.InputDeviceFrame then
            var12.InputDeviceFrame.Visible = var16
        end
    end

    local bool33 = false
    local bool34 = not bool8 and nil

    local function syncSelectorToVoiceState(arg1) -- Luacid: Inlined by compiler; 5 call sites recovered
        local voiceConnectDisconnectSelector = var12.VoiceConnectDisconnectSelector
        if not voiceConnectDisconnectSelector then
            return
        end
        local voiceToggleDisplayState = default3:GetVoiceToggleDisplayState(arg1)
        local var16 = if voiceToggleDisplayState then tbl8[voiceToggleDisplayState] else nil

        if var16 and voiceConnectDisconnectSelector:GetSelectedIndex() ~= var16 then
            voiceConnectDisconnectSelector:SetSelectionIndex(var16)
        end
    end
    local function createVoiceChatSelector()
        if bool6 and var12.VoiceConnectDisconnectFrame and var12.VoiceConnectDisconnectSelector then
            return
        end

        local var16 = var2:Format("Feature.GameDetails.Label.VoiceChat")
        local var17 = var2:Format("Feature.SettingsHub.Label.Disconnected")
        local var18 = var2:Format("Feature.SettingsHub.Label.Connected")

        local num1 = if default3:VoiceChatEnded() then 1 else 2
        local var19 = var12
        local var20 = var12
        local voiceConnectDisconnectFrame, var22, voiceConnectDisconnectSelector = Utility:AddNewRow(var12, var16, "Selector", { var17, var18 }, num1)
        var19.VoiceConnectDisconnectFrame = voiceConnectDisconnectFrame
        _ = var22
        var20.VoiceConnectDisconnectSelector = voiceConnectDisconnectSelector

        var12.VoiceConnectDisconnectFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VoiceConnectDisconnectSelector

        local service = default3:getService()
        if var4 then
            syncSelectorToVoiceState(nil)

            var12.Displayed.Event:Connect(function()
                syncSelectorToVoiceState(nil)
            end)
        elseif service and not bool8 then
            service.StateChanged:Connect(function(arg1, arg2)
                if bool6 then
                    if arg1 == arg2 then
                        return
                    end

                    if arg2 == Enum.VoiceChatState.Joined and var12.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 2 then
                        var12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
                        return
                    end

                    if (arg2 == Enum.VoiceChatState.Ended or arg2 == Enum.VoiceChatState.Failed or arg2 == Enum.VoiceChatState.Idle)
                        and var12.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 1
                    then
                        var12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                    end
                else
                    if arg1 == arg2 then
                        return
                    end

                    if arg2 == Enum.VoiceChatState.Joined then
                        var12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
                        return
                    end

                    if default3:VoiceChatEnded() then
                        var12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                    end
                end
            end)
        end

        local num2 = num1

        local fIntDebounceDisconnectButtonDelay = GetFIntDebounceDisconnectButtonDelay()
        local bool35 = fIntDebounceDisconnectButtonDelay > 0

        local function func1(arg1)
            if arg1 == num2 then
                return
            end

            num2 = arg1

            if bool8 and bool34 then
                return
            end

            if FFlagVoiceRewarmTelemetry then
                local var24, var25, var26, var27 = default3:GetConnectDisconnectButtonAnalyticsData(arg1 == 2)
                default3.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId(
                    "clicked",
                    var24,
                    var25,
                    var26,
                    var27,
                    default3.joinVoiceButtonContext
                )
            else
                default3.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId(
                    "clicked",
                    default3:GetConnectDisconnectButtonAnalyticsData(arg1 == 2)
                )
            end

            if arg1 == 2 then
                default3.pendingConnectionSource = Constants2.VOICE_CONNECTION_SOURCE.SETTINGS_TOGGLE_ON
                default3:JoinVoice()
            elseif bool11 then
                local service2 = default3:getService()
                local bool36 = not (service2 == nil) and service2.VoiceChatState == Enum.VoiceChatState.Failed

                if not (default3:VoiceChatEnded() or bool36) then
                    default3.pendingDisconnectReason = Constants2.VOICE_DISCONNECT_REASON.USER_DISCONNECT
                    default3:Leave()
                end
            elseif not default3:VoiceChatEnded() then
                default3.pendingDisconnectReason = Constants2.VOICE_DISCONNECT_REASON.USER_DISCONNECT
                default3:Leave()
            end

            if not bool33 then
                return
            end

            task.spawn(function()
                task.wait(0.5)
                if arg1 ~= 1 then
                    var12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                end
            end)
        end

        if var4 then
            local function func2(arg1)
                default3:UserToggleVoice(arg1 == 2)

                if bool33 and arg1 ~= 1 then
                    task.delay(0.5, function()
                        var12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                    end)
                end
            end

            local func3 = if bool35 then ThrottleFunctionCall(fIntDebounceDisconnectButtonDelay, func2) else func2

            if bool12 and bool35 then
                func3 = debounce(func2, fIntDebounceDisconnectButtonDelay)
            end
            var12.VoiceConnectDisconnectSelector.IndexChanged:connect(function(arg1, arg2)
                if arg2 then
                    func3(arg1)
                end
            end)
        else
            local indexChanged = var12.VoiceConnectDisconnectSelector.IndexChanged
            if bool35 then
                func1 = ThrottleFunctionCall(fIntDebounceDisconnectButtonDelay, func1)
            end

            indexChanged:connect(func1)
        end

        if bool4 then
            var12.VoiceConnectDisconnectFrame.SelectionChanged:Connect(function(_, selectedCoreObject, arg1)
                if arg1
                    and selectedCoreObject
                    and selectedCoreObject.Parent
                    and selectedCoreObject.Parent.Name == var16 .. "Frame"
                    and arg1.Name == "ImageButton"
                    and var12.Active
                then
                    GuiService.SelectedCoreObject = selectedCoreObject
                end
            end)
        end

        default3:subscribe("OnStateChanged", function(_, voiceChatState)
            if var4 then
                syncSelectorToVoiceState(voiceChatState)
                return
            end

            if bool8 then
                bool34 = true
                if bool10 then
                    if voiceChatState == Enum.VoiceChatState.Joined and var12.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 2 then
                        var12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
                    end
                elseif voiceChatState == Enum.VoiceChatState.Joined then
                    var12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
                end
            end

            if bool10 then
                if voiceChatState == Enum.VoiceChatState.Failed and var12.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 1 then
                    var12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                end
            elseif voiceChatState == Enum.VoiceChatState.Failed then
                var12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
            end

            if not bool8 then
                return
            end

            if bool9 then
                task.defer(function()
                    bool34 = false
                end)

                return
            end

            bool34 = false
        end)

        default3:subscribe("OnRequestMicPermissionRejected", function()
            task.spawn(function()
                task.wait(0.5)
                bool33 = true
                if var4 then
                    syncSelectorToVoiceState(nil)
                    return
                end

                if bool8 then
                    bool34 = true
                end
                var12.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
                if not bool8 then
                    return
                end

                if bool9 then
                    task.defer(function()
                        bool34 = false
                    end)

                    return
                end

                bool34 = false
            end)
        end)
    end

    local function createVRComfortSettingOptions()
        local enumItems = Enum.VRComfortSetting:GetEnumItems()
        local tbl10 = {
            title = "CoreScripts.InGameMenu.PageTitle.VRComfortSettings",
            description = "CoreScripts.InGameMenu.GameSettings.ComfortSettingsDescription",
            ["Enum.VRComfortSetting.Comfort"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingComfort",
            ["Enum.VRComfortSetting.Normal"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingNormal",
            ["Enum.VRComfortSetting.Expert"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingExpert",
            ["Enum.VRComfortSetting.Custom"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingCustom",
            vignetteEnabled = "CoreScripts.InGameMenu.GameSettings.VignetteEnabled",
            steppedRotationEnabled = "CoreScripts.InGameMenu.GameSettings.VRSteppedRotationEnabled",
            thirdPersonFixedCamEnabled = "CoreScripts.InGameMenu.GameSettings.VRThirdPersonFixedCamEnabled",
            on = "InGame.CommonUI.Label.On",
            off = "InGame.CommonUI.Label.Off"
        }

        local tbl11 = ({})
        for i, enumItem in ipairs(enumItems) do
            tbl11[i] = var2:Format(tbl10[tostring(enumItem)])
        end

        local var16 = table.find(enumItems, GameSettings.VRComfortSetting)
        local var17 = var12
        local var18 = var12
        local var19 = var12
        local vrComfortSettingFrame, vrComfortSettingLabel, vrComfortSettingSelector = Utility:AddNewRow(
            var12,
            var2:Format("CoreScripts.InGameMenu.PageTitle.VRComfortSettings"),
            "Selector",
            tbl11,
            var16,
            nil,
            var2:Format("CoreScripts.InGameMenu.GameSettings.ComfortSettingsDescription")
        )
        var17.VRComfortSettingFrame = vrComfortSettingFrame
        var18.VRComfortSettingLabel = vrComfortSettingLabel
        var19.VRComfortSettingSelector = vrComfortSettingSelector

        var12.VRComfortSettingFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VRComfortSettingFrame

        local num1 = if GameSettings.VignetteEnabled then 1 else 2
        local var23 = var12
        local var24 = var12
        local var25 = var12
        local vrVignetteEnabledFrame, vrVignetteEnabledLabel, vrVignetteEnabledSelector = Utility:AddNewRow(
            var12,
            var2:Format("CoreScripts.InGameMenu.GameSettings.VignetteEnabled"),
            "Selector",
            { var2:Format("InGame.CommonUI.Label.On"), var2:Format("InGame.CommonUI.Label.Off") },
            num1
        )
        var23.VRVignetteEnabledFrame = vrVignetteEnabledFrame
        var24.VRVignetteEnabledLabel = vrVignetteEnabledLabel
        var25.VRVignetteEnabledSelector = vrVignetteEnabledSelector

        var12.VRVignetteEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VRVignetteEnabledFrame

        local num2 = if GameSettings.VRSmoothRotationEnabled then 2 else 1
        local var29 = var12
        local var30 = var12
        local var31 = var12
        local vrSteppedRotationEnabledFrame, vrSteppedRotationEnabledLabel, vrSteppedRotationEnabledSelector = Utility:AddNewRow(
            var12,
            var2:Format("CoreScripts.InGameMenu.GameSettings.VRSteppedRotationEnabled"),
            "Selector",
            { var2:Format("InGame.CommonUI.Label.On"), var2:Format("InGame.CommonUI.Label.Off") },
            num2
        )
        var29.VRSteppedRotationEnabledFrame = vrSteppedRotationEnabledFrame
        var30.VRSteppedRotationEnabledLabel = vrSteppedRotationEnabledLabel
        var31.VRSteppedRotationEnabledSelector = vrSteppedRotationEnabledSelector

        var12.VRSteppedRotationEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VRSteppedRotationEnabledFrame

        local num3 = if GameSettings.VRThirdPersonFollowCamEnabled then 2 else 1
        local var35 = var12
        local var36 = var12
        local var37 = var12
        local vrThirdPersonFixedCamEnabledFrame, vrThirdPersonFixedCamEnabledLabel, vrThirdPersonFixedCamEnabledSelector = Utility:AddNewRow(
            var12,
            var2:Format("CoreScripts.InGameMenu.GameSettings.VRThirdPersonFixedCamEnabled"),
            "Selector",
            { var2:Format("InGame.CommonUI.Label.On"), var2:Format("InGame.CommonUI.Label.Off") },
            num3
        )
        var35.VRThirdPersonFixedCamEnabledFrame = vrThirdPersonFixedCamEnabledFrame
        var36.VRThirdPersonFixedCamEnabledLabel = vrThirdPersonFixedCamEnabledLabel
        var37.VRThirdPersonFixedCamEnabledSelector = vrThirdPersonFixedCamEnabledSelector

        var12.VRThirdPersonFixedCamEnabledFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VRThirdPersonFixedCamEnabledFrame

        local function func1(vrComfortSetting)
            if vrComfortSetting == Enum.VRComfortSetting.Custom then
                var12.VRVignetteEnabledSelector:SetZIndex(2)
                var12.VRVignetteEnabledLabel.ZIndex = 2
                var12.VRVignetteEnabledSelector:SetInteractable(true)
                var12.VRSteppedRotationEnabledSelector:SetZIndex(2)
                var12.VRSteppedRotationEnabledLabel.ZIndex = 2
                var12.VRSteppedRotationEnabledSelector:SetInteractable(true)
                var12.VRThirdPersonFixedCamEnabledSelector:SetZIndex(2)
                var12.VRThirdPersonFixedCamEnabledLabel.ZIndex = 2
                var12.VRThirdPersonFixedCamEnabledSelector:SetInteractable(true)
                return
            end
            var12.VRVignetteEnabledSelector:SetZIndex(1)
            var12.VRVignetteEnabledLabel.ZIndex = 1
            var12.VRVignetteEnabledSelector:SetInteractable(false)
            var12.VRSteppedRotationEnabledSelector:SetZIndex(1)
            var12.VRSteppedRotationEnabledLabel.ZIndex = 1
            var12.VRSteppedRotationEnabledSelector:SetInteractable(false)
            var12.VRThirdPersonFixedCamEnabledSelector:SetZIndex(1)
            var12.VRThirdPersonFixedCamEnabledLabel.ZIndex = 1
            var12.VRThirdPersonFixedCamEnabledSelector:SetInteractable(false)
        end

        var12.VRComfortSettingSelector.IndexChanged:connect(function(arg1)
            local vrComfortSetting = enumItems[arg1]
            GameSettings.VRComfortSetting = vrComfortSetting
            func1(vrComfortSetting)
        end)
        func1(GameSettings.VRComfortSetting)

        var12.VRVignetteEnabledSelector.IndexChanged:connect(function(arg1)
            if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
                GameSettings.VignetteEnabledCustomOption = arg1 == 1
            end
        end)

        var12.VRSteppedRotationEnabledSelector.IndexChanged:connect(function(arg1)
            if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
                GameSettings.VRSmoothRotationEnabledCustomOption = arg1 == 2
            end
        end)

        var12.VRThirdPersonFixedCamEnabledSelector.IndexChanged:connect(function(arg1)
            if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
                GameSettings.VRThirdPersonFollowCamEnabledCustomOption = arg1 == 2
            end
        end)

        GameSettings:GetPropertyChangedSignal("VRComfortSetting"):Connect(function()
            local var41 = table.find(enumItems, GameSettings.VRComfortSetting)
            if var12.VRComfortSettingSelector:GetSelectedIndex() ~= var41 then
                var12.VRComfortSettingSelector:SetSelectionIndex(var41)
            end
        end)

        GameSettings:GetPropertyChangedSignal("VignetteEnabled"):Connect(function()
            local num4 = if GameSettings.VignetteEnabled then 1 else 2
            if var12.VRVignetteEnabledSelector:GetSelectedIndex() ~= num4 then
                var12.VRVignetteEnabledSelector:SetSelectionIndex(num4)
            end
        end)

        GameSettings:GetPropertyChangedSignal("VRSmoothRotationEnabled"):Connect(function()
            local num4 = if GameSettings.VRSmoothRotationEnabled then 2 else 1
            if var12.VRSteppedRotationEnabledSelector:GetSelectedIndex() ~= num4 then
                var12.VRSteppedRotationEnabledSelector:SetSelectionIndex(num4)
            end
        end)

        GameSettings:GetPropertyChangedSignal("VRThirdPersonFollowCamEnabled"):Connect(function()
            local num4 = if GameSettings.VRThirdPersonFollowCamEnabled then 2 else 1
            if var12.VRThirdPersonFixedCamEnabledSelector:GetSelectedIndex() ~= num4 then
                var12.VRThirdPersonFixedCamEnabledSelector:SetSelectionIndex(num4)
            end
        end)
    end

    local function createVRSafetyBubbleModeOptions()
        local enumItems = Enum.VRSafetyBubbleMode:GetEnumItems()
        local tbl10 = {
            title = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeTitle",
            description = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeDescription",
            ["Enum.VRSafetyBubbleMode.NoOne"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeNoOne",
            ["Enum.VRSafetyBubbleMode.OnlyFriends"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeOnlyFriends",
            ["Enum.VRSafetyBubbleMode.Anyone"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeAnyone"
        }

        local tbl11 = ({})
        for i, enumItem in ipairs(enumItems) do
            tbl11[i] = var2:Format(tbl10[tostring(enumItem)])
        end

        local var16 = table.find(enumItems, GameSettings.VRSafetyBubbleMode)
        task.defer(function()
            local var17 = var12
            local var18 = var12
            local var19 = var12
            local vrSafetyBubbleModeFrame, vrSafetyBubbleModeLabel, vrSafetyBubbleModeSelector = Utility:AddNewRow(
                var12,
                var2:Format("CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeTitle"),
                "DropDown",
                tbl11,
                var16,
                nil,
                var2:Format("CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeDescription")
            )
            var17.VRSafetyBubbleModeFrame = vrSafetyBubbleModeFrame
            var18.VRSafetyBubbleModeLabel = vrSafetyBubbleModeLabel
            var19.VRSafetyBubbleModeSelector = vrSafetyBubbleModeSelector

            var12.VRSafetyBubbleModeFrame.LayoutOrder = SETTINGS_MENU_LAYOUT_ORDER.VRSafetyBubbleModeFrame

            var12.VRSafetyBubbleModeSelector.IndexChanged:connect(function(arg1)
                GameSettings.VRSafetyBubbleMode = enumItems[arg1]
            end)

            GameSettings:GetPropertyChangedSignal("VRSafetyBubbleMode"):Connect(function()
                local var23 = table.find(enumItems, GameSettings.VRSafetyBubbleMode)
                if var12.VRSafetyBubbleModeSelector:GetSelectedIndex() ~= var23 then
                    var12.VRSafetyBubbleModeSelector:SetSelectionIndex(var23)
                end
            end)
        end)
    end

    var12.VoiceChatOptionsEnabled = false
    local connection6 = nil
    local connection7 = nil
    local var16 = nil
    if game:GetEngineFeature("VoiceChatSupported") then
        spawn(function()
            if (not bool2 and default3:EligibleForFaeUpsell() or default3:IsSeamlessVoice())
                and default3:verifyUniverseAndPlaceCanUseVoice()
            then
                createVoiceChatSelector()

                if isVoiceFocused() and var12.VoiceConnectDisconnectFrame then
                    var12.VoiceConnectDisconnectFrame.Visible = false
                end
                observeIsVoiceFocused(function(arg1)
                    if arg1 then
                        if var12.VoiceConnectDisconnectFrame then
                            var12.VoiceConnectDisconnectFrame.Visible = false
                        end
                    elseif var12.VoiceConnectDisconnectFrame then
                        var12.VoiceConnectDisconnectFrame.Visible = true
                    end
                end)
            end

            default3:asyncInit():andThen(function()
                VoiceChatService = default3:getService()
                checkVoiceChatOptions()

                if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider and var12.VoiceChatVolumeFrame then
                    local function updateVoiceChatVolumeVisibility(arg1) -- Luacid: Inlined by compiler; 4 call sites recovered
                        local success, result = pcall(function()
                            local VoiceChatService = game:GetService("VoiceChatService")
                            local service = default3:getService()

                            local bool35 = (if bool13 then arg1 or service and service.VoiceChatState else service and service.VoiceChatState) == Enum.VoiceChatState.Joined
                            local useNewAudioApi = VoiceChatService and VoiceChatService.UseNewAudioApi
                            local var17 = bool15 and GetFFlagEnableCrossExpVoice() and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice() and isVoiceFocused()
                            var12.VoiceChatVolumeFrame.Visible = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(bool35, useNewAudioApi) and not var17
                        end)

                        if not success then
                            var11:debug("[GameSettings] updateVoiceChatVolumeVisibility ERROR:", result)
                        end
                    end

                    updateVoiceChatVolumeVisibility(nil)

                    if bool15 and GetFFlagEnableCrossExpVoice() and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice() then
                        observeIsVoiceFocused(function()
                            updateVoiceChatVolumeVisibility(nil)
                        end)
                    end

                    if bool13 then
                        default3:subscribe("OnStateChanged", function(_, arg1)
                            updateVoiceChatVolumeVisibility(arg1)
                        end)
                    else
                        local service = default3:getService()
                        if service then
                            service.StateChanged:Connect(function()
                                updateVoiceChatVolumeVisibility(nil)
                            end)
                        end
                    end
                end

                if bool6 and default3:UserVoiceEnabled() and default3:verifyUniverseAndPlaceCanUseVoice() then
                    createVoiceChatSelector()
                end

                if not GetFFlagEnableUniveralVoiceToasts() then
                    default3:CheckAndShowNotAudiblePrompt()

                    local var17 = bool15 and GetFFlagEnableCrossExpVoice() and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice() and isVoiceFocused()

                    if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast and not var17 then
                        default3:ShowNotAudiblePromptVoiceChatVolume()
                    end
                end

                if var4 then
                    syncSelectorToVoiceState(nil)
                    return
                end
                if not bool8 or not bool9 then
                    var12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
                    return
                end

                bool34 = true

                var12.VoiceConnectDisconnectSelector:SetSelectionIndex(2)

                task.defer(function()
                    bool34 = false
                end)
            end):catch(function()
                if GetFFlagVoiceChatUILogging() then
                    var11:warning("Failed to init VoiceChatServiceManager")
                end

                if not GetFFlagEnableUniveralVoiceToasts() then
                    default3:CheckAndShowPermissionPrompt()
                end
            end)
        end)
    end
    if GetFFlagEnableCrossExpVoice() and not (isInExperienceUIVREnabled and isSpatial()) then
        local event = default4.ExperienceJoined.Event

        local function func1() -- Luacid: Inlined by compiler; 1 call site recovered
            local var17 = var12.VoiceChatOptionsEnabled or GetFFlagEnableCrossExpVoice() and default4:getIsConnected()
            if var12[tbl5.Input .. "DeviceFrame"] then
                var12[tbl5.Input .. "DeviceFrame"].Visible = var17
            end
        end

        connection6 = event:Connect(func1)

        connection7 = default4.ExperienceLeft.Event:Connect(function()
            func1()
        end)

        var16 = function()
            if connection6 then
                connection6:Disconnect()
                connection6 = nil
            end
            if connection7 then
                connection7:Disconnect()
                connection7 = nil
            end
        end
    end

    var12.VideoOptionsEnabled = false
    local connection8 = nil
    local function func1() -- Luacid: Inlined by compiler; 1 call site recovered
        if connection8 then
            connection8:disconnect()
            connection8 = nil
        end
    end
    if GetFFlagSelfViewCameraSettings() and not (isInExperienceUIVREnabled and isSpatial()) then
        local function func2(arg1)
            var12.VideoOptionsEnabled = arg1.hasCameraPermissions
        end

        if isCamEnabledForUserAndPlace() then
            getCamMicPermissions(func2, { default.Permissions.CAMERA_ACCESS }, true)

            if connection8 then
                connection8:disconnect()
            end
            connection8 = cameraDevicePermissionGrantedSignal:connect(function()
                var12.VideoOptionsEnabled = true
                updateCameraDevices()
                setupVideoCameraDeviceChangedListener()
            end)
        end
    end

    if not isInExperienceUIVREnabled then
        createCameraModeOptions(
            not isEnabled and (UserInputService.TouchEnabled or UserInputService.MouseEnabled or UserInputService.KeyboardEnabled)
        )
    end

    local function func2() -- Luacid: Inlined by compiler; 2 call sites recovered
        if GameSettings.IsUsingGamepadCameraSensitivity then
            createGamepadOptions()
            return
        end
        local connection9 = nil
        connection9 = GameSettings:GetPropertyChangedSignal("IsUsingGamepadCameraSensitivity"):connect(function()
            if not GameSettings.IsUsingGamepadCameraSensitivity then
                return
            end

            if connection9 then
                connection9:disconnect()
            end
            createGamepadOptions()
        end)
    end

    if UserInputService.MouseEnabled then
        createMouseOptions()
    elseif UserInputService.GamepadEnabled then
        func2()
    else
        local connection9 = nil
        connection9 = UserInputService.GamepadConnected:connect(function()
            if connection9 then
                connection9:disconnect()
            end

            func2()
        end)
    end

    if not isInExperienceUIVREnabled then
        if GameSettings.IsUsingCameraYInverted then
            createCameraInvertedOptions()
        else
            local connection9 = nil
            connection9 = GameSettings.Changed:connect(function(arg1)
                if arg1 == "IsUsingCameraYInverted" and GameSettings.IsUsingCameraYInverted then
                    connection9:disconnect()
                    createCameraInvertedOptions()
                end
            end)
        end
    end

    if isInExperienceUIVREnabled then
        if isSpatial() then
            createVRComfortSettingOptions()
            createVRSafetyBubbleModeOptions()
        else
            createCameraModeOptions(
                not isEnabled and (UserInputService.TouchEnabled or UserInputService.MouseEnabled or UserInputService.KeyboardEnabled)
            )

            if GameSettings.IsUsingCameraYInverted then
                createCameraInvertedOptions()
            else
                local connection9 = nil
                connection9 = GameSettings.Changed:connect(function(arg1)
                    if arg1 == "IsUsingCameraYInverted" and GameSettings.IsUsingCameraYInverted then
                        connection9:disconnect()
                        createCameraInvertedOptions()
                    end
                end)
            end

            createReducedMotionOptions()
            createPreferredTransparencyOptions()
        end
    end

    createVolumeOptions()
    if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
        createVoiceChatVolumeOptions()
    end

    if var5 and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
        local bool35 = false

        var12.Displayed.Event:Connect(function()
            bool35 = true
            if var12.VoiceChatVolumeFrame and var12.VoiceChatVolumeFrame.Visible then
                default3:RecordGameSettingsOpened()
            end
        end)

        var12.Hidden.Event:Connect(function()
            bool35 = false
        end)

        var12.VoiceChatVolumeFrame:GetPropertyChangedSignal("Visible"):Connect(function()
            if var12.VoiceChatVolumeFrame.Visible and bool35 then
                default3:RecordGameSettingsOpened()
            end
        end)
    end
    if hasPartyVoiceVolume then
        createPartyVoiceVolumeOptions()
    end
    if FFlagFriendsCallingCallVolumeSlider then
        createCallVolumeOptions()
    end

    createHapticsToggle()
    createGraphicsOptions()
    if bool1 and GetFFlagEnablePlayerNamesEnabledSetting() then
        createPlayerNamesEnabledOptions()
    end

    if game:GetEngineFeature("InExperiencePlayerChoiceToggle") then
        PlayerChoiceTranslationSettingInitializer(var12, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
    end

    if not isInExperienceUIVREnabled then
        createReducedMotionOptions()
        createPreferredTransparencyOptions()
    end
    createPreferredTextSizeOptions()
    if FFlagUIScaleEngineOptions then
        createUIScaleRows()
    elseif engineFeature3 then
        createUIScaleOptions()
    end

    createUiNavigationKeyBindOptions()

    if not CachedPolicyService:IsSubjectToChinaPolicies() then
        createPerformanceStatsOptions()
    end

    if bool17 then
        createMicroProfilerOptions()
    end

    if isEnabled and getAppFeaturePolicies().getSupportsOverscan() then
        createOverscanOption()
    end

    if bool1 and FFlagBadgeVisibilitySettingEnabled then
        createBadgeVisibilityOptions()
    end

    if FFlagEnableModerateChatRemoteEvent then
        createChatModerationOptions()
    end

    if FFlagAIRephraseSettingEnabled then
        createAIRephraseSettingOptions()
    end

    if FFlagChatSummariesSettingEnabled then
        createChatSummariesSettingOptions()
    end

    if var3 then
        createVoiceTypingModeSettingOptions()
    end
    createChatNotificationsSettingOptions()

    createDeveloperConsoleOption()

    if AccountSectionInitializer then
        var12.AccountDivider = renderSettingsDivider({ layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AccountDivider, parent = var12.Page })

        var12.AccountHeader = renderSettingsHeader({
            headerText = "CoreScripts.InGameMenu.GameSettings.AccountHeader",
            layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AccountHeader,
            parent = var12.Page
        })
        AccountSectionInitializer(var12, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
    end

    GetHasGuiHidingPermission(RunService:IsStudio(), LocalPlayer, PlayerPermissionsModule):andThen(function(arg1)
        if arg1 then
            createUiToggleOptions()
        end
    end):catch(function(arg1)
        warn(arg1)
    end)

    bool31 = true
    if VRService.VREnabled then
        onVRSettingsReady()
    end

    if renderMoreSettingsBanner then
        var12.MoreSettingsBanner = renderMoreSettingsBanner({ layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.MoreSettingsBanner, parent = var12.Page })
    end

    var12.AudioHeader = renderSettingsHeader({
        headerText = "CoreScripts.InGameMenu.GameSettings.AudioHeader",
        layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AudioHeader,
        parent = var12.Page
    })
    var12.AudioDivider = renderSettingsDivider({ layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.AudioDivider, parent = var12.Page })

    var12.DisplayHeader = renderSettingsHeader({
        headerText = "CoreScripts.InGameMenu.GameSettings.DisplayHeader",
        layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.DisplayHeader,
        parent = var12.Page
    })
    var12.DisplayDivider = renderSettingsDivider({ layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.DisplayDivider, parent = var12.Page })

    if not isSpatial() then
        var12.LanguageHeader = renderSettingsHeader({
            headerText = "CoreScripts.InGameMenu.GameSettings.LanguageHeader",
            layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageHeader,
            parent = var12.Page
        })
        var12.LanguageDivider = renderSettingsDivider({ layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.LanguageDivider, parent = var12.Page })
    end

    var12.ViewAndControlsHeader = renderSettingsHeader({
        headerText = "CoreScripts.InGameMenu.GameSettings.ViewandControlsHeader",
        layoutOrder = SETTINGS_MENU_LAYOUT_ORDER.ViewAndControlsHeader,
        parent = var12.Page
    })

    var12.TabHeader.Name = "GameSettingsTab"
    local iconsCommonSettings = Migration.uiblox["icons/common/settings"]
    var12.TabHeader.TabLabel.Icon.Text = iconsCommonSettings.name
    var12.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[iconsCommonSettings.variant]
    var12.TabHeader.TabLabel.Title.Text = "Settings"

    var12.Page.ZIndex = 5

    if var12.PageListLayout then
        var12.PageListLayout.Padding = UDim.new(0, 0)
    end

    var12.PageOpen = false

    if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") then
        var12.FeedbackEntryPointEnabled = true
    end

    local function staticFeedbackEntryPointChecksPassed(): boolean -- Luacid: Inlined by compiler; 1 call site recovered
        return not RunService:IsStudio() and not (game:GetEngineFeature("CaptureModeEnabled") == false) and not (bool24 and isEnabled)
    end

    function var12.OpenSettingsPage()
        var12.PageOpen = true

        if isInExperienceUIVREnabled and isSpatial() then
            return
        end

        if FFlagUIScaleEngineOptions then
            refreshUIScaleRows()
        elseif engineFeature3 then
            createUIScaleOptions()
        end

        if GetFFlagLazyInitiateExperienceLanguageSwitcher()
            and not var12.LanguageSwitcherInitialized
            and isLangaugeSelectionDropdownEnabled()
            and GetFFlagEnableLocalesForExperienceLanguageSwitcher()
        then
            var12.LanguageSwitcherInitialized = true
            ExperienceLanguageSwitcherInitializer(var12, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
        end

        updateAudioOptions()
        setupDeviceChangedListener()

        if engineFeature3 then
            setupUIScaleViewportChangedListener()
        end
        var12.startVolume = GameSettings.MasterVolume
        if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider then
            var12.maxVoiceChatVolumeDuringSession = GameSettings.VoiceChatVolume
        end

        if GetFFlagSelfViewCameraSettings() and var12.VideoOptionsEnabled and game:GetEngineFeature("VideoCaptureService") then
            updateCameraDevices()
            setupVideoCameraDeviceChangedListener()
        end

        updateUiToggleSelection()

        if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
            and var12.toggleFeedbackModeButton
            and var12.toggleFeedbackModeText
        then
            local var17 = var12
            var17.FeedbackEntryPointEnabled = not (ExperienceStateCaptureService == nil) and ExperienceStateCaptureService:CanEnterCaptureMode()

            if var12.FeedbackEntryPointEnabled then
                var12.toggleFeedbackModeButton.Active = true
                var12.toggleFeedbackModeButton.Enabled.Value = true
                var12.toggleFeedbackModeText.Text = var8
            else
                var12.toggleFeedbackModeButton.Active = false
                var12.toggleFeedbackModeButton.Enabled.Value = false
                var12.toggleFeedbackModeText.TextColor3 = Theme.color("ButtonNonInteractable", Color3.fromRGB(100, 100, 100))
                var12.toggleFeedbackModeText.Text = var7
            end
        end
        table.insert(var12.LastSelectableObjects, (getLastValueChangerFrame(var12)))
        if FFlagIEMTabFocusNav then
            table.insert(var12.FirstSelectableObjects, getFirstValueChangerFrame(var12))
            var12.FirstSelectableObjectsUpdated:fire()
        end
    end

    function var12.CloseSettingsPage()
        var12.PageOpen = false

        if isInExperienceUIVREnabled and isSpatial() then
            return
        end

        teardownDeviceChangedListener()

        if engineFeature3 then
            teardownUIScaleViewportChangedListener()
        end

        if GetFFlagEnableCrossExpVoice() and var16 then
            var16()
        end
        if GetFFlagSelfViewCameraSettings() then
            if game:GetEngineFeature("VideoCaptureService") then
                teardownVideoCameraDeviceChangedListener()
            end

            func1()
        end

        if game:GetEngineFeature("VoiceChatSupported")
            and var12.VoiceChatOptionsEnabled
            and var12.startVolume ~= nil
            and var12.startVolume > 0
        then
            default3:CheckAndShowNotAudiblePrompt()
        end

        if game:GetEngineFeature("VoiceChatSupported")
            and var12.VoiceChatOptionsEnabled
            and FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast
            and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider
            and var12.maxVoiceChatVolumeDuringSession ~= nil
            and var12.maxVoiceChatVolumeDuringSession > 0
        then
            default3:ShowNotAudiblePromptVoiceChatVolume()
        end
    end

    function isLangaugeSelectionDropdownEnabled(): boolean
        if game:GetEngineFeature("EnableSetExperienceSettingsLocaleIdApi") ~= true then
            return false
        end

        if LocalPlayer.UserId % 1000 + 1 <= game:GetFastInt("V1MenuLanguageSelectionFeaturePerMillageRollout") then
            return true
        end

        for value in game:GetFastString("V1MenuLanguageSelectionFeatureForcedUserIds"):gmatch("%d+") do
            if tonumber(value) == LocalPlayer.UserId then
                return true
            end
        end

        return false
    end

    function var12.SetHub(_, hubRef)
        var12.HubRef = hubRef

        if isInExperienceUIVREnabled and isSpatial() then
            return
        end

        if isLangaugeSelectionDropdownEnabled() then
            if GetFFlagEnableLocalesForExperienceLanguageSwitcher() then
                if not GetFFlagLazyInitiateExperienceLanguageSwitcher() then
                    ExperienceLanguageSwitcherInitializer(var12, SETTINGS_MENU_LAYOUT_ORDER, reportSettingsChangeForAnalytics)
                end
            else
                createTranslationOptions()
            end
        end

        if game:GetEngineFeature("EnableTCSChatTranslation") and GetFFlagChatTranslationSettingEnabled() then
            if GetFFlagChatTranslationHoldoutEnabled() then
                local fStringChatTranslationLayerName = GetFStringChatTranslationLayerName()
                if not getChatTranslationLayerData(fStringChatTranslationLayerName).ChatTranslationEnabled then
                    if engineFeature then
                        if GetFFlagChatTranslationNewDefaults() then
                            if GameSettings.ChatTranslationLocale == "" then
                                GameSettings.ChatTranslationEnabled = false
                                GameSettings.ChatTranslationLocale = "en_us"
                            end
                        else
                            GameSettings.ChatTranslationEnabled = false
                        end
                    else
                        pcall(function()
                            TextChatService.ChatTranslationEnabled = false
                        end)
                    end
                elseif GetFFlagChatTranslationForceSetting() then
                    GameSettings.ChatTranslationEnabled = true
                end
            end

            ChatTranslationOptionsWithChatLanguageSwitcherInitializer(
                var12,
                SETTINGS_MENU_LAYOUT_ORDER,
                reportSettingsChangeForAnalytics
            )
        end

        if staticFeedbackEntryPointChecksPassed() then
            createFeedbackModeOptions()
        end
    end
    return var12
end

return (Initialize())
