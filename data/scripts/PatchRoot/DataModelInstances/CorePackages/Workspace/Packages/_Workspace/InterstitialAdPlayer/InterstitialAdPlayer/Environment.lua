-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:32:07Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local InterstitialAdPlayerParent = InterstitialAdPlayer.Parent

local VideoPlayer = require(InterstitialAdPlayerParent.VideoPlayer)
local Http = require(InterstitialAdPlayerParent.Http)
local _React = require(InterstitialAdPlayerParent.React)
local UniversalAppPolicy = require(InterstitialAdPlayerParent.UniversalAppPolicy)

local AbuseReport = require(InterstitialAdPlayer.AbuseReport)
local MeasurementTelemetry = require(InterstitialAdPlayer.MeasurementTelemetry)
local _types = require(InterstitialAdPlayer.types)

local module = {}

local learnMoreUrl = game:DefineFastString("LuaAppInterstitialAdLearnMoreUrl", "")

local var1 = Http.Url.APIS_URL .. "abuse-reporting/v1/abuse-report"
local config = {
    eventName = "InterstitialAdReportSentCounter",
    backends = { "RobloxTelemetryCounter" },
    lastUpdated = { 26, 11, 17 },
    description = "\t\tCounts the interstitial ad's abuse reports the user submitted, so InterstitialAdReportFailedCounter gives a rate.\n\t"
}

local config2 = {
    eventName = "InterstitialAdReportFailedCounter",
    backends = { "RobloxTelemetryCounter" },
    lastUpdated = { 26, 11, 19 },
    description = "\t\tCounts the interstitial ad's abuse reports that could not be filed.\n\t\tCustom field \"stage\" is where it failed: user (not signed in), encode or http.\n\t"
}

local function readAppPolicy(memStorageService: MemStorageService, httpService: HttpService, num1: number)
    local success, result = pcall(function(): string
        return memStorageService:GetItem(`GUAC:{num1}:app-policy`)
    end)
    if not success or result == nil or result == "" then
        return nil
    end
    local success2, result2 = pcall(httpService.JSONDecode, httpService, result)
    return if success2 and typeof(result2) == "table" then result2 else nil
end

local function nowMs(): number
    return DateTime.now().UnixTimestampMillis
end

function module.default()
    local BrowserService = game:GetService("BrowserService")
    local ContentProvider = game:GetService("ContentProvider")
    local GuiService = game:GetService("GuiService")
    local HttpService = game:GetService("HttpService")
    local LinkingService = game:GetService("LinkingService")
    local MemStorageService = game:GetService("MemStorageService")
    local RunService = game:GetService("RunService")
    local TelemetryService = game:GetService("TelemetryService")
    local UserInputService = game:GetService("UserInputService")
    local WebViewService = game:GetService("WebViewService")
    local var2 = Http.NetworkLayers.requestInternalWrapper(HttpService)
    local engineFeature = game:GetEngineFeature("WebViewService")

    return {
        heartbeat = RunService.Heartbeat,
        inputBegan = UserInputService.InputBegan,
        isTypingText = function(): boolean
            return UserInputService:GetFocusedTextBox() ~= nil
        end,
        leaveRequested = GuiService.ShowLeaveConfirmation,
        openBrowser = function(url: string, callback: (...any) -> (...any)): boolean
            return pcall(function()
                if engineFeature then
                    local connection = nil
                    connection = WebViewService.OnWindowClosed:Connect(function()
                        connection:Disconnect()
                        WebViewService:CloseWindow()
                        callback()
                    end)
                    WebViewService:OpenWindow(url, nil, true, nil, nil, true)
                    return
                end
                local connection = nil
                connection = BrowserService.BrowserWindowClosed:Connect(function()
                    connection:Disconnect()
                    callback()
                end)
                BrowserService:SendCommand(
                    HttpService:JSONEncode(
                        {
                            command = "open",
                            url = url,
                            visible = true,
                            isGenericWebview = true,
                            showDomainAsTitle = true
                        }
                    )
                )
            end)
        end,
        closeBrowser = function()
            pcall(function()
                if engineFeature then
                    WebViewService:CloseWindow()
                    return
                end
                BrowserService:CloseBrowserWindow()
            end)
        end,
        openExternally = function(str2: string)
            task.spawn(function()
                pcall(LinkingService.OpenUrl, LinkingService, str2)
            end)
        end,
        learnMoreUrl = learnMoreUrl,
        preloadFonts = function(contentIdList)
            ContentProvider:PreloadAsync(contentIdList)
        end,
        reportAd = function(arg1, num1: number, str2: string, str3: string): boolean
            TelemetryService:LogCounter(config, {}, 1)
            local function failed(stage: string)
                TelemetryService:LogCounter(config2, { customFields = { stage = stage } }, 1)
            end
            if num1 <= 0 then
                failed("user")
                return false
            end

            local success, result = pcall(HttpService.JSONEncode, HttpService, AbuseReport.request(arg1, num1, str2, str3))
            if not success then
                failed("encode")
                return false
            end

            var2(var1, "POST", { postBody = result }):catch(function()
                failed("http")
            end)
            return true
        end,
        illegalContentReportingUrl = function(str2: string, num1: number)
            local var3 = readAppPolicy(MemStorageService, HttpService, num1)
            if var3 ~= nil and not UniversalAppPolicy.AppFeaturePolicies(var3).getShowIllegalContentReportingUI() then
                return nil
            end
            local input = `{Http.Url.CREATOR_HUB_URL}store/asset/{str2}`
            return `{Http.Url.BASE_URL}illegal-content-reporting?contentURL={HttpService:UrlEncode(input)}`
        end,
        nowMs = nowMs,
        sink = MeasurementTelemetry.createSink(TelemetryService, nowMs),
        VideoDisplay = VideoPlayer.VideoDisplay
    }
end

return module
