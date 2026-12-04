-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:10Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local AppPage = require(BuildExperienceParent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(BuildExperienceParent.SduiSharedUtilities)
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore

local BuildInspirationSession = require(script.Parent.BuildInspirationSession)

local function fetchBuildInspirationSduiPage(tbl1, loadTimer, bool1: boolean?)
    local configKey = tbl1.configKey
    local sduiApiStore = getSduiApiStore()

    local _, var1 = sduiApiStore.getData(configKey)
    if tbl1.ownsSession and (bool1 or var1) and not sduiApiStore.isInFlight(configKey) then
        BuildInspirationSession:Refresh()
    end

    local function buildBody() -- Luacid: Inlined by compiler; 1 call site recovered
        return (tbl1.buildBody(BuildInspirationSession:Get()))
    end

    return sduiApiStore.fetchIfNeeded({
        responseType = SduiResponseType.Protobuf,
        url = tbl1.url,
        surfaceKey = AppPage.Build,
        configKey = configKey,
        loadTimer = loadTimer,
        apiProto = tbl1.responseProto,
        postConfig = {
            contentType = SduiApiStorePostConfigContentType.Proto,
            protoMessage = tbl1.requestProto,
            body = buildBody()
        },
        buildRefreshUrl = tbl1.ownsSession and function()
            if not sduiApiStore.isInFlight(configKey) then
                BuildInspirationSession:Refresh()
            end
            return tbl1.url
        end or nil,
        buildRefreshPostBody = buildBody
    }, bool1)
end

return fetchBuildInspirationSduiPage
