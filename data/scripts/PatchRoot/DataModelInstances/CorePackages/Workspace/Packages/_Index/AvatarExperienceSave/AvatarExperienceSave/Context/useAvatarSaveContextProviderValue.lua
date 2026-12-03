-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:51:24Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")

local AvatarExperienceSaveParent = AvatarExperienceSave.Parent

local React = require(AvatarExperienceSaveParent.React)
local AvatarExperienceCommon = require(AvatarExperienceSaveParent.AvatarExperienceCommon)
local Dash = require(AvatarExperienceSaveParent.Dash)
local Cryo = require(AvatarExperienceSaveParent.Cryo)
local Signals = require(AvatarExperienceSaveParent.Signals)
local ToastRodux = require(AvatarExperienceSaveParent.ToastRodux)
local tutils = require(AvatarExperienceSaveParent.tutils)
local Navigation = require(AvatarExperienceSaveParent.Navigation)
local RoactNavigation = require(AvatarExperienceSaveParent.RoactNavigation)
local AvatarExperienceNavigation = require(AvatarExperienceSaveParent.AvatarExperienceNavigation)
local AvatarExperienceFlags = require(AvatarExperienceSaveParent.AvatarExperienceFlags)
local NavigationRodux = require(AvatarExperienceSaveParent.NavigationRodux)
local RobloxAppEnums = require(AvatarExperienceSaveParent.RobloxAppEnums)
local Promise = require(AvatarExperienceSaveParent.Promise)
local LuauPolyfill = require(AvatarExperienceSaveParent.LuauPolyfill)
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout

local useHydrateEquippedAvatarOutfitId = AvatarExperienceCommon.Hooks.useHydrateEquippedAvatarOutfitId
local useSelectorSignal = AvatarExperienceCommon.Hooks.useSelectorSignal
local useSignal = AvatarExperienceCommon.Hooks.useSignal
local useComputedSignal = AvatarExperienceCommon.Hooks.useComputedSignal
local useDispatch = require(AvatarExperienceSaveParent.RoactUtils).Hooks.RoactRodux.useDispatch
local useStore = require(AvatarExperienceSaveParent.RoactUtils).Hooks.RoactRodux.useStore
local useNavigation = Navigation.useNavigation

local _AvatarSaveContext = require(script.Parent.AvatarSaveContext)
local SaveStatusEnum = require(AvatarExperienceSave.Enums.SaveStatusEnum)
local ToastType = ToastRodux.Enums.ToastType
local Actions = RoactNavigation.Actions
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local AppPage = RobloxAppEnums.AppPage
local CustomGetStateForAction = AvatarExperienceNavigation.Enums.CustomGetStateForAction

local saveAvatar = require(AvatarExperienceSave.Requests.saveAvatar)
local saveProfileConfiguration = require(AvatarExperienceSave.Requests.saveProfileConfiguration)

local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage

local CharacterHistoryStateChangeButtonActivated = AvatarExperienceCommon.State.Actions.CharacterHistoryStateChangeButtonActivated
local RegisterCustomGetStateForAction = AvatarExperienceNavigation.Actions.RegisterCustomGetStateForAction

local shouldInsertNewHistoryEntry = require(AvatarExperienceSave.Utils.shouldInsertNewHistoryEntry)
local shouldReplaceLastHistoryEntry = require(AvatarExperienceSave.Utils.shouldReplaceLastHistoryEntry)
local getSaveDict = require(AvatarExperienceSave.Utils.getSaveDict)
local checkHasChangesToSave = require(AvatarExperienceSave.Utils.checkHasChangesToSave)
local getInvalidAssetIdsToAssetTypeIdMap = require(AvatarExperienceSave.Utils.getInvalidAssetIdsToAssetTypeIdMap)
local removeInvalidAssetsFromCharacterData = require(AvatarExperienceSave.Utils.removeInvalidAssetsFromCharacterData)
local checkCharacterDataHasTryOnItems = require(AvatarExperienceSave.Utils.checkCharacterDataHasTryOnItems)
local selectCharacterData = require(AvatarExperienceSave.Selectors.selectCharacterData)
local selectHasAvatarData = require(AvatarExperienceSave.Selectors.selectHasAvatarData)
local NavigateToRoute = NavigationRodux.Thunks.NavigateToRoute
local SharedFlags = require(AvatarExperienceSaveParent.SharedFlags)
local FFlagSplitPaneAvatarInitialSnapshot = SharedFlags.FFlagSplitPaneAvatarInitialSnapshot
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(AvatarExperienceSaveParent.RobloxAppNavigation).NavigationCommands else nil
local buildHumanoidDescription = AvatarExperienceCommon.Utils.buildHumanoidDescription
local getGearAssetIdFromEquippedAssets = AvatarExperienceCommon.Utils.getGearAssetIdFromEquippedAssets

