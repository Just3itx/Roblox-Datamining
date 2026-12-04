-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:30Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent

local SduiSharedUtilities = require(GroupsParent.SduiSharedUtilities)
local getGroupSduiPageConfig = require(script.Parent.getGroupSduiPageConfig)

local var1 = table.freeze(
    {
        expanded = "GROUP_SIDEBAR_PRESENTATION_EXPANDED",
        compactTouch = "GROUP_SIDEBAR_PRESENTATION_COMPACT_TOUCH"
    }
)

local var2 = table.freeze({
    getDecodedResponse = function()
        return nil
    end
})

local function fetchGroupSduiPage(arg1, loadTimer, bool1: boolean?, staleTimeSec: number?)
    local var3 = getGroupSduiPageConfig.pages[arg1.page]

    local group = require(GroupsParent.ServiceContractsProto).apppageplatform.groups[var3.protoModule]
    local protoMessage = group[`{var3.protoMessage}Request`]
    local tbl1 = {
        group_id = arg1.groupId,
        client_capabilities = SduiSharedUtilities.SduiCapabilities.buildClientCapabilities(),
        cached_roblox_component_to_template_id = SduiSharedUtilities.getSduiTemplateStore().getCachedRobloxComponentToTemplateId(arg1.surfaceKey)
    }
    if var3.hasPresentation then
        tbl1.presentation = var1[arg1.presentation or "expanded"]
    end

    local sduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
    local protoMessage2 = protoMessage.new(tbl1)

    local postConfig = var3.requestContentType == sduiApiStorePostConfigContentType.Proto
        and {
            contentType = sduiApiStorePostConfigContentType.Proto,
            protoMessage = protoMessage,
            body = protoMessage2
        }
        or {
            contentType = sduiApiStorePostConfigContentType.Json,
            body = protoMessage.jsonEncode(protoMessage2)
        }
    return SduiSharedUtilities.getSduiApiStore().fetchIfNeeded({
        responseType = SduiSharedUtilities.SduiResponseType.Protobuf,
        url = arg1.url,
        surfaceKey = arg1.surfaceKey,
        configKey = arg1.configKey,
        loadTimer = loadTimer,
        apiProto = group[`{var3.protoMessage}Response`],
        postConfig = postConfig,
        enableTemplateCache = true,
        allowNoConfigsBuilt = var3.allowNoConfigsBuilt,
        cacheSingleEntryWithIdentifier = var3.cacheSingleEntryWithIdentifier,
        recoverFromError = if var3.keepsSavedPage then var2 else nil,
        replaceOnFetch = var3.replacesSavedEntries,
        staleTimeSec = staleTimeSec
    }, bool1)
end

return fetchGroupSduiPage
