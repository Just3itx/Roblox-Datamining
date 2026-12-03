-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T19:41:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function sortedKeys(tbl1)
    local result = {}
    for value in tbl1 do
        if type(value) == "string" then
            table.insert(result, value)
        end
    end
    table.sort(result)
    return result
end

local function buildVariableEvaluations(flag: string, arg1)
    if type(arg1) == "boolean" then
        return {{ flag = flag, result = arg1 }}
    end

    if type(arg1) ~= "string" and type(arg1) ~= "number" then
        return nil
    end

    local str1 = tostring(arg1)
    return {
        { flag = flag, result = str1 },
        {
            flag = flag .. ":" .. str1,
            result = true
        }
    }
end

local function buildIxpFeatureFlagsContext(ixpService)
    local success, result = pcall(function()
        return ixpService:GetRegisteredUserLayersToStatus()
    end)
    if not success or type(result) ~= "table" then
        return nil
    end

    local values = {}
    for _, value in sortedKeys(result) do
        if result[value] ~= Enum.IXPLoadingStatus.Initialized then
            continue
        end

        local success2, result2 = pcall(function()
            return ixpService:GetUserLayerVariables(value)
        end)
        if not success2 or type(result2) ~= "table" then
            continue
        end

        for _, value2 in sortedKeys(result2) do
            local variableEvaluations = buildVariableEvaluations(string.format("ixp.%s.%s", value, value2), result2[value2])

            if variableEvaluations ~= nil and not (#values + #variableEvaluations > 100) then
                table.move(variableEvaluations, 1, #variableEvaluations, #values + 1, values)
            end
        end
    end
    return if #values == 0 then nil else { values = values }
end

return buildIxpFeatureFlagsContext
