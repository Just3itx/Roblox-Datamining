-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T19:52:17Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RunService = game:GetService("RunService")

while not RunService:IsRunning() do
    wait()
end

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local ScriptContext = game:GetService("ScriptContext")
local CoreGui = game:GetService("CoreGui")
local GetFFlagDisplayServerChannel = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagDisplayServerChannel
local getFFlagExpChatAlwaysRunTCS = require(CorePackages.Workspace.Packages.SharedFlags).getFFlagExpChatAlwaysRunTCS

local GetFFlagEnableReferredPlayerJoinRemoteEvent = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableReferredPlayerJoinRemoteEvent
local bool1 = game:DefineFastFlag("DebugLogExpchatMigration", false)
local engineFeature = game:DefineFastFlag("ServerVersionIncludesArchitecture", false)
    and game:GetEngineFeature("RunServiceGetRobloxArchitectureEnabled")

local FFlagAXEnableInspectAndBuyBulkPurchase = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAXEnableInspectAndBuyBulkPurchase

local FFlagPlatformLeaderboardRccEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagPlatformLeaderboardRccEnabled

local FFlagLuaAppsEnablePromptVIPServerPurchase = require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local bool2 = game:DefineFastFlag("DebugServerPlatformLeaderboardDevMock", false)
local bool3 = game:DefineFastFlag("EmoteSkinningDisableEnabled", false)

local RobloxGui = CoreGui:WaitForChild("RobloxGui", math.huge)
assert(RobloxGui ~= nil, "RobloxGui should exist")

local ServerUtil = require(RobloxGui.Modules.Server.ServerUtil)
local getServerArchitectureSuffix = require(RobloxGui.Modules.Server.getServerArchitectureSuffix)

if ServerUtil.getFFlagServerCoreScriptSourceCode() then
    ServerUtil.initSourceCodeFolder()
end

require(RobloxGui.Modules.Server.RemoteAllowList)()

ScriptContext:AddCoreScriptLocal("ServerCoreScripts/OpenCloud/OpenCloudV2", script.Parent)
ScriptContext:AddCoreScriptLocal("ServerCoreScripts/OpenCloud/OpenCloudClientLibraryCoreScript", script.Parent)

ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ServerInGameMenu", script.Parent)
ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ServerSocialScript", script.Parent)
if bool3 then
    ScriptContext:AddCoreScriptLocal("ServerCoreScripts/EmoteSkinningDisable", script.Parent)
end
if bool2 and RunService:IsStudio() then
    ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ServerPlatformLeaderboardDevMock", script.Parent)
elseif FFlagPlatformLeaderboardRccEnabled then
    ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ServerPlatformLeaderboard", script.Parent)
end

ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ServerLeaderstats", script.Parent)

ScriptContext:AddCoreScriptLocal("ServerCoreScripts/PlayerRagdollRigCreator", script.Parent)

game:DefineFastFlag("DebugFreeCameraForAdmins", true)

if FFlagAXEnableInspectAndBuyBulkPurchase then
    ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ServerBulkPurchaseEvent", script.Parent)
end

local SendChatAnalytics = require(RobloxGui.Modules.Server.SendChatAnalytics)

ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ServerDialog", script.Parent)

if game:GetEngineFeature("LuauRewardedVideoServer") then
    require(CorePackages.Workspace.Packages.RewardedVideoServer).serverStarterScript()
end

local GetServerVersion = Instance.new("RemoteFunction")
GetServerVersion.Name = "GetServerVersion"
GetServerVersion.Parent = RobloxReplicatedStorage
local remoteFunction

if GetFFlagDisplayServerChannel() then
    remoteFunction = Instance.new("RemoteFunction")
    remoteFunction.Name = "GetServerChannel"
    remoteFunction.Parent = RobloxReplicatedStorage
else
    remoteFunction = nil
end

local function getServerChannel(): string
    return RunService:GetRobloxClientChannel()
end

