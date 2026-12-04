-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:52:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExpChat = script:FindFirstAncestor("ExpChat")
local ExpChatParent = ExpChat.Parent

local React = require(ExpChatParent.React)
local RoactUtils = require(ExpChatParent.RoactUtils)
local SignalsReact = require(ExpChatParent.SignalsReact)

local ExpChatOpenChatWindowHasChatAccessExperimentation = require(ExpChatParent.SocialExperiments).ExpChatOpenChatWindowHasChatAccessExperimentation

local GetChatStatusStore = require(ExpChat.Stores.GetChatStatusStore)
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)

local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local function selectIsChatWindowVisible(tbl1)
    return tbl1.ChatVisibility.isChatWindowEnabled.value
end

local function OpenChatWindowHasChatAccessExposureLogger()
    local var1 = useSelector(selectIsChatWindowVisible)
    local var2 = SignalsReact.useSignalState(GetChatStatusStore(false).getChatStatus)
    local var3 = isUserChatEnabled(var2)

    React.useEffect(function()
        if var1 and var3 then
            ExpChatOpenChatWindowHasChatAccessExperimentation.logExposure()
        end
    end, { var1, var3 })

    return nil
end

return OpenChatWindowHasChatAccessExposureLogger
