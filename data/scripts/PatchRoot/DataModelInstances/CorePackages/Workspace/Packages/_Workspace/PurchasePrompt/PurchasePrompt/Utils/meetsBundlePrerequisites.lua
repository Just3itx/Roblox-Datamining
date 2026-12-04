-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:21:19Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local Players = game:GetService("Players")

local Constants = require(scriptParentParent.Misc.Constants)
local PurchaseError = require(scriptParentParent.Enums.PurchaseError)

local SaleLocationType = Constants.SaleLocationType

local function isSoldInUniverse(saleLocation, num1: number): boolean
    if type(saleLocation) ~= "table" then
        return true
    end

    local saleLocationType = saleLocation.saleLocationType
    if saleLocationType == SaleLocationType.ShopOnly then
        return false
    end

    if saleLocationType == SaleLocationType.ExperiencesById or saleLocationType == SaleLocationType.ShopAndExperiencesById then
        local universeIds = saleLocation.universeIds
        return type(universeIds) ~= "table" or table.find(universeIds, num1) ~= nil
    end

    if saleLocationType ~= SaleLocationType.ExperiencesDevApiOnly then
        return true
    end

    local universeIds = saleLocation.universeIds
    return type(universeIds) ~= "table" or #universeIds == 0 or table.find(universeIds, num1) ~= nil
end

local function meetsBundlePrerequisites(arg1, arg2, robux: number?, arg3, tbl1)
    local collectibleItemDetail = arg1.collectibleItemDetail
    local bool1 = collectibleItemDetail
        and not (collectibleItemDetail.collectibleItemId == nil)
        and collectibleItemDetail.collectibleItemId ~= ""
    local bool2 = collectibleItemDetail
        and not (collectibleItemDetail.collectibleItemType == nil)
        and collectibleItemDetail.collectibleItemType == "Limited"

    if bool1 then
        if not bool2 and arg3 then
            return false, PurchaseError.AlreadyOwn
        end
    elseif arg3 then
        return false, PurchaseError.AlreadyOwn
    end

    local bool3 = if bool1 then collectibleItemDetail.saleStatus == "OnSale" else arg1.product and arg1.product.isForSale
    local bool4 = bool1
        and not (collectibleItemDetail.lowestAvailableResaleProductId == nil)
        and collectibleItemDetail.lowestAvailableResaleProductId ~= ""

    if not (bool3 or bool4) then
        return false, PurchaseError.NotForSale
    end

    local universeId = if tbl1 then tbl1.universeId else nil

    if universeId ~= nil and bool1 and not (bool4 or isSoldInUniverse(collectibleItemDetail.saleLocation, universeId)) then
        return false, PurchaseError.NotForSaleHere
    end

    if robux ~= nil and arg2.robux ~= nil and arg2.robux < robux then
        return false, PurchaseError.NotEnoughRobux
    end

    if arg1.itemRestrictions ~= nil then
        for _, itemRestriction in arg1.itemRestrictions do
            if itemRestriction ~= "ThirteenPlus" then
                continue
            end

            if Players.LocalPlayer:GetUnder13() then
                return false, PurchaseError.Under13
            end

            break
        end
    end

    return true, nil
end

return meetsBundlePrerequisites
