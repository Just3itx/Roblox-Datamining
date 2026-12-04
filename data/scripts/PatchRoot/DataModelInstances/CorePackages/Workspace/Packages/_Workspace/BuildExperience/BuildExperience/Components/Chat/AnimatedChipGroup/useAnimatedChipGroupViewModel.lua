-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:39Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(BuildExperienceParent.Foundation)
local Motion = require(BuildExperienceParent.Motion)
local React = require(BuildExperienceParent.React)

local _AnimatedChipGroupView = require(script.Parent.AnimatedChipGroupView)
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

local function useAnimatedChipGroupViewModel(tbl1)
    local reducedMotion = usePreferences().reducedMotion
    local tokens = useTokens()
    local chipsLen = #tbl1.chips
    local num1 = if tbl1.animateChips and chipsLen > 0 then (chipsLen - 1) * 0.15 + 0.25 else 0

    local var2, var3 = Motion.useMotion({ seconds = if reducedMotion then num1 else 0 })

    local current = React.useRef({ count = 0, startTimes = {}, duration = 0 }).current
    if chipsLen < current.count then
        current.count = 0
        current.startTimes = {}
        current.duration = 0
    end
    if tbl1.animateChips then
        local var4 = if reducedMotion and current.duration == 0 then 0 else var2.seconds:getValue()
        for i = current.count + 1, chipsLen do
            local var5 = current.startTimes[i - 1]
            local startTimes = current.startTimes
            local var6 = if var5 == nil then var4 else math.max(var4, var5 + 0.15)
            startTimes[i] = var6
        end

        if current.count < chipsLen then
            current.duration = current.startTimes[chipsLen] + 0.25
        end
    end
    current.count = chipsLen
    local seconds = if tbl1.animateChips then current.duration else 0

    React.useEffect(function()
        local num2 = math.max(0, seconds - var2.seconds:getValue())
        var3(
            Motion.createState(
                { seconds = seconds },
                {
                    default = Motion.transition({ duration = if reducedMotion then 0 else num2, easingStyle = Enum.EasingStyle.Linear })
                }
            )
        )
    end, {
        var3,
        seconds,
        reducedMotion,
        var2.seconds
    })
    local chipAnimationStates = ({})
    for k in tbl1.chips do
        local var5 = current.startTimes[k] or 0
        local tbl3 = {
            hasStarted = var2.seconds:map(function(num2: number): boolean
                return not tbl1.animateChips or var5 <= num2
            end),
            groupTransparency = var2.seconds:map(function(num2: number): number
                if not tbl1.animateChips then
                    return 0
                end
                return 1 - math.clamp((num2 - var5) / 0.25, 0, 1)
            end)
        }

        chipAnimationStates[k] = tbl3
    end

    return {
        chips = tbl1.chips,
        chipGroupRef = tbl1.chipGroupRef,
        chipAnimationStates = chipAnimationStates,
        skeletonCount = tbl1.skeletonCount,
        tokens = tokens
    }
end

return useAnimatedChipGroupViewModel
