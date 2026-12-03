-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:21:29Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)

local tbl1 = ({})

local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)

local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)

local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)

local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)

local SpotlightCollectionPageRequest = {}
SpotlightCollectionPageRequest.__index = SpotlightCollectionPageRequest

function SpotlightCollectionPageRequest.new(tbl3)
    return (setmetatable({
        spotlight_collection_id = if tbl3 == nil or tbl3.spotlight_collection_id == nil then "" else tbl3.spotlight_collection_id,
        session_id = if tbl3 == nil or tbl3.session_id == nil then "" else tbl3.session_id,
        client_capabilities = if tbl3 == nil or tbl3.client_capabilities == nil then nil else tbl3.client_capabilities,
        page_parameters = (tbl3 == nil or tbl3.page_parameters == nil) and {} or tbl3.page_parameters
    }, SpotlightCollectionPageRequest))
end

function SpotlightCollectionPageRequest:encode(): buffer
    local buffer2 = buffer.create(0)
    local num1 = 0

    if self.spotlight_collection_id ~= nil and self.spotlight_collection_id ~= "" then
        local var1, var2 = proto.writeTag(buffer2, num1, 1, proto.wireTypes.lengthDelimited)
        buffer2, num1 = proto.writeString(var1, var2, self.spotlight_collection_id)
    end

    if self.session_id ~= nil and self.session_id ~= "" then
        local var1, var2 = proto.writeTag(buffer2, num1, 2, proto.wireTypes.lengthDelimited)
        buffer2, num1 = proto.writeString(var1, var2, self.session_id)
    end

    if self.client_capabilities ~= nil then
        local buf = self.client_capabilities:encode()
        local var1, var2 = proto.writeTag(buffer2, num1, 3, proto.wireTypes.lengthDelimited)
        buffer2, num1 = proto.writeBuffer(var1, var2, buf, buffer.len(buf))
    end

    if self.page_parameters ~= nil and next(self.page_parameters) ~= nil then
        for k, pageParameter in self.page_parameters do
            local buffer3 = buffer.create(0)
            local var1, var2 = proto.writeTag(buffer3, 0, 1, proto.wireTypes.lengthDelimited)
            local var3, var4 = proto.writeString(var1, var2, k)
            local var5, var6 = proto.writeTag(var3, var4, 2, proto.wireTypes.lengthDelimited)
            local var7, var8 = proto.writeString(var5, var6, pageParameter)
            local var9, var10 = proto.writeTag(buffer2, num1, 4, proto.wireTypes.lengthDelimited)
            buffer2, num1 = proto.writeBuffer(var9, var10, var7, var8)
        end
    end

    local buffer3 = buffer.create(num1)
    buffer.copy(buffer3, 0, buffer2, 0, num1)
    return buffer3
end

function SpotlightCollectionPageRequest.decode(buf1: buffer)
    local var1 = SpotlightCollectionPageRequest.new()
    local num1 = 0

    while num1 < buffer.len(buf1) do
        local var2, var3
        var2, var3, num1 = proto.readTag(buf1, num1)

        if var3 == proto.wireTypes.varint then
            local _
            _, num1 = proto.readVarInt(buf1, num1)
        elseif var3 == proto.wireTypes.lengthDelimited then
            if var2 == 1 then
                local buf
                buf, num1 = proto.readBuffer(buf1, num1)
                var1.spotlight_collection_id = buffer.tostring(buf)
            elseif var2 == 2 then
                local buf
                buf, num1 = proto.readBuffer(buf1, num1)
                var1.session_id = buffer.tostring(buf)
            elseif var2 == 3 then
                local var4
                var4, num1 = proto.readBuffer(buf1, num1)
                var1.client_capabilities = client_capabilities.ClientCapabilities.decode(var4)
            elseif var2 == 4 then
                local var4
                var4, num1 = proto.readBuffer(buf1, num1)

                local var5 = tbl1.SpotlightCollectionPageRequest_PageParametersEntry.decode(var4)

                var1.page_parameters[var5.key or ""] = var5.value or ""
            else
                local var4, var5 = proto.readVarInt(buf1, num1)

                num1 = var5 + var4
            end
        elseif var3 == proto.wireTypes.i32 then
            local _
            _, num1 = proto.readFixed32(buf1, num1)
        elseif var3 == proto.wireTypes.i64 then
            local _
            _, num1 = proto.readFixed64(buf1, num1)
        else
            error("Unsupported wire type: " .. var3)
        end
    end

    return var1