local getAssetIdToAssetTypeIdFromHumanoidDescription = AvatarExperienceCommon.Utils.getAssetIdToAssetTypeIdFromHumanoidDescription

local num1 = game:DefineFastInt("FIntAXMinSaveIntervalSeconds", 2)
local num2 = game:DefineFastInt("AXMaxUndoRedoHistory", 20)
local FFlagAXEnableManualSavingBlockingPrompt = AvatarExperienceFlags.FFlagAXEnableManualSavingBlockingPrompt
local FFlagAXBackgroundsPersistence = AvatarExperienceFlags.FFlagAXBackgroundsPersistence
local FFlagAXTimeoutAcknowledgementGating = AvatarExperienceFlags.FFlagAXTimeoutAcknowledgementGating
local FFlagAXMomentsLookTryOnDelayAutoSave = AvatarExperienceFlags.FFlagAXMomentsLookTryOnDelayAutoSave

local tbl1 = {
    toastMessage = "Feature.Avatar.Message.SaveThrottled",
    isLocalized = false,
    toastType = ToastType.InformationMessage
}
local tbl2 = {
    toastMessage = "Feature.Avatar.Message.SaveSuccessWithInvalidAssets",
    isLocalized = false,
    toastType = ToastType.SuccessConfirmation
}
local tbl3 = {
    toastMessage = "Feature.Avatar.Message.SaveSuccess",
    isLocalized = false,
    toastType = ToastType.SuccessConfirmation
}
local tbl4 = {
    toastMessage = "Feature.Avatar.Message.SaveFailure",
    isLocalized = false,
    toastType = ToastType.InformationMessage
}

local tbl5 = {
    Home = AppPage.Home,
    More = AppPage.More,
    Chat = AppPage.Chat,
    Games = AppPage.Games
}

