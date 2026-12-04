-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:02:09Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local MomentsCommonParent = MomentsCommon.Parent

local React = require(MomentsCommonParent.React)
local useSignalState = require(MomentsCommonParent.SignalsReact).useSignalState
local SharedFlags = require(MomentsCommonParent.SharedFlags)
local var1 = require(MomentsCommonParent.Loggers).Logger:new("Moments.Gating")

local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagArgoEnableMoments = SharedFlags.FFlagArgoEnableMoments
local bool1 = game:DefineFastFlag("DebugMomentsGating", false)
local FFlagFlyoutRemoveMomentsForArgoEnabled = SharedFlags.FFlagFlyoutRemoveMomentsForArgoEnabled

local GetMomentsCapabilities = require(MomentsCommon.Stores.GetMomentsCapabilities)
local getIsSupportedOnPlatform = if FFlagFlyoutRemoveMomentsForArgoEnabled then require(MomentsCommon.Utils.getIsSupportedOnPlatform) else nil

local function useMomentsGating()
    local isMasterEnabled = FFlagEnableArgus

    local momentsCapabilities = GetMomentsCapabilities(false)
    local isAmpPolicyEnabled = useSignalState(momentsCapabilities.getHasMomentsAccess)
    local var4 = useSignalState(momentsCapabilities.getIsInfluencerContentEnabled)

    local var5 = useSignalState(momentsCapabilities.getCanCreateMoments)
    local isSupportedOnPlatform = if FFlagFlyoutRemoveMomentsForArgoEnabled then getIsSupportedOnPlatform() else false
    local var6 = isMasterEnabled and isAmpPolicyEnabled

    local var7 = React.useMemo(function()
        return {
            isMasterEnabled = isMasterEnabled,
            isAmpPolicyEnabled = isAmpPolicyEnabled,
            isMomentsEnabled = var6,
            isSupportedOnPlatform = isSupportedOnPlatform,
            isFlyoutEntryEnabled = var6,
            isTabEnabled = FFlagArgoEnableMoments and var6,
            isCreationEnabled = var6 and var5,
            platformIntegrationEnabled = var6,
            influencerUploadsEnabled = var6 and var4
        }
    end, {
        isMasterEnabled,
        isAmpPolicyEnabled,
        var6,
        isSupportedOnPlatform,
        isAmpPolicyEnabled,
        var4,
        var5
    })

    React.useEffect(function()
        if not bool1 then
            return
        end

        local var8 = var1

        local str1 = tostring(var7.isMasterEnabled)
        local str2 = tostring(var7.isAmpPolicyEnabled)
        local str3 = tostring(var7.isMomentsEnabled)
        local str4 = tostring(var7.isSupportedOnPlatform)
        local str5 = tostring(var7.platformIntegrationEnabled)
        local str6 = tostring(var7.influencerUploadsEnabled)
        local str7 = tostring(var7.isCreationEnabled)
        local str8 = tostring(var7.isFlyoutEntryEnabled)
        local isTabEnabled = var7.isTabEnabled
        var8:debug(
            "Moments.Gating master={} ampPolicy={} moments={} supportedOnPlatform={} platformIntegration={} influencerUploads={} creation={} flyout={} tab={} forceAll={}",
            str1,
            str2,
            str3,
            str4,
            str5,
            str6,
            str7,
            str8,
            tostring(isTabEnabled),
            tostring(FFlagArgoEnableMoments)
        )
    end, { bool1, var7 })

    return var7
end

return useMomentsGating