end

function SpotlightCollectionPageRequest:jsonEncode()
    local result = {}

    if self.spotlight_collection_id ~= nil and self.spotlight_collection_id ~= "" then
        result.spotlightCollectionId = self.spotlight_collection_id
    end

    if self.session_id ~= nil and self.session_id ~= "" then
        result.sessionId = self.session_id
    end

    if self.client_capabilities ~= nil then
        result.clientCapabilities = self.client_capabilities:jsonEncode()
    end

    if self.page_parameters ~= nil and next(self.page_parameters) ~= nil then
        local pageParameters = ({})
        for k, pageParameter in self.page_parameters do
            pageParameters[k] = pageParameter
        end
        result.pageParameters = pageParameters
    end

    return result
end

function SpotlightCollectionPageRequest:jsonDecode()
    local var1 = SpotlightCollectionPageRequest.new()

    if self.spotlight_collection_id ~= nil then
        var1.spotlight_collection_id = self.spotlight_collection_id
    end

    if self.spotlightCollectionId ~= nil then
        var1.spotlight_collection_id = self.spotlightCollectionId
    end

    if self.session_id ~= nil then
        var1.session_id = self.session_id
    end

    if self.sessionId ~= nil then
        var1.session_id = self.sessionId
    end

    if self.client_capabilities ~= nil then
        var1.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(self.client_capabilities)
    end

    if self.clientCapabilities ~= nil then
        var1.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(self.clientCapabilities)
    end

    if self.page_parameters ~= nil then
        local pageParameters = ({})
        for k, pageParameter in self.page_parameters do
            pageParameters[k] = pageParameter
        end

        var1.page_parameters = pageParameters
    end

    if self.pageParameters ~= nil then
        local pageParameters = ({})
        for k, pageParameter in self.pageParameters do
            pageParameters[k] = pageParameter
        end

        var1.page_parameters = pageParameters
    end

    return var1
end

SpotlightCollectionPageRequest.descriptor = {
    name = "SpotlightCollectionPageRequest",
    fullName = "roblox.apppageplatform.spotlightcollection.v1beta1.SpotlightCollectionPageRequest"
}

tbl1.SpotlightCollectionPageRequest = SpotlightCollectionPageRequest

typeRegistry.default:register(tbl1.SpotlightCollectionPageRequest)

local SpotlightCollectionPageRequest_PageParametersEntry = {}
SpotlightCollectionPageRequest_PageParametersEntry.__index = SpotlightCollectionPageRequest_PageParametersEntry

function SpotlightCollectionPageRequest_PageParametersEntry.new(tbl4)
    return (setmetatable({
        key = if tbl4 == nil or tbl4.key == nil then "" else tbl4.key,
        value = if tbl4 == nil or tbl4.value == nil then "" else tbl4.value
    }, SpotlightCollectionPageRequest_PageParametersEntry))
end

function SpotlightCollectionPageRequest_PageParametersEntry:encode(): buffer
    local buffer2 = buffer.create(0)
    local num1 = 0

    if self.key ~= nil and self.key ~= "" then
        local var1, var2 = proto.writeTag(buffer2, num1, 1, proto.wireTypes.lengthDelimited)
        buffer2, num1 = proto.writeString(var1, var2, self.key)
    end

    if self.value ~= nil and self.value ~= "" then
        local var1, var2 = proto.writeTag(buffer2, num1, 2, proto.wireTypes.lengthDelimited)
        buffer2, num1 = proto.writeString(var1, var2, self.value)
    end

    local buffer3 = buffer.create(num1)
    buffer.copy(buffer3, 0, buffer2, 0, num1)
    return buffer3
end

