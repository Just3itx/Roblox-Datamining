-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Players = game:GetService("Players")

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)
local _SduiCoreSystem = require(BuildExperienceParent.SduiCoreSystem)
local SduiSharedUtilities = require(BuildExperienceParent.SduiSharedUtilities)

local chatConstants = require(BuildExperience.Chat.chatConstants)
local _chatTypes = require(BuildExperience.Chat.chatTypes)
local GetBuildPromptDraftStore = require(BuildExperience.Stores.GetBuildPromptDraftStore)
local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local BuildInspirationPageScopeFields = require(script.Parent.BuildInspirationPageScopeFields)

local usePageScopeRef = SduiSharedUtilities.usePageScopeRef

local function usePageScopeFunction(str1: string, str2: string, str3: string) -- Luacid: Inlined by compiler; 2 call sites recovered
    React.useEffect(function()
        if str1 == nil or str3 == nil then
            return nil
        end

        str1.set(str2, function()
            return str3
        end)
        return function()
            if str1.get(str2) == str3 then
                str1.set(str2, nil)
            end
        end
    end, { str1, str2, str3 })
end

local function useBuildInspirationPageScope(str1: string, tbl1)
    local var1 = usePageScopeRef(str1)
    local onOpenChat = tbl1.onOpenChat

    local var2 = React.useMemo(function(): ((string) -> ())?
        return if onOpenChat == nil then nil else function(text: string)
            GetBuildPromptDraftStore().queueDraft({ text = text })
            onOpenChat({
                experienceName = chatConstants.BUILD_CHAT_PAGE_TITLE,
                isNewGameTarget = true,
                creatorName = if Players.LocalPlayer then Players.LocalPlayer.Name else nil
            }, BuildInspirationConstants.ChatOpenSource)
        end
    end, { onOpenChat })

    usePageScopeFunction(var1, BuildInspirationPageScopeFields.OpenChatWithPrompt, var2)
    usePageScopeFunction(var1, BuildInspirationPageScopeFields.OpenSeeMore, tbl1.onOpenSeeMore)
end

return useBuildInspirationPageScope
