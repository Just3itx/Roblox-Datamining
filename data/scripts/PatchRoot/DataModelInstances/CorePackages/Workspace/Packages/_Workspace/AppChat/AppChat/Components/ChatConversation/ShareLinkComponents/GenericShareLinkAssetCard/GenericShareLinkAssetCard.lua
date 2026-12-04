-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:32:09Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local React = require(AppChatParent.React)

local AssetCardView = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardView)
local useGenericShareLinkAssetCardViewModel = require(script.Parent.useGenericShareLinkAssetCardViewModel)

return React.memo(function(arg1) -- name: GenericShareLinkAssetCard
    local var1 = useGenericShareLinkAssetCardViewModel(arg1)
    return React.createElement(AssetCardView, var1)
end)