function SpotlightCollectionPageRequest_PageParametersEntry.decode(buf1: buffer)
    local var1 = SpotlightCollectionPageRequest_PageParametersEntry.new()
    local num1 = 0

    while num1 < buffer.len(buf1) do
        local var2, var3
        var2, var3, num1 = proto.readTag(buf1, num1)

        if var3 == proto.wireTypes.varint then
            local _
            _, num1 = proto.readVarInt(buf1, num1)
        elseif var3 == proto.wireTypes.lengthDelimited then
            if var2 == 1 then
                local buf
                buf, num1 = proto.readBuffer(buf1, num1)
                var1.key = buffer.tostring(buf)
            elseif var2 == 2 then
                local buf
                buf, num1 = proto.readBuffer(buf1, num1)
                var1.value = buffer.tostring(buf)
            else
                local var4, var5 = proto.readVarInt(buf1, num1)

                num1 = var5 + var4
            end
        elseif var3 == proto.wireTypes.i32 then
            local _
            _, num1 = proto.readFixed32(buf1, num1)
        elseif var3 == proto.wireTypes.i64 then
            local _
            _, num1 = proto.readFixed64(buf1, num1)
        else
            error("Unsupported wire type: " .. var3)
        end
    end

    return var1
end

function SpotlightCollectionPageRequest_PageParametersEntry:jsonEncode()
    local result = {}

    if self.key ~= nil and self.key ~= "" then
        result.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        result.value = self.value
    end

    return result
end

function SpotlightCollectionPageRequest_PageParametersEntry:jsonDecode()
    local var1 = SpotlightCollectionPageRequest_PageParametersEntry.new()

    if self.key ~= nil then
        var1.key = self.key
    end

    if self.value ~= nil then
        var1.value = self.value
    end

    return var1
end

SpotlightCollectionPageRequest_PageParametersEntry.descriptor = {
    name = "SpotlightCollectionPageRequest_PageParametersEntry",
    fullName = "roblox.apppageplatform.spotlightcollection.v1beta1.PageParametersEntry"
}

tbl1.SpotlightCollectionPageRequest_PageParametersEntry = SpotlightCollectionPageRequest_PageParametersEntry

typeRegistry.default:register(tbl1.SpotlightCollectionPageRequest_PageParametersEntry)

local SpotlightCollectionPageResponse = {}
SpotlightCollectionPageResponse.__index = SpotlightCollectionPageResponse

function SpotlightCollectionPageResponse.new(tbl5)
    return (setmetatable({
        page_entries = (tbl5 == nil or tbl5.page_entries == nil) and {} or tbl5.page_entries,
        hydration_data = if tbl5 == nil or tbl5.hydration_data == nil then nil else tbl5.hydration_data,
        templates = (tbl5 == nil or tbl5.templates == nil) and {} or tbl5.templates,
        localized_literals = (tbl5 == nil or tbl5.localized_literals == nil) and {} or tbl5.localized_literals
    }, SpotlightCollectionPageResponse))
end

function SpotlightCollectionPageResponse:encode(): buffer
    local buffer2 = buffer.create(0)
    local num1 = 0

    if self.page_entries ~= nil and #self.page_entries > 0 then
        for _, value in self.page_entries do
            local buf = value:encode()
            local var1, var2 = proto.writeTag(buffer2, num1, 1, proto.wireTypes.lengthDelimited)
            buffer2, num1 = proto.writeBuffer(var1, var2, buf, buffer.len(buf))
        end
    end

    if self.hydration_data ~= nil then
        local buf = self.hydration_data:encode()
        local var1, var2 = proto.writeTag(buffer2, num1, 2, proto.wireTypes.lengthDelimited)
        buffer2, num1 = proto.writeBuffer(var1, var2, buf, buffer.len(buf))
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        for value, value2 in self.templates do
            local buffer3 = buffer.create(0)
            local var1, var2 = proto.writeTag(buffer3, 0, 1, proto.wireTypes.lengthDelimited)
            local var3, var4 = proto.writeString(var1, var2, value)
            local buf = value2:encode()
            local var5, var6 = proto.writeTag(var3, var4, 2, proto.wireTypes.lengthDelimited)
            local var7, var8 = proto.writeBuffer(var5, var6, buf, buffer.len(buf))
            local var9, var10 = proto.writeTag(buffer2, num1, 3, proto.wireTypes.lengthDelimited)
            buffer2, num1 = proto.writeBuffer(var9, var10, var7, var8)
        end
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        for k, localizedLiteral in self.localized_literals do
            local buffer3 = buffer.create(0)
            local var1, var2 = proto.writeTag(buffer3, 0, 1, proto.wireTypes.lengthDelimited)
            local var3, var4 = proto.writeString(var1, var2, k)
            local var5, var6 = proto.writeTag(var3, var4, 2, proto.wireTypes.lengthDelimited)
            local var7, var8 = proto.writeString(var5, var6, localizedLiteral)
            local var9, var10 = proto.writeTag(buffer2, num1, 4, proto.wireTypes.lengthDelimited)
            buffer2, num1 = proto.writeBuffer(var9, var10, var7, var8)
        end
    end

    local buffer3 = buffer.create(num1)
    buffer.copy(buffer3, 0, buffer2, 0, num1)
    return buffer3
