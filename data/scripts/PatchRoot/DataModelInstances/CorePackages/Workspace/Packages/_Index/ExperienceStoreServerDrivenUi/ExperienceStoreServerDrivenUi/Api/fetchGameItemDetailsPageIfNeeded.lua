-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:21:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local ExperienceStoreServerDrivenUiParent = ExperienceStoreServerDrivenUi.Parent

local AppPage = require(ExperienceStoreServerDrivenUiParent.RobloxAppEnums).AppPage
local DataHydration = require(ExperienceStoreServerDrivenUiParent.DataHydration)
local SduiSharedUtilities = require(ExperienceStoreServerDrivenUiParent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local getGameItemDetailsUrl = require(ExperienceStoreServerDrivenUi.Api.getGameItemDetailsUrl)
local getGameItemDetailsPageKey = require(ExperienceStoreServerDrivenUi.Utils.getGameItemDetailsPageKey)
local reportMissingGameItemFields = require(ExperienceStoreServerDrivenUi.Utils.reportMissingGameItemFields)

local FStringDebugGameItemDetailsMockPageIdentifier = require(ExperienceStoreServerDrivenUi.Flags.FStringDebugGameItemDetailsMockPageIdentifier)
local FFlagSduiToggleGamePassVote = require(ExperienceStoreServerDrivenUiParent.SharedFlags).FFlagSduiToggleGamePassVote

local function markGamePassVoteUnavailableIfMissing(arg1, tbl1) -- Luacid: Inlined by compiler; 1 call site recovered
    if arg1.itemType ~= GameItemType.GamePass then
        return
    end

    local hydrationData = if tbl1 then tbl1.hydration_data else nil
    local gamePassVote = if hydrationData then hydrationData.gamePassVote else nil

    if gamePassVote == nil or gamePassVote[arg1.itemId] == nil then
        DataHydration.Game.getGamePassVoteStore(false).markGamePassVoteUnavailable(arg1.itemId)
    end
end

local function fetchGameItemDetailsPageIfNeeded(arg1, loadTimer, bool1: boolean?)
    local gameItemDetailsPage = require(ExperienceStoreServerDrivenUiParent.ServiceContractsProto).apppageplatform.devstore.game_item_details_page

    local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
    local tbl1 = {
        responseType = if FStringDebugGameItemDetailsMockPageIdentifier ~= "" then SduiResponseType.ProtobufJson else SduiResponseType.Protobuf,
        url = getGameItemDetailsUrl(arg1),
        surfaceKey = AppPage.GameItemDetails,
        configKey = getGameItemDetailsPageKey(arg1.itemType, arg1.itemId),
        loadTimer = loadTimer,
        apiProto = gameItemDetailsPage.GameItemDetailsPageResponse,
        onSuccess = 0
    }
    function tbl1.onSuccess(_, arg2)
        reportMissingGameItemFields(arg1, arg2)
        if FFlagSduiToggleGamePassVote then
            markGamePassVoteUnavailableIfMissing(arg1, arg2)
        end
    end

    return fetchIfNeeded(tbl1, bool1)
end

return fetchGameItemDetailsPageIfNeeded
