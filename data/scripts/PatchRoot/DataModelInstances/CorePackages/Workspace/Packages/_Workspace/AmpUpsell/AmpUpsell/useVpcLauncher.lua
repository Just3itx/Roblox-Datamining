-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:22:06Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParent = script.Parent
local scriptParentParent = scriptParent.Parent

local React = require(scriptParentParent.React)
local useDispatch = require(scriptParentParent.RoactUtils).Hooks.RoactRodux.useDispatch
local SharedFlags = require(scriptParentParent.SharedFlags)
local _Types = require(scriptParent.Common.Types)
local GetFFlagEnableAmpVPCPrologue = require(scriptParent.Flags.GetFFlagEnableAmpVPCPrologue)
local GetFFlagEnableReusableVPCPrologue = require(scriptParent.Flags.GetFFlagEnableReusableVPCPrologue)

local function useVpcLauncher()
    local var1 = useDispatch()
    local bool1 = game.GameId ~= 0

    return React.useCallback(function(tbl1)
        local request = tbl1.request
        local legacy = tbl1.legacy
        local launchAmpUpsell = nil
        if not bool1 and not tbl1.inExperience and SharedFlags.FFlagEnableAmpV2Wizard then
            local var2 = require(scriptParentParent.UniversalAppPolicy).getAppFeaturePolicies()

            if var2.getUseAmpV2WizardForVpc() and table.find(var2.getAmpV2VpcExcludedRequestTypes(), request.requestType) == nil then
                local ampV2Wizard = require(scriptParentParent.AmpV2Wizard)
                if ampV2Wizard.FFlagAmpV2WizardTerminalOutcome then
                    launchAmpUpsell = ampV2Wizard.launchAmpUpsell
                end
            end
        end

        if not launchAmpUpsell then
            local function onLegacyComplete(arg1, arg2)
                if tbl1.popBeforeLegacyCompletion then
                    if SharedFlags.FFlagSignalsNavP3Dispatch then
                        require(scriptParentParent.RobloxAppNavigation).NavigationCommands.back(true)
                    else
                        var1(require(scriptParentParent.NavigationRodux).Thunks.NavigateBack(true))
                    end
                end
                legacy.completionCallback(arg1, arg2)
            end
            if tbl1.legacyUseStandalone then
                require(scriptParent.Components.InExpAmpWizardController).OpenAmpWizardContainerInExp(
                    legacy.featureName,
                    onLegacyComplete,
                    legacy.recourseData,
                    legacy.entryPointEventCtx,
                    legacy.extraParameters,
                    legacy.nameSpace,
                    nil,
                    nil,
                    nil,
                    legacy.usePrologue,
                    legacy.prologueOptions
                )
                return
            end

            var1(
                require(scriptParent.Common.OpenAmpWizardContainer)(
                    legacy.featureName,
                    onLegacyComplete,
                    legacy.recourseData,
                    legacy.entryPointEventCtx,
                    legacy.extraParameters,
                    legacy.nameSpace,
                    nil,
                    nil,
                    nil,
                    legacy.usePrologue,
                    legacy.prologueOptions
                )
            )

            return
        end

        local prologueOptions = legacy.prologueOptions
        local usePrologue = legacy.usePrologue == true and GetFFlagEnableAmpVPCPrologue()
        local config = if usePrologue and GetFFlagEnableReusableVPCPrologue() and prologueOptions then prologueOptions.config else nil
        local odpEventUniverseId = if prologueOptions then prologueOptions.odpEventUniverseId else nil
        local universeId = if request.requestDetails then request.requestDetails.universeId else nil
        local fFlagLuaAppOdpPrologueAnalytics = SharedFlags.FFlagLuaAppOdpPrologueAnalytics

        if fFlagLuaAppOdpPrologueAnalytics then
            if legacy.entryPointEventCtx == "parentalEntrySettings" then
                fFlagLuaAppOdpPrologueAnalytics = true
            elseif legacy.entryPointEventCtx ~= "gameJoinContentMaturityLock" then
                fFlagLuaAppOdpPrologueAnalytics = false
            elseif odpEventUniverseId ~= nil and odpEventUniverseId ~= "" then
                fFlagLuaAppOdpPrologueAnalytics = true
            elseif universeId == nil then
                fFlagLuaAppOdpPrologueAnalytics = false
            else
                fFlagLuaAppOdpPrologueAnalytics = tostring(universeId) ~= ""
            end
        end

        return var1(
            launchAmpUpsell({
                surface = tbl1.surface or "AmpWizardContainer",
                odpEventContext = legacy.entryPointEventCtx,
                odpEventUniverseId = odpEventUniverseId,
                onEvent = function(arg1)
                    if not usePrologue or fFlagLuaAppOdpPrologueAnalytics or arg1.node ~= "Prologue" or prologueOptions == nil then
                        return
                    end
                    if arg1.outcome == "ODP" or arg1.outcome == "Remote" then
                        if prologueOptions.onConfirm then
                            prologueOptions.onConfirm()
                        end
                    elseif arg1.outcome == "Cancel" and prologueOptions.onCancel then
                        prologueOptions.onCancel()
                    end
                end
            }, {
                flow = {
                    name = "VPC",
                    props = {
                        requestType = request.requestType,
                        requestDetails = request.requestDetails
                    }
                },
                extraProps = {
                    usePrologue = usePrologue,
                    prologueCopy = config
                        and (config.titleText ~= nil or config.bodyText ~= nil or config.confirmText ~= nil)
                        and {
                            title = config.titleText,
                            description = config.bodyText,
                            confirmLabel = config.confirmText
                        }
                        or nil
                }
            }, true)
        ):andThen(
            function<T>(arg1: T): T
                tbl1.onComplete(arg1)
                return arg1
            end
        )
    end, { var1, bool1 })
end

return useVpcLauncher