end

function SpotlightCollectionPageResponse.decode(buf1: buffer)
    local var1 = SpotlightCollectionPageResponse.new()
    local num1 = 0

    while num1 < buffer.len(buf1) do
        local var2, var3
        var2, var3, num1 = proto.readTag(buf1, num1)

        if var3 == proto.wireTypes.varint then
            local _
            _, num1 = proto.readVarInt(buf1, num1)
        elseif var3 == proto.wireTypes.lengthDelimited then
            if var2 == 1 then
                local var4
                var4, num1 = proto.readBuffer(buf1, num1)
                table.insert(var1.page_entries, page_entry_content.UniversalPageEntry.decode(var4))
            elseif var2 == 2 then
                local var4
                var4, num1 = proto.readBuffer(buf1, num1)
                var1.hydration_data = hydration_content.HydrationContent.decode(var4)
            elseif var2 == 3 then
                local var4
                var4, num1 = proto.readBuffer(buf1, num1)

                local var5 = tbl1.SpotlightCollectionPageResponse_TemplatesEntry.decode(var4)

                local templateEntry = template_entry.TemplateEntry.new()

                var1.templates[var5.key or ""] = var5.value or templateEntry
            elseif var2 == 4 then
                local var4
                var4, num1 = proto.readBuffer(buf1, num1)

                local var5 = tbl1.SpotlightCollectionPageResponse_LocalizedLiteralsEntry.decode(var4)

                var1.localized_literals[var5.key or ""] = var5.value or ""
            else
                local var4, var5 = proto.readVarInt(buf1, num1)

                num1 = var5 + var4
            end
        elseif var3 == proto.wireTypes.i32 then
            local _
            _, num1 = proto.readFixed32(buf1, num1)
        elseif var3 == proto.wireTypes.i64 then
            local _
            _, num1 = proto.readFixed64(buf1, num1)
        else
            error("Unsupported wire type: " .. var3)
        end
    end

    return var1
end

function SpotlightCollectionPageResponse:jsonEncode()
    local result = {}

    if self.page_entries ~= nil and #self.page_entries > 0 then
        local pageEntries = {}
        for _, value in self.page_entries do
            table.insert(pageEntries, value:jsonEncode())
        end
        result.pageEntries = pageEntries
    end

    if self.hydration_data ~= nil then
        result.hydrationData = self.hydration_data:jsonEncode()
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        local templates = ({})
        for value, value2 in self.templates do
            templates[value] = value2:jsonEncode()
        end
        result.templates = templates
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        local localizedLiterals = ({})
        for k, localizedLiteral in self.localized_literals do
            localizedLiterals[k] = localizedLiteral
        end
        result.localizedLiterals = localizedLiterals
    end

    return result
end

function SpotlightCollectionPageResponse:jsonDecode()
    local var1 = SpotlightCollectionPageResponse.new()

    if self.page_entries ~= nil then
        local pageEntries = {}
        for _, value in self.page_entries do
            table.insert(pageEntries, page_entry_content.UniversalPageEntry.jsonDecode(value))
        end

        var1.page_entries = pageEntries
    end

    if self.pageEntries ~= nil then
        local pageEntries = {}
        for _, value in self.pageEntries do
            table.insert(pageEntries, page_entry_content.UniversalPageEntry.jsonDecode(value))
        end

        var1.page_entries = pageEntries
    end

    if self.hydration_data ~= nil then
        var1.hydration_data = hydration_content.HydrationContent.jsonDecode(self.hydration_data)
    end

    if self.hydrationData ~= nil then
        var1.hydration_data = hydration_content.HydrationContent.jsonDecode(self.hydrationData)
    end

    if self.templates ~= nil then
        local templates = ({})
        for value, value2 in self.templates do
            templates[value] = template_entry.TemplateEntry.jsonDecode(value2)
        end

        var1.templates = templates
    end

    if self.localized_literals ~= nil then
        local localizedLiterals = ({})
        for k, localizedLiteral in self.localized_literals do
            localizedLiterals[k] = localizedLiteral
        end

        var1.localized_literals = localizedLiterals
    end

    if self.localizedLiterals ~= nil then
        local localizedLiterals = ({})
        for k, localizedLiteral in self.localizedLiterals do
            localizedLiterals[k] = localizedLiteral
        end

        var1.localized_literals = localizedLiterals
    end

    return var1
