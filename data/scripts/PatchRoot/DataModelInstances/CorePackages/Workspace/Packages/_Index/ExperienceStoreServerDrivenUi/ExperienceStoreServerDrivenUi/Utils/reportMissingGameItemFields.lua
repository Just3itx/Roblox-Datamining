-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:31:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local ExperienceStoreServerDrivenUiParent = ExperienceStoreServerDrivenUi.Parent

local _DataHydration = require(ExperienceStoreServerDrivenUiParent.DataHydration)

local GameItemDetailsMissingFieldCounter = require(ExperienceStoreServerDrivenUi.Events.GameItemDetailsMissingFieldCounter)
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local logCounter = require(ExperienceStoreServerDrivenUi.Utils.logCounter)

local function getRequiredFields(arg1, tbl1)
    local hydrationData = tbl1.hydration_data
    if hydrationData == nil then
        return nil
    end

    if arg1.itemType == GameItemType.GamePass then
        local gamePass = hydrationData.gamePass
        local var1 = if gamePass then gamePass[arg1.itemId] else nil

        if var1 == nil then
            return nil
        end
        local tbl2 = {
            {
                name = "displayName",
                value = var1.displayName
            },
            {
                name = "displayIconImageAssetId",
                value = var1.displayIconImageAssetId
            }
        }

        if var1.isPurchasable then
            table.insert(tbl2, { name = "price", value = var1.price })
        end
        return tbl2
    end

    if arg1.itemType ~= GameItemType.DeveloperProduct then
        local gameSubscription = hydrationData.gameSubscription
        local var1 = if gameSubscription then gameSubscription[arg1.itemId] else nil

        if var1 == nil then
            return nil
        end

        return {
            {
                name = "name",
                value = var1.name
            },
            {
                name = "imageAssetId",
                value = var1.imageAssetId
            },
            {
                name = "priceDisplay",
                value = var1.priceDisplay
            }
        }
    end

    local gameDeveloperProduct = hydrationData.gameDeveloperProduct
    local var1 = if gameDeveloperProduct then gameDeveloperProduct[arg1.itemId] else nil

    if var1 == nil then
        return nil
    end
    local tbl2 = {
        {
            name = "name",
            value = var1.name
        },
        {
            name = "imageAssetId",
            value = var1.imageAssetId
        }
    }

    if var1.isPurchasable then
        table.insert(tbl2, { name = "priceInRobux", value = var1.priceInRobux })
    end
    return tbl2
end

local function isMissing(arg1): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return arg1 == nil or arg1 == "" or arg1 == 0 or arg1 == "0"
end

local function logMissingField(itemType: string, field: string) -- Luacid: Inlined by compiler; 2 call sites recovered
    logCounter(GameItemDetailsMissingFieldCounter, 1, { itemType = itemType, field = field })
end

local function reportMissingGameItemFields(arg1, tbl1)
    if tbl1 == nil then
        return
    end

    local requiredFields = getRequiredFields(arg1, tbl1)
    if requiredFields == nil then
        logMissingField(arg1.itemType, "item")
        return
    end

    for _, requiredField in requiredFields do
        if isMissing(requiredField.value) then
            logMissingField(arg1.itemType, requiredField.name)
        end
    end
end

return reportMissingGameItemFields
