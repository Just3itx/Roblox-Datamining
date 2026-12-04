-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:11:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local InExperienceShopParent = InExperienceShop.Parent

local PurchasePrompt = require(InExperienceShopParent.PurchasePrompt)
local PurchasePromptLite = require(InExperienceShopParent.PurchasePromptLite)
local SharedFlags = require(InExperienceShopParent.SharedFlags)

local getShopPurchasePayload = require(InExperienceShop.Utils.getShopPurchasePayload)
local FFlagCategoryLoggingInShopPurchase = require(InExperienceShop.Flags.FFlagCategoryLoggingInShopPurchase)
local FFlagEnableNotificationsBuyModalSurface = require(InExperienceShop.Flags.FFlagEnableNotificationsBuyModalSurface)

local FFlagEnablePurchasePayloadInExperienceShop = SharedFlags.FFlagEnablePurchasePayloadInExperienceShop
local FFlagSkipBuyDelayForExperienceShop = SharedFlags.FFlagSkipBuyDelayForExperienceShop

local _Types = require(InExperienceShop.Types)

local function initiateShopItemPurchase(id: string, arg1, str2: string?, arg2, arg3)
    if tonumber(id) == nil then
        return
    end

    local var1 = nil

    if FFlagEnableNotificationsBuyModalSurface and arg3 == PurchasePromptLite.Enums.ProductPurchaseSurface.TopBarChip then
        var1 = "topBarChip"
    elseif FFlagEnableNotificationsBuyModalSurface and arg3 == PurchasePromptLite.Enums.ProductPurchaseSurface.Tooltip then
        var1 = "tooltip"
    end

    local var2

    if FFlagEnablePurchasePayloadInExperienceShop then
        local var3 = getShopPurchasePayload
        if not FFlagCategoryLoggingInShopPurchase then
            arg2 = nil
        end

        var2 = var3(arg2, var1)
    else
        var2 = nil
    end

    local initiatePurchaseForProductPayload = PurchasePrompt.initiatePurchaseForProductPayload
    local var3 = nil
    if FFlagEnableNotificationsBuyModalSurface and arg3 ~= nil then
        var3 = arg3
    elseif str2 ~= nil then
        var3 = require(InExperienceShop.Analytics.getShopPurchaseAnalyticsSurface)(str2)
    end
    if var3 ~= nil then
        local tbl1 = { surface = var3 }

        initiatePurchaseForProductPayload = function(arg4)
            PurchasePrompt.initiatePurchaseForProductPayload(arg4, tbl1)
        end
    end

    if arg1 == "GamePass" then
        initiatePurchaseForProductPayload({
            id = id,
            kind = "Gamepass",
            purchasePayload = var2,
            isFromInExperienceShop = if FFlagSkipBuyDelayForExperienceShop then true else nil
        })
        return
    end
    if arg1 ~= "Product" then
        return
    end

    initiatePurchaseForProductPayload({
        id = id,
        kind = "Product",
        equipIfPurchased = false,
        purchasePayload = var2,
        isFromInExperienceShop = if FFlagSkipBuyDelayForExperienceShop then true else nil
    })
end

return initiateShopItemPurchase