end

SpotlightCollectionPageResponse.descriptor = {
    name = "SpotlightCollectionPageResponse",
    fullName = "roblox.apppageplatform.spotlightcollection.v1beta1.SpotlightCollectionPageResponse"
}

tbl1.SpotlightCollectionPageResponse = SpotlightCollectionPageResponse

typeRegistry.default:register(tbl1.SpotlightCollectionPageResponse)

local SpotlightCollectionPageResponse_TemplatesEntry = {}
SpotlightCollectionPageResponse_TemplatesEntry.__index = SpotlightCollectionPageResponse_TemplatesEntry

function SpotlightCollectionPageResponse_TemplatesEntry.new(tbl6)
    return (setmetatable({
        key = if tbl6 == nil or tbl6.key == nil then "" else tbl6.key,
        value = if tbl6 == nil or tbl6.value == nil then nil else tbl6.value
    }, SpotlightCollectionPageResponse_TemplatesEntry))
end

function SpotlightCollectionPageResponse_TemplatesEntry:encode(): buffer
    local buffer2 = buffer.create(0)
    local num1 = 0

    if self.key ~= nil and self.key ~= "" then
        local var1, var2 = proto.writeTag(buffer2, num1, 1, proto.wireTypes.lengthDelimited)
        buffer2, num1 = proto.writeString(var1, var2, self.key)
    end

    if self.value ~= nil then
        local buf = self.value:encode()
        local var1, var2 = proto.writeTag(buffer2, num1, 2, proto.wireTypes.lengthDelimited)
        buffer2, num1 = proto.writeBuffer(var1, var2, buf, buffer.len(buf))
    end

    local buffer3 = buffer.create(num1)
    buffer.copy(buffer3, 0, buffer2, 0, num1)
    return buffer3
end

function SpotlightCollectionPageResponse_TemplatesEntry.decode(buf1: buffer)
    local var1 = SpotlightCollectionPageResponse_TemplatesEntry.new()
    local num1 = 0

    while num1 < buffer.len(buf1) do
        local var2, var3
        var2, var3, num1 = proto.readTag(buf1, num1)

        if var3 == proto.wireTypes.varint then
            local _
            _, num1 = proto.readVarInt(buf1, num1)
        elseif var3 == proto.wireTypes.lengthDelimited then
            if var2 == 1 then
                local buf
                buf, num1 = proto.readBuffer(buf1, num1)
                var1.key = buffer.tostring(buf)
            elseif var2 == 2 then
                local var4
                var4, num1 = proto.readBuffer(buf1, num1)
                var1.value = template_entry.TemplateEntry.decode(var4)
            else
                local var4, var5 = proto.readVarInt(buf1, num1)

                num1 = var5 + var4
            end
        elseif var3 == proto.wireTypes.i32 then
            local _
            _, num1 = proto.readFixed32(buf1, num1)
        elseif var3 == proto.wireTypes.i64 then
            local _
            _, num1 = proto.readFixed64(buf1, num1)
        else
            error("Unsupported wire type: " .. var3)
        end
    end

    return var1
end

function SpotlightCollectionPageResponse_TemplatesEntry:jsonEncode()
    local result = {}

    if self.key ~= nil and self.key ~= "" then
        result.key = self.key
    end

    if self.value ~= nil then
        result.value = self.value:jsonEncode()
    end

    return result
end

function SpotlightCollectionPageResponse_TemplatesEntry:jsonDecode()
    local var1 = SpotlightCollectionPageResponse_TemplatesEntry.new()

    if self.key ~= nil then
        var1.key = self.key
    end

    if self.value ~= nil then
        var1.value = template_entry.TemplateEntry.jsonDecode(self.value)
    end

    return var1
end

