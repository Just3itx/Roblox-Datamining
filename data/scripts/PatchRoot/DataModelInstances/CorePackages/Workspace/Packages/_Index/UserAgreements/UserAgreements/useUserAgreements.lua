-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:51:46Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local UserAgreementsParent = script:FindFirstAncestor("UserAgreements").Parent

local React = require(UserAgreementsParent.React)
local useSelector = require(UserAgreementsParent.RoactUtils).Hooks.RoactRodux.useSelector
local useDispatch = require(UserAgreementsParent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSignalState = require(UserAgreementsParent.SignalsReact).useSignalState

local useRoactService = require(UserAgreementsParent.RobloxAppHooks).useRoactService
local RoactNetworking = require(UserAgreementsParent.RoactServiceTags).RoactNetworking
local RoactAnalytics = require(UserAgreementsParent.RoactServiceTags).RoactAnalytics
local AppAppLifecycleObserverService = require(UserAgreementsParent.RoactServiceTags).AppAppLifecycleObserverService

local LoginStatus = require(UserAgreementsParent.RobloxAppEnums).LoginStatus

local FFlagUseSignalsForAuthenticationStatus = require(UserAgreementsParent.SharedFlags).FFlagUseSignalsForAuthenticationStatus
local GetAuthenticationStatusStore = if FFlagUseSignalsForAuthenticationStatus then require(UserAgreementsParent.AuthenticationStatus).GetAuthenticationStatusStore else nil
local SetCentralOverlay = require(UserAgreementsParent.CentralOverlay).Actions.SetCentralOverlay
local CentralOverlayType = require(UserAgreementsParent.RobloxAppEnums).CentralOverlayType
local FetchUpdatedUserAgreements = require(script.Parent.FetchUpdatedUserAgreements)

local useAppPolicy = require(UserAgreementsParent.UniversalAppPolicy).useAppPolicy
local GetFFlagUseUpdatedVNGAgreementsWorkflow = require(UserAgreementsParent.SharedFlags).GetFFlagUseUpdatedVNGAgreementsWorkflow

local function selectIsUserLoggedIn(arg1): boolean
    return arg1.AuthenticationStatus.status == LoginStatus.LOGGED_IN
end

local function showOverlay(callback, arg1, agreements, agreementAccepted)
    callback(
        SetCentralOverlay(
            arg1,
            { agreements = agreements, agreementAccepted = agreementAccepted },
            { DisableBackButtonClose = true }
        )
    )
end

local function shouldShowVngOverlay(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    for _, value in arg1 do
        if value.action == "ConvertToVngUser" then
            return true
        end
    end
    return false
end

local function useFetchAndHandle()
    local var1 = useRoactService(RoactNetworking)
    local var2 = useRoactService(RoactAnalytics)
    local var3 = useDispatch()

    local var4 = if GetFFlagUseUpdatedVNGAgreementsWorkflow() then useAppPolicy(function(arg1)
        return arg1.getVNGFormRequired()
    end) else nil

    local function func1() end
    if GetFFlagUseUpdatedVNGAgreementsWorkflow() then
        func1 = var4 and function()
            var3(SetCentralOverlay(CentralOverlayType.VngContactInfoFormWebviewPopup, {}, { DisableBackButtonClose = true }))
        end or func1
    end

    return React.useCallback(function()
        if not (var1 and var2 and var3) then
            return
        end

        if GetFFlagUseUpdatedVNGAgreementsWorkflow() and var4 then
            var3(SetCentralOverlay(CentralOverlayType.VngComplianceLoadingPopup, {}, { DisableBackButtonClose = true }))
        end

        FetchUpdatedUserAgreements(var1, var2):andThen(function(agreements)
            if not agreements or #agreements == 0 then
                if GetFFlagUseUpdatedVNGAgreementsWorkflow() then
                    func1()
                end

                return
            end

            if not shouldShowVngOverlay(agreements) then
                showOverlay(var3, CentralOverlayType.UserAgreementsUpdatedPopup, agreements, nil)
                return
            end

            if GetFFlagUseUpdatedVNGAgreementsWorkflow() then
                showOverlay(var3, CentralOverlayType.VNGUserAgreementsPopup, agreements, func1)
                return
            end
            showOverlay(var3, CentralOverlayType.VNGUserAgreementsPopup, agreements, function(_)
                var3(SetCentralOverlay(CentralOverlayType.VngContactInfoFormWebviewPopup, {}))
            end)
        end, function(_)
            if GetFFlagUseUpdatedVNGAgreementsWorkflow() then
                func1()
            end
        end)
    end, { var1, var2, var3 })
end

local function useFetchOnForegrounded()
    local var1 = useRoactService(AppAppLifecycleObserverService)
    local bool1 = if FFlagUseSignalsForAuthenticationStatus then useSignalState(GetAuthenticationStatusStore(false).getStatus) == LoginStatus.LOGGED_IN else useSelector(selectIsUserLoggedIn)
    local var2 = useFetchAndHandle()

    React.useEffect(function()
        if var1 and bool1 then
            local connection = var1.OnBecomeActive:Connect(var2)
            return function()
                connection:Disconnect()
            end
        end
    end, { var1, bool1, var2 })
end

local function useFetchOnUserChanged()
    local var1 = useFetchAndHandle()
    local bool1 = if FFlagUseSignalsForAuthenticationStatus then useSignalState(GetAuthenticationStatusStore(false).getStatus) == LoginStatus.LOGGED_IN else useSelector(selectIsUserLoggedIn)

    local var2 = useAppPolicy(function(arg1)
        return arg1.getCheckUserAgreementsUpdatedOnLogin()
    end)
    local var3, var4 = React.useState(false)

    React.useEffect(function()
        if not bool1 then
            var4(false)
            return
        end

        if var2 and not var3 then
            var4(true)
            var1()
        end
    end, {
        var1,
        bool1,
        var3,
        var2
    })
end

local function useUserAgreements()
    useFetchOnUserChanged()
    useFetchOnForegrounded()
end

return useUserAgreements
