-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:29Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local EnumScreens = require(AppChat.EnumScreens)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)
local ChatTopBarBase = require(script.Parent.ChatTopBarBase)
local createBackFunc = require(script.Parent.createBackFunc)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local HeaderBarTitleLeftAligned = require(AppChat.Components.ChatConversation.HeaderBarTitleLeftAligned)
local useChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext).useChatPlacementContext

local Foundation = require(AppChatParent.Foundation)
local React = require(AppChatParent.React)
local useLocalization = require(AppChatParent.Localization).Hooks.useLocalization
local SignalsReact = require(AppChatParent.SignalsReact)
local AppHeaderBar = require(AppChatParent.AppHeaderBar)

local SquadJoinButton = require(AppChatParent.Squads.SquadJoinButton)
local SquadButtonSourceEnum = require(AppChatParent.Squads.Enums).SquadButtonSourceEnum
local SquadComponentAccessWrapper = require(AppChatParent.Squads.SquadComponentAccessWrapper)

local SharedFlags = require(AppChatParent.SharedFlags)
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local useIsCallButtonEligible = if FFlagFriendsCallingClientGate_DEV then require(AppChat.Hooks.useIsCallButtonEligible) else nil
local useIsCallButtonDisabled = if FFlagFriendsCallingClientGate_DEV then require(AppChatParent.FriendsCalling.useIsCallButtonDisabled) else nil
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local startConversationCall = if FFlagFriendsCallingClientGate_DEV then require(AppChat.Utils.startConversationCall) else nil
local useSignalState = SignalsReact.useSignalState

local function noOp()
    return nil
end

local function ChatConversationTopBar(tbl1)
    local screenName = tbl1.screenName
    local navigation = tbl1.navigation

    local var1 = GetTopBarStore(false).getScreenTopBar(screenName)
    local var2 = useSignalState(var1)

    local headerText = var2.headerText or {}
    local backButtonEnabled = var2.backButtonEnabled
    local isRoot = var2.isRoot
    local conversationId = var2.conversationId
    local var3 = if FFlagFriendsCallingClientGate_DEV and useIsCallButtonEligible then useIsCallButtonEligible(conversationId) else false
    local isDisabled = if FFlagFriendsCallingClientGate_DEV then useIsCallButtonDisabled() else false
    local navigateToChatDetails = var2.navigateToChatDetails
    local rightPaddingOverride = var2.rightPaddingOverride
    local var5 = useChatPlacementContext()
    local var6 = useLocalization({ headerText = if headerText.shouldLocalize then headerText.raw or nil else nil })

    local navigateToRootStack = navigation.getScreenProps("navigateToRootStack", nil)
    local makeBackButton = AppHeaderBar.makeBackButton

    local backFunc = createBackFunc({ navigation = navigation, navigateToRootStack = navigateToRootStack, isRoot = isRoot })
    local renderLeft = if backButtonEnabled then makeBackButton(backFunc) else nil

    local onActivated = if startConversationCall == nil then nil else React.useCallback(function()
        if conversationId == nil then
            return
        end
        startConversationCall(conversationId)
    end, { conversationId })

    local var8 = FFlagFriendsCallingClientGate_DEV

    if var8 then
        if conversationId == nil then
            var3 = false
        end
    else
        var3 = var8
    end

    local var9 = not FFlagFriendsCallingClientGate_DEV and GetFFlagIsSquadEnabled() and conversationId ~= nil

    local renderRight = var3 and onActivated and function()
        local createElement = React.createElement
        local view = Foundation.View
        local tbl2 = { tag = "row align-x-right align-y-center auto-xy" }

        local tbl3 = {
            CallButton = React.createElement(Foundation.IconButton, {
                icon = Foundation.Enums.IconName.Phone,
                isCircular = true,
                size = Foundation.Enums.InputSize.Medium,
                onActivated = onActivated,
                isDisabled = isDisabled,
                testId = if FFlagDebugAppChatEnableDomLocators then DomLocators.chatConversationTopBarButton("call") else nil
            })
        }
        return createElement(view, tbl2, tbl3)
    end or var9 and function()
        return React.createElement(Foundation.View, { tag = "row align-x-right auto-xy" }, {
            GroupUpButton = React.createElement(
                SquadComponentAccessWrapper,
                { parentChannelId = conversationId },
                React.createElement(SquadJoinButton, {
                    conversationId = conversationId,
                    isFullWidth = false,
                    isInCard = false,
                    layoutOrder = 0,
                    onActivated = function()
                        navigation.navigate(EnumScreens.SquadLobby, { conversationId = conversationId })
                    end,
                    shouldAnimate = true,
                    shouldShowSignifier = true,
                    squadButtonSource = SquadButtonSourceEnum.ChatConversationScreen,
                    squadLocation = var5.chatPlacement
                })
            )
        })
    end or nil

    return React.createElement(ChatTopBarBase, {
        screenName = screenName,
        navigation = navigation,
        renderLeft = noOp,
        renderCenter = function()
            local titleText = headerText.shouldLocalize and var6.headerText or headerText.raw or ""
            return React.createElement(HeaderBarTitleLeftAligned, {
                renderLeft = renderLeft,
                renderRight = renderRight,
                titleText = titleText,
                conversationId = conversationId or "",
                navigateToChatDetails = navigateToChatDetails or function() end,
                ignoreRightMargin = rightPaddingOverride ~= nil
            })
        end
    })
end

return ChatConversationTopBar
