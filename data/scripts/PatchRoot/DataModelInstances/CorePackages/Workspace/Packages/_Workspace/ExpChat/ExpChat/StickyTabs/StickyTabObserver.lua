-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:52:08Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExpChat = script:FindFirstAncestor("ExpChat")
local ExpChatParent = ExpChat.Parent

local TextChatService = game:GetService("TextChatService")

local Signals = require(ExpChatParent.Signals)
local ExpChatShared = require(ExpChatParent.ExpChatShared)
local FriendsChatTabName = require(ExpChatParent.FriendsChat.FriendsChatTabName)
local FFlagExpChatUseChannelTabsStore = require(ExpChatParent.SharedFlags).FFlagExpChatUseChannelTabsStore

local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local perUserAppStorage = require(ExpChat.Utils.perUserAppStorage)
local isStickyTabRestoreEnabled = require(ExpChat.isStickyTabRestoreEnabled)
local _StickyTabsStore = require(script.Parent.StickyTabsStore)
local selectTabByType = require(ExpChat.TabNavigation.selectTabByType)
local hasUserSelectedTab = require(ExpChat.mountClientApp.helpers.hasUserSelectedTab)
local StickyTabCounters = require(script.Parent.StickyTabCounters)
local FFlagGlobalTextChatAddPlaySessionField = require(ExpChat.Flags.FFlagGlobalTextChatAddPlaySessionField)

local var1 = table.clone(ExpChatShared.Analytics.DefaultStandardizedFields)
table.insert(var1, "addPlaceInstanceId")
if FFlagGlobalTextChatAddPlaySessionField then
    table.insert(var1, "addPlaySessionId")
end

local num1 = game:DefineFastInt("ExpChatStickyTabTimeLimitSeconds", 10)

local module = ({})

local var2 = nil
local var3 = nil
local connection = nil
local var4 = nil

local Name = nil
local var5 = nil

local var6 = nil

local num2 = 0

local function isCustomChannel(tabName: string): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return not (tabName == "RBXGeneral" or tabName == "RBXGlobal") and tabName ~= FriendsChatTabName
end

local function save(tabName: string) -- Luacid: Inlined by compiler; 3 call sites recovered
    if not isStickyTabRestoreEnabled() then
        return
    end
    local gameId = game.GameId
    perUserAppStorage.updateEntry("ExpChatStickyTab", function(tbl1): {experienceId: number, tabName: string}?
        return if tbl1.tabName == tabName and tbl1.experienceId == gameId then nil else {
            tabName = tabName,
            experienceId = gameId
        }
    end)
end

local function getTabType(str1: string): string -- Luacid: Inlined by compiler; 1 call site recovered
    return if str1 == "RBXGlobal" then "UniverseChat" elseif str1 == FriendsChatTabName then "FriendsChat" else "TextChat"
end

