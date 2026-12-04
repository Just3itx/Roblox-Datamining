-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:11Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local SduiCapabilities = require(BuildExperienceParent.SduiSharedUtilities).SduiCapabilities

local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local fetchBuildInspirationSduiPage = require(script.Parent.fetchBuildInspirationSduiPage)
local getBuildInspirationSeeMorePageKey = require(script.Parent.getBuildInspirationSeeMorePageKey)
local getBuildInspirationSeeMorePageUrl = require(script.Parent.getBuildInspirationSeeMorePageUrl)

local function fetchBuildInspirationSeeMorePage(str1: string, arg1, bool1: boolean?)
    local spotlightCollectionPage = require(BuildExperienceParent.ServiceContractsProto).apppageplatform.spotlightcollection.spotlight_collection_page

    return fetchBuildInspirationSduiPage({
        configKey = getBuildInspirationSeeMorePageKey(str1),
        url = getBuildInspirationSeeMorePageUrl(),
        requestProto = spotlightCollectionPage.SpotlightCollectionPageRequest,
        responseProto = spotlightCollectionPage.SpotlightCollectionPageResponse,
        ownsSession = false,
        buildBody = function(sessionId)
            return spotlightCollectionPage.SpotlightCollectionPageRequest.new({
                spotlight_collection_id = BuildInspirationConstants.SeeMoreCollectionId,
                session_id = sessionId,
                client_capabilities = SduiCapabilities.buildClientCapabilities(),
                page_parameters = {
                    [BuildInspirationConstants.SeeMoreSortParameter] = str1
                }
            })
        end
    }, arg1, bool1)
end

return fetchBuildInspirationSeeMorePage
