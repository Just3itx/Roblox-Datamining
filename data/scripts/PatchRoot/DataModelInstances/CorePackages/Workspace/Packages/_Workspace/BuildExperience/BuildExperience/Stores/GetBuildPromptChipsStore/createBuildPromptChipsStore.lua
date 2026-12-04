-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:11:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local CreatorAgentChat = require(BuildExperienceParent.DataHydration.CreatorAgentChat)
local Signals = require(BuildExperienceParent.Signals)

local _chatTypes = require(BuildExperience.Chat.chatTypes)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local PROMPT_CHIPS_STATUS = require(script.Parent.promptChipsStatus).PROMPT_CHIPS_STATUS

local function createBuildPromptChipsStore(tbl1)
    local var1 = if tbl1 ~= nil and tbl1.requestSuggestions ~= nil then tbl1.requestSuggestions else CreatorAgentChat.requestBuildSuggestions
    local getChips, var3 = Signals.createSignal({})

    local getStatus, var5 = Signals.createSignal(PROMPT_CHIPS_STATUS.Idle)

    local func1 = nil
    local num1 = 0
    local var6 = nil

    local function cancel() -- Luacid: Inlined by compiler; 3 call sites recovered
        num1 += 1
        if func1 ~= nil then
            func1()
            func1 = nil
        end
    end

    local function cacheContinuation(arg1, prompt: string)
        if arg1.cursor == nil then
            var6 = nil
            return
        end

        if arg1.seed == nil then
            warn("Build suggestions response has a cursor without a seed")
            var6 = nil
            return
        end
        var6 = {
            prompt = arg1.prompt or prompt,
            seed = arg1.seed,
            cursor = arg1.cursor
        }
    end

    local function startRequest(arg1, callback: ((...any) -> (...any))?, callback2: (...any) -> (...any)): boolean
        cancel()
        local num2 = num1
        if callback ~= nil then
            callback()
        end
        var5(PROMPT_CHIPS_STATUS.Loading)
        local var7 = var1(arg1)

        local bool1 = false
        local effect = Signals.createEffect(function(arg2)
            local var8 = var7.state(arg2)
            if bool1 or var8.status == "pending" then
                return
            end
            bool1 = true
            callback2(var8.status == "succeeded", var8.result)
        end)

        if num2 ~= num1 then
            effect()
            var7.dispose()
            return false
        end
        func1 = function()
            effect()
            var7.dispose()
        end
        return true
    end

    return {
        getChips = getChips,
        getStatus = getStatus,
        requestChips = function(tbl2, callback: ((...any) -> (...any))?, callback2: ((...any) -> (...any))?)
            if FFlagBuildFTUXChipInfiniteScroll then
                local func2 = startRequest
                local tbl3 = {
                    prompt = tbl2.prompt,
                    selectedChip = if tbl2.selectedChip == nil then nil else tbl2.selectedChip.value
                }

                func2(tbl3, function()
                    var6 = nil
                    var3({})
                end, function(arg1, arg2)
                    if arg1 and arg2 ~= nil then
                        cacheContinuation(arg2, tbl2.prompt)
                        var3(arg2.chips)
                        var5(PROMPT_CHIPS_STATUS.Succeeded)
                        if arg2.prompt ~= nil and callback ~= nil then
                            callback(arg2.prompt)
                        end
                        if callback2 ~= nil then
                            callback2(true)
                        end
                    else
                        var3({})
                        var5(PROMPT_CHIPS_STATUS.Failed)
                        if callback2 ~= nil then
                            callback2(false)
                        end
                    end
                end)

                return
            end

            cancel()
            local num2 = num1
            var5(PROMPT_CHIPS_STATUS.Loading)

            local var7 = var1({ prompt = tbl2.prompt, selectedChip = if tbl2.selectedChip == nil then nil else tbl2.selectedChip.value })

            local bool1 = false
            local effect = Signals.createEffect(function(arg1)
                local var8 = var7.state(arg1)
                if bool1 or var8.status == "pending" then
                    return
                end
                bool1 = true

                local result = var8.result
                if var8.status == "succeeded" and result ~= nil then
                    var3(result.chips)
                    var5(PROMPT_CHIPS_STATUS.Succeeded)
                    if result.prompt ~= nil and callback ~= nil then
                        callback(result.prompt)
                    end
                    if callback2 ~= nil then
                        callback2(true)
                    end
                else
                    var3({})
                    var5(PROMPT_CHIPS_STATUS.Failed)
                    if callback2 ~= nil then
                        callback2(false)
                    end
                end
            end)

            if num2 ~= num1 then
                effect()
                var7.dispose()
                return
            end
            func1 = function()
                effect()
                var7.dispose()
            end
        end,
        requestNextPage = function(callback: ((...any) -> (...any))?)
            if var6 == nil or getStatus() == PROMPT_CHIPS_STATUS.Loading then
                return false
            end

            local var7 = var6
            return (startRequest({
                prompt = var7.prompt,
                seed = var7.seed,
                cursor = var7.cursor
            }, nil, function(arg1, arg2)
                if arg1 and arg2 ~= nil then
                    local var8 = table.clone(getChips())
                    for _, chip in arg2.chips do
                        table.insert(var8, chip)
                    end
                    cacheContinuation(arg2, var7.prompt)
                    var3(var8)
                end
                var5(PROMPT_CHIPS_STATUS.Succeeded)
                if callback ~= nil then
                    callback(arg1 and arg2 ~= nil)
                end
            end))
        end,
        reset = function()
            cancel()

            if FFlagBuildFTUXChipInfiniteScroll then
                var6 = nil
            end
            var3({})
            var5(PROMPT_CHIPS_STATUS.Idle)
        end
    }
end
return createBuildPromptChipsStore