local function getAllChannelTabs(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    if FFlagExpChatUseChannelTabsStore then
        return GetChannelTabsStore(false).getChannelTabsState(false).allChannelTabs
    end

    return arg1:getState().ChannelTabs.allChannelTabs
end

local function getSelectedTabName(arg1) -- Luacid: Inlined by compiler; 4 call sites recovered
    if FFlagExpChatUseChannelTabsStore then
        return GetChannelTabsStore(false).getSelectedTabName(false)
    end
    return arg1:getState().ChannelTabs.selectedTabName
end

local function readStickyTab()
    local entry = perUserAppStorage.getEntry("ExpChatStickyTab")
    if type(entry) ~= "table" then
        return nil
    end
    local tabName = entry.tabName

    if type(tabName) == "string" then
        return {
            tabName = tabName,
            status = if isCustomChannel(tabName) and entry.experienceId ~= game.GameId then "other_experience" else "pending"
        }
    end

    return nil
end

local function isStickyTabPending(tabName: string?): boolean -- Luacid: Inlined by compiler; 5 call sites recovered
    return not (var4 == nil or var4.status ~= "pending") and (tabName == nil or var4.tabName == tabName)
end

local function isStickyTabRestored(): boolean -- Luacid: Inlined by compiler; 5 call sites recovered
    return not (var4 == nil) and (var4.status == "switched" or var4.status == "already_on_tab")
end

local function handleStickyTabEvent(str1: string, status: string)
    StickyTabCounters.reportRestored(str1, status)

    var4 = { tabName = str1, status = status }

    local var7 = var2

    if not var7 or not isStickyTabRestored() then
        return
    end
    local var8 = selectTabByType
    local tabType = getTabType(str1)
    local tbl1 = { channelName = str1, tabType = 0, shouldReorderTabs = false, textChannel = 0 }

    local function func1(arg1)
        return var7:dispatch(arg1)
    end

    tbl1.tabType = tabType

    tbl1.textChannel = var7:getState().TextChannels.allTextChannels[str1]
    var8(func1, tbl1)
end

local function reportStabilizedTab(stabilizedTab: string?)
    local var7 = var5
    if var7 == nil then
        return
    end
    var5 = nil
    if var7 ~= coroutine.running() then
        task.cancel(var7)
    end

    local channelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")
    local channelTabsConfigurationEnabled = not (channelTabsConfiguration == nil) and channelTabsConfiguration.Enabled
    local var8 = if Name and not channelTabsConfigurationEnabled then "RBXGeneral" else Name
    if not var8 then
        if var4 and var4.status ~= "other_experience" then
            var8 = var4.tabName
        else
            var8 = nil
        end
    end

    ExpChatShared.Analytics:TelemetryLogEvent(
        ExpChatShared.Analytics.ExpChatTabStabilizedConfig,
        { intended_tab = var8, stabilized_tab = stabilizedTab },
        var1
    )
end

local function handleStabilizedTabEvent(selectedTabName: string?, str1: string) -- Luacid: Inlined by compiler; 5 call sites recovered
    local var7 = var2
    if var5 == nil or var7 == nil then
        return
    end

    if str1 == "timeLimit" then
        reportStabilizedTab(selectedTabName)
        return
    end

    if selectedTabName == nil then
        return
    end

    if str1 == "start" and hasUserSelectedTab(var7) then
        reportStabilizedTab(selectedTabName)
        return
    end

    if str1 == "selected" and not isStickyTabRestored() and hasUserSelectedTab(var7) then
        reportStabilizedTab(var6)
    else
        var6 = selectedTabName
        if Name and selectedTabName == Name then
            reportStabilizedTab(selectedTabName)
        end
    end
end

local function watchForTabChanges(arg1)
    if FFlagExpChatUseChannelTabsStore then
        local channelTabsStore = GetChannelTabsStore(false)
        local effect = Signals.createEffect(function(arg2)
            local selectedTabName = channelTabsStore.getSelectedTabName(arg2)
            if selectedTabName ~= nil then
                save(selectedTabName)
                handleStabilizedTabEvent(selectedTabName, "selected")
            end
        end)

        channelTabsStore.setOnChannelTabAdded(function(tabName)
            module:goToStickyTab(tabName)
        end)
        var3 = function()
            effect()
            channelTabsStore.setOnChannelTabAdded(nil)
        end

        return
    end

    local connection2 = arg1.changed:connect(function(arg2, arg3)
        local selectedTabName = arg2.ChannelTabs.selectedTabName
        if selectedTabName ~= nil and selectedTabName ~= arg3.ChannelTabs.selectedTabName then
            save(selectedTabName)
            handleStabilizedTabEvent(selectedTabName, "selected")
        end
    end)

    var3 = function()
        connection2:disconnect()
    end

    local selectedTabName = arg1:getState().ChannelTabs.selectedTabName
    if selectedTabName ~= nil then
        save(selectedTabName)
        handleStabilizedTabEvent(selectedTabName, "selected")
    end
end

local function watchForDeveloperDefault()
    local chatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
    if chatInputBarConfiguration == nil then
        return
    end
    local function onTargetChanged()
        local targetTextChannel = chatInputBarConfiguration.TargetTextChannel

        if var4
            and isStickyTabPending(nil)
            and targetTextChannel
            and targetTextChannel.Name ~= "RBXGeneral"
            and targetTextChannel.Name ~= var4.tabName
        then
            local var7 = not (var2 == nil) and hasUserSelectedTab(var2)
            handleStickyTabEvent(var4.tabName, if var7 then "other_tab_pinned" else "developer_default")
        end

        if not targetTextChannel or targetTextChannel.Name == "RBXGeneral" or var2 ~= nil and hasUserSelectedTab(var2) then
            return
        end

        Name = targetTextChannel.Name
        local var7 = var2
        local selectedTabName = if var7 then getSelectedTabName(var7) else nil
        local var8 = var2
        if var5 == nil then
            return
        end

        if var8 == nil then
            return
        end

        if selectedTabName == nil then
            return
        end

        var6 = selectedTabName
        if Name and selectedTabName == Name then
            reportStabilizedTab(selectedTabName)
        end
    end

    onTargetChanged()
    connection = chatInputBarConfiguration:GetPropertyChangedSignal("TargetTextChannel"):Connect(onTargetChanged)
end

function module.start(arg1, arg2)
    arg1:stop()
    var2 = arg2
    num2 = os.clock()

    var4 = if isStickyTabRestoreEnabled() then readStickyTab() else nil
    if isStickyTabRestoreEnabled() then
        StickyTabCounters.reportStarted(if var4 then var4.tabName else nil, (isStickyTabPending(nil)))
    end

    var5 = task.delay(num1, function()
        handleStabilizedTabEvent(getSelectedTabName(arg2), "timeLimit")
    end)

    handleStabilizedTabEvent(getSelectedTabName(arg2), "start")
    watchForDeveloperDefault()
    watchForTabChanges(arg2)

    if var4 and isStickyTabPending(nil) then
        arg1:goToStickyTab(var4.tabName)
    end
end

function module.goToStickyTab(_, tabName: string)
    local var7 = var2

    if not isStickyTabPending(tabName) or var7 == nil or not getAllChannelTabs(var7)[tabName] then
        return
    end

    local num3 = os.clock() - num2
    local bool1 = num1 < num3

    task.defer(function()
        if var2 ~= var7 or not isStickyTabPending(tabName) then
            return
        end

        if not getAllChannelTabs(var7)[tabName] then
            handleStickyTabEvent(tabName, "tab_removed")
            return
        end

        if bool1 then
            handleStickyTabEvent(tabName, "too_late")
            return
        end

        local bool2 = getSelectedTabName(var7) == tabName
        if not bool2 and hasUserSelectedTab(var7) then
            handleStickyTabEvent(tabName, "other_tab_pinned")
            return
        end
        handleStickyTabEvent(tabName, if bool2 then "already_on_tab" else "switched")
    end)
end

function module.stop(_)
    var4 = nil
    Name = nil
    var6 = nil
    if var5 then
        task.cancel(var5)
        var5 = nil
    end
    var2 = nil
    if connection then
        connection:Disconnect()
        connection = nil
    end
    local var7 = var3
    if var7 then
        var3 = nil
        var7()
    end
end

return module