local function buildHumanoidDescriptionForCharacterData(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    return buildHumanoidDescription({
        currentAssets = arg1.equipped.EquippedAssets,
        avatarScales = arg1.equipped.AvatarScales,
        bodyColor3s = arg1.equipped.BodyColor3s,
        emotesSlotInfo = arg1.equipped.EquippedEmotes.slotInfo
    })
end

local function useAvatarSaveContextProviderValue()
    if FFlagSplitPaneAvatarInitialSnapshot then
        useHydrateEquippedAvatarOutfitId()
    end
    local var1 = useDispatch()
    local var2 = useNavigation()

    local var3 = useSelectorSignal(selectCharacterData, tutils.deepEqual)
    local var4 = useSelectorSignal(selectHasAvatarData)

    local getHistorySignal, var6 = useSignal({})
    local getCurrentHistoryIndexSignal, var8 = useSignal(0)

    local getLastSuccessfullySavedStateSignal, var10 = useSignal(nil)

    local var11, var12 = useSignal(nil)
    local var13, var14 = useSignal(0)
    local var15, var16 = useSignal(false)
    local var17 = nil
    local var18 = nil
    if FFlagAXMomentsLookTryOnDelayAutoSave then
        var17, var18 = useSignal(nil)
    end

    local var19 = nil
    local var20 = nil
    local equippedAvatarOutfitIdStore

    if FFlagSplitPaneAvatarInitialSnapshot then
        local var21 = useStore()
        local appearanceSnapshotStore = AvatarExperienceCommon.Stores.getAppearanceSnapshotStore(false)
        equippedAvatarOutfitIdStore = AvatarExperienceCommon.Stores.getEquippedAvatarOutfitIdStore(false)
        local getLastEquippedAvatarOutfitId = equippedAvatarOutfitIdStore.getLastEquippedAvatarOutfitId

        React.useEffect(function()
            return Signals.createEffect(function(arg1)
                local lastEquippedOutfitId = getLastEquippedAvatarOutfitId(arg1)
                local var22 = getHistorySignal(false)
                local var23 = getCurrentHistoryIndexSignal(false)
                local var24 = var22[var23]
                if lastEquippedOutfitId == nil or not var24 or var24.lastEquippedOutfitId ~= nil then
                    return
                end
                local var25 = selectCharacterData(var21:getState())
                if not tutils.deepEqual(var24.equipped, var25.equipped) then
                    return
                end

                local var26 = table.clone(var22)
                local var27 = table.clone(var24)
                var27.lastEquippedOutfitId = lastEquippedOutfitId
                var26[var23] = var27
                var6(var26)
            end)
        end, {
            getLastEquippedAvatarOutfitId,
            getHistorySignal,
            getCurrentHistoryIndexSignal,
            var21,
            var6
        })

        var19 = React.useCallback(function(): boolean
            local lastEquippedOutfitId = getLastEquippedAvatarOutfitId(false)
            local state = var21:getState()
            if lastEquippedOutfitId == nil or not state.AvatarExperience.AvatarEditor.HasAvatarData then
                return false
            end
            local var22 = selectCharacterData(state)
            appearanceSnapshotStore.captureSnapshot({
                equipped = var22.equipped,
                tryOn = {
                    TryOn = {},
                    OutfitTryOn = {
                        TryOnItems = {}
                    },
                    LastSavedTriedOnOutfit = {}
                },
                lastEquippedOutfitId = lastEquippedOutfitId
            })
            return true
        end, { getLastEquippedAvatarOutfitId, var21, appearanceSnapshotStore })

        var20 = React.useCallback(function(): boolean
            local snapshot = appearanceSnapshotStore.getSnapshot(false)
            if snapshot == nil then
                return false
            end
            local var22 = tutils.deepCopy(snapshot)
            equippedAvatarOutfitIdStore.setLastEquippedAvatarOutfitId(var22.lastEquippedOutfitId)
            var21:dispatch(CharacterHistoryStateChangeButtonActivated(var22))
            return true
        end, { appearanceSnapshotStore, equippedAvatarOutfitIdStore, var21 })
    else
        equippedAvatarOutfitIdStore = nil
    end

    React.useEffect(function()
        return Signals.createEffect(function(arg1)
            local var21 = var4(arg1)
            local var22 = var3(arg1)
            local var23 = getHistorySignal(false)

            local var24 = var22.equipped.BodyPartRangeIds and tutils.fieldCount(var22.equipped.BodyPartRangeIds) > 0
            if not var21 or not var24 or #var23 ~= 0 then
                return
            end

            var6({ var22 })
            var8(1)

            var10(var22)
            var12(nil)
            var14(0)
        end)
    end, {})

    React.useEffect(function()
        return Signals.createEffect(function(arg1)
            local var21 = var3(arg1)
            local var22 = getHistorySignal(false)
            local var23 = getCurrentHistoryIndexSignal(false)
            local var24 = var22[var23] or var21
            if not (shouldInsertNewHistoryEntry(var24, var21) and #var22 > 0) then
                if shouldReplaceLastHistoryEntry(var24, var21) and #var22 > 0 then
                    local var25 = Dash.slice(var22)
                    var25[var23] = var21
                    var6(var25)
                    var8(var23)
                end
                return
            end

            local var25 = Dash.slice(var22, 1, var23)
            table.insert(var25, var21)
            local var26 = var23 + 1

            if #var25 > num2 then
                table.remove(var25, 1)
                var26 -= 1
            end
            var6(var25)
            var8(var26)
        end)
    end, {})

    local useCallback = React.useCallback
    local function func1(num3: number)
        local var21 = getHistorySignal(false)

        if num3 < 1 or #var21 < num3 then
            return nil
        end
        if FFlagSplitPaneAvatarInitialSnapshot then
            local lastEquippedOutfitId = var21[num3].lastEquippedOutfitId
            equippedAvatarOutfitIdStore.setLastEquippedAvatarOutfitId(lastEquippedOutfitId or "")
        end
        var8(num3)
        return var21[num3]
    end

    local var21 = if FFlagSplitPaneAvatarInitialSnapshot then equippedAvatarOutfitIdStore else nil
    local updateHistoryIndexAndGetCharacterData = useCallback(func1, { getHistorySignal, var8, var21 })

    local var23 = React.useCallback(function(tbl6)
        local var23 = getHistorySignal(false)
        local var24 = getCurrentHistoryIndexSignal(false)
        local var25 = var23[var24]
        if not var25 then
            return nil
        end

        local var26, var27 = removeInvalidAssetsFromCharacterData(var25, tbl6)
        if not var27 then
            return nil
        end

        var23[var24] = var26
        var6(var23)
        return var26
    end, { getHistorySignal, var6, var8 })

    local timeoutStatusStore = AvatarExperienceCommon.Stores.getTimeoutStatusStore()

    local getSaveEligibilityStatusSignal = useComputedSignal(function(arg1)
        if timeoutStatusStore and timeoutStatusStore.getIsTimedOut(arg1) then
            return SaveStatusEnum.TimedOut
        end

        local var24 = getHistorySignal(arg1)
        local var25 = getCurrentHistoryIndexSignal(arg1)
        local var26 = getLastSuccessfullySavedStateSignal(arg1)
        local var27 = var11(arg1)
        local var28 = var24[var25]

        if not (var28 and var26) then
            return SaveStatusEnum.NoData
        end

        if var27 then
            return SaveStatusEnum.Saving
        end

        if var26 and not checkHasChangesToSave(var28, var26) then
            return SaveStatusEnum.AlreadySaved
        end

        if checkCharacterDataHasTryOnItems(var28) then
            return SaveStatusEnum.HasTryOns
        end

        return SaveStatusEnum.Eligible
    end)

    local var25 = React.useCallback(function(arg1, arg2, arg3, _, arg4)
        local success = SaveStatusEnum.Success
        local var25

        if arg4.Assets then
            local invalidAssetIdsToAssetTypeIdMap = getInvalidAssetIdsToAssetTypeIdMap(
                getAssetIdToAssetTypeIdFromHumanoidDescription(arg1),
                getAssetIdToAssetTypeIdFromHumanoidDescription(arg2)
            )

            var25 = var23(invalidAssetIdsToAssetTypeIdMap)

            arg3 = removeInvalidAssetsFromCharacterData(arg3, invalidAssetIdsToAssetTypeIdMap)
        else
            var25 = nil
        end

        var10(arg3)
        var12(nil)

        if var25 ~= nil then
            success = SaveStatusEnum.SuccessWithInvalidAssets
        end

        if success == SaveStatusEnum.Success then
            var1(SetCurrentToastMessage(tbl3))
        elseif success == SaveStatusEnum.SuccessWithInvalidAssets then
            var1(SetCurrentToastMessage(tbl2))
        end

        if var25 then
            var1(CharacterHistoryStateChangeButtonActivated(var25))
        end

        return success
    end, {
        getHistorySignal,
        getCurrentHistoryIndexSignal,
        var10,
        var12,
        var23
    })

    local var26 = React.useCallback(function(throttled)
        var12(nil)
        if throttled == SaveStatusEnum.Throttled then
            var1(SetCurrentToastMessage(tbl1))
            return
        end
        var1(SetCurrentToastMessage(tbl4))
    end, { var12, var1 })

    local trySaveAvatar = React.useCallback(function()
        return Promise.new(function(callback, callback2)
            if timeoutStatusStore and timeoutStatusStore.getIsTimedOut(false) then
                if FFlagAXTimeoutAcknowledgementGating and timeoutStatusStore.getStatus(false).requiresAcknowledgement then
                    AvatarExperienceCommon.Utils.showAvatarChangeFeatureRestriction()
                    return
                end
                var26(SaveStatusEnum.TimedOut)
                return
            end

            local var27 = getHistorySignal(false)
            local var28 = getCurrentHistoryIndexSignal(false)
            local var29 = getLastSuccessfullySavedStateSignal(false)
            local var30 = var27[var28]

            if not var30 or not var29 then
                return
            end

            local var31 = var13(false)
            if var31 > 0 and os.time() - var31 < num1 then
                var26(SaveStatusEnum.Throttled)
                return
            end

            var12(var30)
            var14(os.time())
            local humanoidDescriptionForCharacterData = buildHumanoidDescriptionForCharacterData(var30)

            local var32 = Enum.HumanoidRigType[var30.equipped.AvatarType]
            local saveDict = getSaveDict(var30, var29)
            local backgroundAssetId = if FFlagAXBackgroundsPersistence then var30.equipped.BackgroundAssetId else nil
            local bool1 = saveDict.Background == true and backgroundAssetId ~= nil
            local var33 = AvatarExperienceFlags.FFlagAXProfileConfigurationMultiFieldApply and {
                BackgroundAssetId = backgroundAssetId
            }
                or backgroundAssetId

            local bool2 = false
            if FFlagAXBackgroundsPersistence then
                saveDict = Cryo.Dictionary.join(saveDict, { Background = Cryo.None })
                for _, value in saveDict do
                    if value then
                        bool2 = true
                        break
                    end
                end
            end

            if bool1 and not bool2 then
                saveProfileConfiguration(var33):andThen(function()
                    var16(false)
                    var25(humanoidDescriptionForCharacterData, humanoidDescriptionForCharacterData, var30, var29, saveDict)

                    callback()
                end):catch(function()
                    var16(false)
                    var26(SaveStatusEnum.Failure)
                    callback2()
                end)
                return
            end

            local var34 = if bool1 then saveProfileConfiguration(var33) else nil
            local gearAssetIdFromEquippedAssets = getGearAssetIdFromEquippedAssets(var30.equipped.EquippedAssets)
            saveAvatar(humanoidDescriptionForCharacterData, var32, saveDict, gearAssetIdFromEquippedAssets):andThen(function(arg1)
                var16(false)

                local function finishSuccess(arg2) -- Luacid: Inlined by compiler; 3 call sites recovered
                    var25(humanoidDescriptionForCharacterData, arg1.humanoidDescriptionWithValidAssets, arg2, var29, saveDict)

                    callback()
                end

                if not var34 then
                    finishSuccess(var30)

                    return
                end

                var34:andThen(function()
                    finishSuccess(var30)
                end, function()
                    local join = Cryo.Dictionary.join
                    local var35 = var30
                    local tbl6 = {
                        equipped = Cryo.Dictionary.join(
                            var30.equipped,
                            {
                                BackgroundAssetId = if var29.equipped.BackgroundAssetId ~= nil then var29.equipped.BackgroundAssetId else Cryo.None
                            }
                        )
                    }
                    finishSuccess((join(var35, tbl6)))
                end)
            end):catch(
                function(_)
                    var16(false)

                    if timeoutStatusStore then
                        timeoutStatusStore.fetchStatus()
                    end

                    var26(SaveStatusEnum.Failure)
                    callback2()
                end
            )
        end)
    end, {
        timeoutStatusStore,
        getHistorySignal,
        getCurrentHistoryIndexSignal,
        var10,
        var12,
        var14,
        var23,
        var26,
        var16
    })

    if FFlagAXEnableManualSavingBlockingPrompt then
        local var28 = React.useCallback(function(name: string)
            return function()
                trySaveAvatar():finally(function()
                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.to(NavigationCommands.fromLegacyPage({ name = name, skipSaveBlockingPrompt = true }))
                        return
                    end
                    var1(NavigateToRoute({{ name = name, skipSaveBlockingPrompt = true }}))
                end)
            end
        end, { trySaveAvatar, var1 })

        local useCallback2 = React.useCallback
        local function func2(name: string)
            return function()
                task.spawn(function()
                    local var29 = getLastSuccessfullySavedStateSignal(false)
                    if FFlagSplitPaneAvatarInitialSnapshot and var29 ~= nil then
                        equippedAvatarOutfitIdStore.setLastEquippedAvatarOutfitId(var29.lastEquippedOutfitId or "")
                    end

                    var1(CharacterHistoryStateChangeButtonActivated(var29))

                    task.wait()
                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.to(NavigationCommands.fromLegacyPage({ name = name, skipSaveBlockingPrompt = true }))
                        return
                    end
                    var1(NavigateToRoute({{ name = name, skipSaveBlockingPrompt = true }}))
                end)
            end
        end

        local var29 = if FFlagSplitPaneAvatarInitialSnapshot then equippedAvatarOutfitIdStore else nil
        local var30 = useCallback2(func2, { var1, getLastSuccessfullySavedStateSignal, var29 })

        local var31 = React.useCallback(function(arg1, arg2)
            local routeName = (arg1 or {}).routeName
            local params = (arg1 or {}).params

            if arg1.type == Actions.Back
                and not arg1.immediate
                and arg2.routes[#arg2.routes]
                and arg2.routes[#arg2.routes].routeName == AvatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt
            then
                return true, nil
            end

            if arg1.type ~= Actions.Navigate
                or tbl5[routeName] == nil
                or params ~= nil and tutils.fieldCount(params) ~= 0
                or getSaveEligibilityStatusSignal(false) ~= SaveStatusEnum.Eligible
            then
                return false, nil
            end

            if arg2.routes[#arg2.routes]
                and arg2.routes[#arg2.routes].routeName == AvatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt
            then
                return true, nil
            end

            local routes = Cryo.List.join(arg2.routes, {{
                key = AvatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt,
                routeName = AvatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt,
                params = {
                    saveAndContinue = var28(routeName),
                    continueWithoutSave = var30(routeName)
                }
            }})

            return true, Cryo.Dictionary.join(arg2, { routes = routes, index = #routes })
        end, { getSaveEligibilityStatusSignal, var28, var30 })

        React.useEffect(function()
            var2.dispatch(RegisterCustomGetStateForAction(CustomGetStateForAction.HandlerId.BlockAXExitOnUnsavedChanges, var31))
        end, { var2, var31 })
    end

    local var28 = nil
    local var29 = nil
    if FFlagAXMomentsLookTryOnDelayAutoSave then
        local var30 = React.useRef(nil)
        var28 = var30

        local var31 = React.useCallback(function(num3: number?)
            if var30.current ~= nil then
                clearTimeout(var30.current)
                var30.current = nil
            end
            if num3 == nil then
                return
            end
            var30.current = setTimeout(function()
                var30.current = nil
                local var31 = getSaveEligibilityStatusSignal(false)

                if var31 == SaveStatusEnum.Eligible or var31 == SaveStatusEnum.HasTryOns then
                    trySaveAvatar()
                end
            end, num3)
        end, { trySaveAvatar, getSaveEligibilityStatusSignal })
        var29 = var31

        React.useEffect(function()
            return function()
                var31(nil)
            end
        end, {})
    end

    React.useEffect(function()
        return Signals.createEffect(function(arg1)
            local var30 = getHistorySignal(arg1)
            if not var30[#var30] or not var15(false) then
                return
            end

            local var31 = getSaveEligibilityStatusSignal(false)

            if var31 ~= SaveStatusEnum.Eligible and var31 ~= SaveStatusEnum.HasTryOns then
                return
            end

            if FFlagAXMomentsLookTryOnDelayAutoSave and var28 and var29 and var17 and var17(false) ~= nil then
                if var28.current == nil then
                    var29(var17(false))
                end
            else
                trySaveAvatar()
            end
        end)
    end, {})

    local useCallback2 = React.useCallback
    local function func2(num3: number?)
        if FFlagAXMomentsLookTryOnDelayAutoSave and var18 then
            var18(num3)
            if var28 and var28.current ~= nil and var29 then
                var29(num3)
            end
        end
        var16(true)
    end

    local var30 = if FFlagAXMomentsLookTryOnDelayAutoSave then var18 else nil
    local var31 = if FFlagAXMomentsLookTryOnDelayAutoSave then var29 else nil
    local autoSaveNextNewSaveData = useCallback2(func2, { var16, var30, var31 })

    local useMemo = React.useMemo
    local function func3()
        return {
            captureAppearanceSnapshot = if FFlagSplitPaneAvatarInitialSnapshot then var19 else nil,
            restoreAppearanceSnapshot = if FFlagSplitPaneAvatarInitialSnapshot then var20 else nil,
            getHistorySignal = getHistorySignal,
            getCurrentHistoryIndexSignal = getCurrentHistoryIndexSignal,
            updateHistoryIndexAndGetCharacterData = updateHistoryIndexAndGetCharacterData,
            getLastSuccessfullySavedStateSignal = getLastSuccessfullySavedStateSignal,
            getSaveEligibilityStatusSignal = getSaveEligibilityStatusSignal,
            trySaveAvatar = trySaveAvatar,
            autoSaveNextNewSaveData = autoSaveNextNewSaveData
        }
    end

    local var33 = if FFlagSplitPaneAvatarInitialSnapshot then var19 else nil
    local var34 = if FFlagSplitPaneAvatarInitialSnapshot then var20 else nil
    return useMemo(func3, {
        getHistorySignal,
        getCurrentHistoryIndexSignal,
        updateHistoryIndexAndGetCharacterData,
        getLastSuccessfullySavedStateSignal,
        getSaveEligibilityStatusSignal,
        trySaveAvatar,
        autoSaveNextNewSaveData,
        var33,
        var34
    })
end

return useAvatarSaveContextProviderValue