function GetServerVersion.OnServerInvoke()
    local robloxVersion = RunService:GetRobloxVersion()

    local str1 = if robloxVersion == "?" then "DEBUG_SERVER" elseif RunService:IsStudio() then "ROBLOX Studio" else robloxVersion

    if RunService:IsStudio() then
        return str1
    end

    local clientGitHash = RunService.ClientGitHash
    if engineFeature then
        return string.format("%s%s (%.6s)", str1, getServerArchitectureSuffix(RunService), clientGitHash)
    end
    return string.format("%s (%.6s)", str1, clientGitHash)
end

if GetFFlagDisplayServerChannel() then
    remoteFunction.OnServerInvoke = getServerChannel
end

local function shouldLoadLuaChat(): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return game:GetService("Chat").LoadDefaultChat
        and game:GetService("TextChatService").ChatVersion == Enum.ChatVersion.LegacyChatService
end

if shouldLoadLuaChat() then
    require(game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.ChatWindowInstaller)()
    require(game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.ChatServiceInstaller)()
else
    SendChatAnalytics("NoLoadDefaultChat")
end

if game:GetFastFlag("DebugFreeCameraForAdmins") then
    require(game:GetService("CoreGui").RobloxGui.Modules.Server.FreeCamera.FreeCameraInstaller)()
end

require(game:GetService("CoreGui").RobloxGui.Modules.Server.ServerSound.SoundDispatcherInstaller)()

require(game:GetService("CoreGui").RobloxGui.Modules.Server.UGCValidation.UGCValidationFunctionInstaller)()

local ChatVersion = game:GetService("TextChatService").ChatVersion
if getFFlagExpChatAlwaysRunTCS() or ChatVersion == Enum.ChatVersion.TextChatService then
    require(CorePackages.Workspace.Packages.ExpChatServer).mountServerApp({})
elseif ChatVersion == Enum.ChatVersion.LegacyChatService then
    local Chat = game:GetService("Chat")
    Chat:GetPropertyChangedSignal("IsAutoMigrated"):Connect(function()
        if not Chat.IsAutoMigrated then
            return
        end

        if bool1 then
            print("Migrating to ExpChat")
        end
        require(CorePackages.Workspace.Packages.ExpChatServer).mountServerApp({})
    end)
end

if RunService:IsStudio() == false then
    RbxAnalyticsService:ReportCounter(
        if ChatVersion == Enum.ChatVersion.TextChatService then "textChatServiceChatVersionTextChatService" else "textChatServiceChatVersionLegacy",
        1
    )
end
if game:DefineFastFlag("VersionedFlags_Dev", false) then
    ScriptContext:AddCoreScriptLocal("ServerCoreScripts/VersionedFlagTest", script.Parent)
end
ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ServerBuildExperiencePlaytestTeleport", script.Parent)

if FFlagLuaAppsEnablePromptVIPServerPurchase then
    ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ServerVIPServerTeleport", script.Parent)
end

local FStringRoCaptchaUniverseIds = require(RobloxGui.Modules.Common.Flags.FStringRoCaptchaUniverseIds)
if game:DefineFastFlag("RoCaptchaServerHandlerEnabled", false) and FStringRoCaptchaUniverseIds ~= "" then
    ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ServerRoCaptchaHandler", script.Parent)
end

ScriptContext:AddCoreScriptLocal("ServerCoreScripts/PlayerViewCapability", script.Parent)

if require(RobloxGui.Modules.Common.Flags.GetFFlagEnableVoiceDefaultServerScript)() then
    ScriptContext:AddCoreScriptLocal("ServerCoreScripts/VoiceDefault", script.Parent)
end

if GetFFlagEnableReferredPlayerJoinRemoteEvent() then
    ScriptContext:AddCoreScriptLocal("ServerCoreScripts/ReferredByPlayerRemoteEvent", script.Parent)
end

require(game:GetService("CoreGui").RobloxGui.Modules.Server.VR.VRAvatarGesturesServer).new()
