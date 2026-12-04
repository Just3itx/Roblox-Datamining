-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:09Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local SduiCapabilities = require(BuildExperienceParent.SduiSharedUtilities).SduiCapabilities

local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local fetchBuildInspirationSduiPage = require(script.Parent.fetchBuildInspirationSduiPage)
local getBuildInspirationPageUrl = require(script.Parent.getBuildInspirationPageUrl)

local function fetchBuildInspirationPage(arg1, bool1: boolean?)
    local buildPage = require(BuildExperienceParent.ServiceContractsProto).apppageplatform.build.build_page

    return fetchBuildInspirationSduiPage({
        configKey = BuildInspirationConstants.ConfigKey,
        url = getBuildInspirationPageUrl(),
        requestProto = buildPage.BuildPageRequest,
        responseProto = buildPage.BuildPageResponse,
        ownsSession = true,
        buildBody = function(sessionId)
            return buildPage.BuildPageRequest.new({
                page_id = BuildInspirationConstants.PageId,
                session_id = sessionId,
                client_capabilities = SduiCapabilities.buildClientCapabilities()
            })
        end
    }, arg1, bool1)
end

return fetchBuildInspirationPage
