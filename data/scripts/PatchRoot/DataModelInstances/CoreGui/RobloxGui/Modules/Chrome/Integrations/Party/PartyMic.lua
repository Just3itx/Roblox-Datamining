-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:02:28Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local GetFFlagEnableCrossExpVoice = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableCrossExpVoice

local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu

local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome2.Enums.SideSheetPlacement

local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local PartyMicIcon = require(Chrome.Integrations.Party.PartyMicIcon)
local Constants = require(Chrome.Integrations.Party.Constants)
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local MappedSignal = ChromeUtils.MappedSignal

local default = CrossExperienceVoice.CrossExperienceVoiceManager.default

local var1 = nil
local bool1 = false

local signal = Signal.new()
local signal2 = Signal.new()

signal:connect(function(arg1)
    var1 = arg1
end)

signal2:connect(function(arg1)
    bool1 = arg1
end)

local mappedSignal = MappedSignal.new(signal, function()
    return bool1 and var1 == false
end)

local FFlagChangeToggleMicText = require(Chrome.Flags.FFlagChangeToggleMicText)
local var2

if GetFFlagEnableCrossExpVoice() then
    local tbl1 = {
        id = Constants.TOGGLE_MIC_INTEGRATION_ID,
        label = if FFlagChangeToggleMicText then "CoreScripts.TopBar.Mic" else "CoreScripts.TopBar.ToggleMic",
        sideSheetPlacement = SideSheetPlacement.Unibar,
        sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
        isActivated = mappedSignal,
        activated = 0,
        components = 0,
        initialAvailability = 0
    }

    function tbl1.activated()
        local userId = Players and Players.LocalPlayer and Players.LocalPlayer.UserId or -1
        if userId == -1 or not bool1 or var1 == nil then
            return
        end

        if var1 then
            default:unmuteVoiceParticipant(userId)
            return
        end
        default:muteVoiceParticipant(userId)
    end

    tbl1.components = {
        Icon = function()
            return PartyMicIcon({ isLocalPlayerMutedSignal = signal, isVoiceConnectedSignal = signal2 })
        end
    }

    tbl1.initialAvailability = Service.AvailabilitySignal.Unavailable
    var2 = Service:register(tbl1)
else
    var2 = nil
end

return var2