SpotlightCollectionPageResponse_TemplatesEntry.descriptor = {
    name = "SpotlightCollectionPageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.spotlightcollection.v1beta1.TemplatesEntry"
}

tbl1.SpotlightCollectionPageResponse_TemplatesEntry = SpotlightCollectionPageResponse_TemplatesEntry

typeRegistry.default:register(tbl1.SpotlightCollectionPageResponse_TemplatesEntry)

local SpotlightCollectionPageResponse_LocalizedLiteralsEntry = {}
SpotlightCollectionPageResponse_LocalizedLiteralsEntry.__index = SpotlightCollectionPageResponse_LocalizedLiteralsEntry

function SpotlightCollectionPageResponse_LocalizedLiteralsEntry.new(tbl7)
    return (setmetatable({
        key = if tbl7 == nil or tbl7.key == nil then "" else tbl7.key,
        value = if tbl7 == nil or tbl7.value == nil then "" else tbl7.value
    }, SpotlightCollectionPageResponse_LocalizedLiteralsEntry))
end

function SpotlightCollectionPageResponse_LocalizedLiteralsEntry:encode(): buffer
    local buffer2 = buffer.create(0)
    local num1 = 0

    if self.key ~= nil and self.key ~= "" then
        local var1, var2 = proto.writeTag(buffer2, num1, 1, proto.wireTypes.lengthDelimited)
        buffer2, num1 = proto.writeString(var1, var2, self.key)
    end

    if self.value ~= nil and self.value ~= "" then
        local var1, var2 = proto.writeTag(buffer2, num1, 2, proto.wireTypes.lengthDelimited)
        buffer2, num1 = proto.writeString(var1, var2, self.value)
    end

    local buffer3 = buffer.create(num1)
    buffer.copy(buffer3, 0, buffer2, 0, num1)
    return buffer3
end

function SpotlightCollectionPageResponse_LocalizedLiteralsEntry.decode(buf1: buffer)
    local var1 = SpotlightCollectionPageResponse_LocalizedLiteralsEntry.new()
    local num1 = 0

    while num1 < buffer.len(buf1) do
        local var2, var3
        var2, var3, num1 = proto.readTag(buf1, num1)

        if var3 == proto.wireTypes.varint then
            local _
            _, num1 = proto.readVarInt(buf1, num1)
        elseif var3 == proto.wireTypes.lengthDelimited then
            if var2 == 1 then
                local buf
                buf, num1 = proto.readBuffer(buf1, num1)
                var1.key = buffer.tostring(buf)
            elseif var2 == 2 then
                local buf
                buf, num1 = proto.readBuffer(buf1, num1)
                var1.value = buffer.tostring(buf)
            else
                local var4, var5 = proto.readVarInt(buf1, num1)

                num1 = var5 + var4
            end
        elseif var3 == proto.wireTypes.i32 then
            local _
            _, num1 = proto.readFixed32(buf1, num1)
        elseif var3 == proto.wireTypes.i64 then
            local _
            _, num1 = proto.readFixed64(buf1, num1)
        else
            error("Unsupported wire type: " .. var3)
        end
    end

    return var1
end

function SpotlightCollectionPageResponse_LocalizedLiteralsEntry:jsonEncode()
    local result = {}

    if self.key ~= nil and self.key ~= "" then
        result.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        result.value = self.value
    end

    return result
end

function SpotlightCollectionPageResponse_LocalizedLiteralsEntry:jsonDecode()
    local var1 = SpotlightCollectionPageResponse_LocalizedLiteralsEntry.new()

    if self.key ~= nil then
        var1.key = self.key
    end

    if self.value ~= nil then
        var1.value = self.value
    end

    return var1
end

SpotlightCollectionPageResponse_LocalizedLiteralsEntry.descriptor = {
    name = "SpotlightCollectionPageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.spotlightcollection.v1beta1.LocalizedLiteralsEntry"
}

tbl1.SpotlightCollectionPageResponse_LocalizedLiteralsEntry = SpotlightCollectionPageResponse_LocalizedLiteralsEntry

typeRegistry.default:register(tbl1.SpotlightCollectionPageResponse_LocalizedLiteralsEntry)

return {
    SpotlightCollectionPageRequest = tbl1.SpotlightCollectionPageRequest,
    SpotlightCollectionPageResponse = tbl1.SpotlightCollectionPageResponse
}
