-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:21:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUiParent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent

local DataHydration = require(ExperienceStoreServerDrivenUiParent.DataHydration)
local Foundation = require(ExperienceStoreServerDrivenUiParent.Foundation)
local Signals = require(ExperienceStoreServerDrivenUiParent.Signals)
local getSduiPageEntrySnackbarStore = require(ExperienceStoreServerDrivenUiParent.SduiSharedUtilities).getSduiPageEntrySnackbarStore

local SduiCoreSystem = require(ExperienceStoreServerDrivenUiParent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

local tbl1 = { FloodCheckThresholdMet = "Feature.Toast.VoteError.FloodCheckThresholdMet" }

local function showVoteErrorSnackbar(arg1, reasonForNotVoteable: string?)
    local configKey = arg1.configKey
    if configKey == nil then
        return
    end
    local var1 = reasonForNotVoteable and tbl1[reasonForNotVoteable] or "Feature.Toast.VoteError.NotSaved"

    local success, result = pcall(function()
        getSduiPageEntrySnackbarStore().show(
            configKey,
            {
                title = arg1.dependencies.localization:Format(var1),
                icon = Foundation.Enums.IconName.X
            }
        )
    end)

    if not success then
        arg1.dependencies.logger.reportError(
            SduiErrorType.FailedToExecuteAction,
            {
                name = SduiActionType.ToggleGamePassVote,
                message = tostring(result)
            },
            arg1.appPage
        )
    end
end

local tbl2 = ({})

local function SduiToggleGamePassVoteAction(arg1, _, arg2)
    local actionParams = arg1 and arg1.actionParams
    if actionParams == nil then
        arg2.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.ToggleGamePassVote,
                message = "Missing actionParams"
            },
            arg2.appPage
        )
        return
    end

    local gamePassId = actionParams.gamePassId
    local voteDirection = actionParams.voteDirection
    if gamePassId == nil or typeof(voteDirection) ~= "boolean" then
        arg2.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.ToggleGamePassVote,
                message = "Missing gamePassId or voteDirection"
            },
            arg2.appPage
        )
        return
    end
    local str1 = tostring(gamePassId)

    local gamePassVoteStore = DataHydration.Game.getGamePassVoteStore(false)
    local var1 = gamePassVoteStore.getGamePassVote(str1).data(false)

    if (if var1 then var1.userVote else nil) == voteDirection then
        voteDirection = nil
    end

    local bool1 = actionParams.isOwned == false
    local var2 = gamePassVoteStore.updateUserVote(str1, voteDirection, bool1)

    local tbl3 = {}
    local bool2 = false
    local function stopWatching() -- Luacid: Inlined by compiler; 1 call site recovered
        bool2 = true
        local var3 = tbl2[tbl3]
        tbl2[tbl3] = nil
        if var3 then
            var3()
        end
    end

    local effect = Signals.createEffect(function(arg3)
        local var3 = var2(arg3)
        if var3 == nil then
            return
        end

        stopWatching()

        if var3.type == "error" then
            showVoteErrorSnackbar(arg2, var3.reasonForNotVoteable)
        end
    end)
    if bool2 then
        effect()
    else
        tbl2[tbl3] = effect
    end
end

return SduiToggleGamePassVoteAction
