-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:21:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local ExperienceStoreServerDrivenUiParent = ExperienceStoreServerDrivenUi.Parent

local UrlBuilder = require(ExperienceStoreServerDrivenUiParent.UrlBuilder).UrlBuilder
local Url = require(ExperienceStoreServerDrivenUiParent.Http).Url
local _GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local FStringDebugGameItemDetailsMockPageIdentifier = require(ExperienceStoreServerDrivenUi.Flags.FStringDebugGameItemDetailsMockPageIdentifier)

local urlBuilder = UrlBuilder.new({ base = Url.APIS_URL, path = "experience-store/v1beta1/universes/{universeId}/game-item-details" })

local urlBuilder2 = UrlBuilder.new({ base = Url.APIS_URL, path = "landing-page-api/mock-api" })

local function getGameItemDetailsUrl(arg1)
    if FStringDebugGameItemDetailsMockPageIdentifier ~= "" then
        return UrlBuilder.addQueryString(urlBuilder2(), { pageidentifier = FStringDebugGameItemDetailsMockPageIdentifier })
    end

    return UrlBuilder.addQueryString(
        urlBuilder({ universeId = arg1.universeId }),
        {
            itemId = arg1.itemId,
            itemType = arg1.itemType
        }
    )
end
return getGameItemDetailsUrl
