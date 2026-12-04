-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:11:13Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local ProfilePlatformParent = ProfilePlatform.Parent
local React = require(ProfilePlatformParent.React)
local useTopBarHeight = require(ProfilePlatformParent.RobloxAppHooks).useTopBarHeight
local PeekViewState = require(ProfilePlatformParent.PeekView).PeekViewState

local Enums = require(ProfilePlatform.Common.Enums)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local FFlagFixCommunityProfileWideCoverLayout = require(ProfilePlatform.Flags.FFlagFixCommunityProfileWideCoverLayout)
local FFlagProfileInspectAvatarSlideIn = require(ProfilePlatformParent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local FFlagProfileInspectAvatarShopChip = require(ProfilePlatformParent.SharedFlags).FFlagProfileInspectAvatarShopChip
local FFlagProfilePlatformSeededPymk = require(ProfilePlatformParent.SharedFlags).FFlagProfilePlatformSeededPymk

local ProfileScrollContext = require(script.Parent.ProfileScrollContext)

return function(tbl1)
    local var1 = useProfileFormFactor()

    local peekViewOpenPercent, setPeekViewOpenPercent = React.useState(if var1.formFactor == Enums.ProfileFormFactor.PeekView then 0 else 1)
    local var4 = nil
    local var5 = nil
    if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then
        local var6, var7 = React.useState(false)
        var5 = var7
        var4 = var1.formFactor ~= Enums.ProfileFormFactor.PeekView or var1.isFullView or var6
    end
    local var6 = nil
    local var7 = nil
    local var8 = nil
    if FFlagProfilePlatformSeededPymk then
        var6, var7 = React.useState(nil)
        var8 = React.useCallback(function()
            var7(function(brief)
                return if brief == PeekViewState.Brief then PeekViewState.Full else brief
            end)
        end, {})
    end
    local var9, setAbsoluteYPosition = React.useState(0)
    local var11 = useTopBarHeight()

    local scrollY = React.useMemo(function(): number
        local var12 = if FFlagFixCommunityProfileWideCoverLayout then if var1.isFullView or var1.formFactor == Enums.ProfileFormFactor.Wide then 0 else var11 elseif var1.isFullView then 0 else var11

        if var1.formFactor == Enums.ProfileFormFactor.PeekView and not var1.isFullView then
            var12 += 25
        end
        return math.max(var12 - var9, 0)
    end, { var11, var9, var1 })

    local useMemo = React.useMemo
    local function func1()
        return {
            scrollY = scrollY,
            setAbsoluteYPosition = setAbsoluteYPosition,
            peekViewOpenPercent = peekViewOpenPercent,
            setPeekViewOpenPercent = setPeekViewOpenPercent,
            isPeekViewFullyOpen = if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then var4 else nil,
            setIsPeekViewFullyOpen = if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then var5 else nil,
            peekViewState = if FFlagProfilePlatformSeededPymk then var6 else nil,
            setPeekViewState = if FFlagProfilePlatformSeededPymk then var7 else nil,
            requestFullView = if FFlagProfilePlatformSeededPymk then var8 else nil
        }
    end

    local var13 = var4
    local var14 = var5
    local var15 = if FFlagProfilePlatformSeededPymk then var6 else nil
    local var16 = if FFlagProfilePlatformSeededPymk then var7 else nil
    local var17 = if FFlagProfilePlatformSeededPymk then var8 else nil
    local value = useMemo(
        func1,
        {
            scrollY,
            setAbsoluteYPosition,
            peekViewOpenPercent,
            setPeekViewOpenPercent,
            var13,
            var14,
            var15,
            var16,
            var17
        }
    )

    return React.createElement(ProfileScrollContext.Provider, { value = value }, tbl1.children)
end
