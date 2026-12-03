-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:51:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GameDetailParent = script:FindFirstAncestor("GameDetail").Parent
local AppPage = require(GameDetailParent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(GameDetailParent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
local getExperienceDetailsUrl = require(script.Parent.getExperienceDetailsUrl)
local getExperienceDetailsPageKey = require(script.Parent.getExperienceDetailsPageKey)
local FFlagSduiEdpClientTemplateCache = require(GameDetailParent.SharedFlags).FFlagSduiEdpClientTemplateCache

local function fetchExperienceDetailsPage(str1: string, loadTimer, bool1: boolean?)
    local url = getExperienceDetailsUrl(str1)

    local experienceDetailsPage = require(GameDetailParent.ServiceContractsProto).apppageplatform.experiencedetails.experience_details_page
    local tbl1

    if FFlagSduiEdpClientTemplateCache then
        local clientCapabilities = SduiCapabilities.buildClientCapabilities()

        local cachedRobloxComponentToTemplateId = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.ExperienceDetail)

        tbl1 = {
            contentType = SduiApiStorePostConfigContentType.Proto,
            protoMessage = experienceDetailsPage.ExperienceDetailsPageRequest,
            body = {
                cached_roblox_component_to_template_id = cachedRobloxComponentToTemplateId,
                client_capabilities = clientCapabilities
            }
        }
    else
        tbl1 = nil
    end

    local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
    local tbl2 = {
        responseType = SduiResponseType.Protobuf,
        url = url,
        surfaceKey = AppPage.ExperienceDetail,
        configKey = getExperienceDetailsPageKey(str1),
        loadTimer = loadTimer,
        apiProto = experienceDetailsPage.ExperienceDetailsPageResponse,
        postConfig = 0,
        enableTemplateCache = 0
    }

    if not FFlagSduiEdpClientTemplateCache then
        tbl1 = nil
    end

    tbl2.postConfig = tbl1
    tbl2.enableTemplateCache = if FFlagSduiEdpClientTemplateCache then true else nil
    fetchIfNeeded(tbl2, bool1)
end

return fetchExperienceDetailsPage
