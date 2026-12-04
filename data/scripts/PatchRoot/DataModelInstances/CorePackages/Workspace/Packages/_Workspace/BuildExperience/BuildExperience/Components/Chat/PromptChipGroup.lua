-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)

local AnimatedChipGroupContainer = require(script.Parent.AnimatedChipGroup.AnimatedChipGroupContainer)
local _chatTypes = require(BuildExperience.Chat.chatTypes)

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)

local FIntBuildExperienceFTUXChipExhaustedThresholdPx = require(BuildExperience.Flags.FIntBuildExperienceFTUXChipExhaustedThresholdPx)

local FFlagBuildExperienceFTUXChipLoadInAnimation = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipLoadInAnimation)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)

local ChipGroup = Foundation.ChipGroup
local ChipGroupVariant = Foundation.Enums.ChipGroupVariant
local ChipSize = Foundation.Enums.ChipSize
local IconName = Foundation.Enums.IconName
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function getIconName(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    if arg1.value == "2D" then
        return IconName.SquareCheck
    elseif arg1.value == "3D" then
        return IconName.CubeVertexes
    end

    return IconName.PlusLarge
end

local function useChipExhaustionListener(tbl1)
    local var1 = React.useRef(nil)
    local var2 = React.useRef(false)
    local var3 = React.useRef(false)
    local var4 = React.useRef(tbl1.promptChips)

    React.useEffect(function()
        if var4.current ~= tbl1.promptChips then
            var2.current = false
            var3.current = false
        end
        var4.current = tbl1.promptChips
    end, { tbl1.promptChips })

    React.useEffect(function()
        local onExhausted = tbl1.onExhausted
        if onExhausted == nil then
            return
        end

        local current = var1.current
        if current == nil then
            return
        end

        local var5 = current:FindFirstChildWhichIsA("ScrollingFrame", true)
        if var5 == nil then
            return
        end

        local function checkExhaustion()
            if FFlagBuildFTUXChipInfiniteScroll and (tbl1.isLoading or #tbl1.promptChips == 0 or var3.current) then
                return
            end
            local var6 = var5.AbsoluteCanvasSize.X - var5.AbsoluteWindowSize.X

            if (not (var6 > 0) or not (var5.CanvasPosition.X >= var6 - FIntBuildExperienceFTUXChipExhaustedThresholdPx))
                and (not FFlagBuildFTUXChipInfiniteScroll or not (var5.AbsoluteWindowSize.X > 0) or not (var6 <= 0))
                or var2.current
            then
                return
            end
            var2.current = true
            local promptChips = tbl1.promptChips
            onExhausted(function(arg1)
                if FFlagBuildFTUXChipInfiniteScroll and not arg1 and var4.current == promptChips then
                    var2.current = false
                    var3.current = true
                end
            end)
        end

        local connection = var5:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
            if not var3.current then
                checkExhaustion()
                return
            end

            local var6 = var5.AbsoluteCanvasSize.X - var5.AbsoluteWindowSize.X

            if var6 > 0 and var5.CanvasPosition.X < var6 - FIntBuildExperienceFTUXChipExhaustedThresholdPx then
                var3.current = false
            end
        end)

        local connection2 = if FFlagBuildFTUXChipInfiniteScroll then var5:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(checkExhaustion) else nil
        local connection3 = if FFlagBuildFTUXChipInfiniteScroll then var5:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(checkExhaustion) else nil

        if FFlagBuildFTUXChipInfiniteScroll then
            checkExhaustion()
        end
        return function()
            connection:Disconnect()
            if connection2 then
                connection2:Disconnect()
            end
            if connection3 then
                connection3:Disconnect()
            end
        end
    end, { tbl1.onExhausted, tbl1.promptChips, tbl1.isLoading })

    return var1
end

local function PromptChipGroup(tbl1)
    local var1 = useTokens()
    local var2 = if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then useChipExhaustionListener(tbl1) else nil
    local chips = ({})
    for k, promptChip in tbl1.promptChips do
        local onActivated = tbl1.onActivated
        local tbl3 = {
            text = promptChip.value,
            leading = getIconName(promptChip),
            onActivated = onActivated ~= nil and function()
                onActivated(promptChip)
            end or nil
        }

        chips[k] = tbl3
    end

    local tbl3 = ({})
    if tbl1.isLoading and not FFlagBuildFTUXChipInfiniteScroll then
        for layoutOrder = 1, 3 do
            local str1 = `Skeleton{layoutOrder}`
            tbl3[str1] = React.createElement(Skeleton, {
                LayoutOrder = layoutOrder,
                radius = Radius.Circle,
                Size = UDim2.fromOffset(var1.Size.Size_2800, var1.Size.Size_800),
                testId = `PromptChipGroup.Skeleton{layoutOrder}`
            })
        end
    end

    local createElement = React.createElement
    local var3 = View
    local tbl4 = {
        LayoutOrder = tbl1.LayoutOrder,
        tag = "col size-full-0 auto-y padding-bottom-large padding-top-small clip",
        testId = "PromptChipGroup"
    }

    local tbl5 = { Content = 0 }
    local element

    if tbl1.isLoading and not FFlagBuildFTUXChipInfiniteScroll then
        element = React.createElement(View, { tag = "row gap-small size-full-0 auto-y", testId = "PromptChipGroup.Skeletons" }, tbl3)
    elseif (FFlagBuildExperienceFTUXChipLoadInAnimation or FFlagBuildFTUXChipInfiniteScroll) and (#chips > 0 or tbl1.isLoading) then
        element = React.createElement(AnimatedChipGroupContainer, {
            chips = chips,
            chipGroupRef = var2,
            animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
            skeletonCount = if tbl1.isLoading then FFlagBuildFTUXChipInfiniteScroll and #chips > 0 and 1 or 3 else 0
        })
    else
        local createElement2 = React.createElement
        local var4 = ChipGroup
        local tbl6 = {
            chips = chips,
            size = ChipSize.Medium,
            variant = ChipGroupVariant.Row,
            ref = 0,
            testId = "PromptChipGroup.Chips"
        }

        if not (FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll) then
            var2 = nil
        end

        tbl6.ref = var2
        element = createElement2(var4, tbl6)
    end

    tbl5.Content = element
    return createElement(var3, tbl4, tbl5)
end

return PromptChipGroup
