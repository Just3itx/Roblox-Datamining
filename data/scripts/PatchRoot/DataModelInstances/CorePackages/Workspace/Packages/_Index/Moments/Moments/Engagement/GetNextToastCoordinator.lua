-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:52:08Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local Signals = require(MomentsParent.Signals)
local MomentsPostNextToast = require(MomentsParent.DataHydration.MomentsPostNextToast)

local GetToastStore = require(Moments.Stores.GetToastStore)
local GetUploadStore = require(Moments.Stores.GetUploadStore)
local getCommentsSheetStore = require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local getExperienceDetailsSheetStore = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local createNextToastCoordinator = require(script.createNextToastCoordinator)

local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local GetPostStatusCardStore = if require(MomentsParent.SharedFlags).FFlagMomentsPostFeedback then require(Moments.Stores.GetPostStatusCardStore) else nil
local getPostInsightsPageStore = if FFlagMomentsCreatorAnalytics then require(Moments.Components.PostInsights.getPostInsightsPageStore) else nil

local function createSessionCoordinator()
    local toastStore = GetToastStore(false)
    local uploadStore = GetUploadStore(false)
    local commentsSheetStore = getCommentsSheetStore(false)
    local experienceDetailsSheetStore = getExperienceDetailsSheetStore(false)
    local postInsightsPageStore = if getPostInsightsPageStore == nil then nil else getPostInsightsPageStore(false)
    local postStatusCardStore = if GetPostStatusCardStore == nil then nil else GetPostStatusCardStore(false)

    local success, result = pcall(function(): AppLifecycleObserverService
        return game:GetService("AppLifecycleObserverService")
    end)
    return createNextToastCoordinator({
        postNextToast = MomentsPostNextToast,
        getHasOtherToast = function(arg1): boolean
            local bool1 = #toastStore.getToasts(arg1) > 0
            local bool2 = not (postStatusCardStore == nil) and #postStatusCardStore.getCards(arg1) > 0
            return bool1 or bool2
        end,
        getIsUploading = function(arg1): boolean
            return uploadStore.getState(arg1) == "Uploading"
        end,
        getIsCoveringSheetOpen = function(arg1)
            local isOpen = commentsSheetStore.getIsOpen(arg1)
            local isOpen2 = experienceDetailsSheetStore.getIsOpen(arg1)
            local isOpen3 = not (postInsightsPageStore == nil) and postInsightsPageStore.getIsOpen(arg1)
            return isOpen or isOpen2 or isOpen3
        end,
        onAppHidden = if success then result.OnHide else nil,
        onAppShown = if success then result.OnUnhide else nil
    })
end

return Signals.createComputed(function(_)
    return createSessionCoordinator()
end)
