-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:01:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

local module = {}
local tbl1 = {}
local failureReason = nil

local function isNameCharacter(str1: string): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    return string.match(str1, "[%w_]") ~= nil
end

local function findWholeName(str1: string, str2: string, num1: number)
    if str2 == "" then
        return nil, nil
    end

    local str3 = string.lower(str1)
    local str4 = string.lower(str2)
    while true do
        local var2, var3 = string.find(str3, str4, num1, true)
        if var2 == nil or var3 == nil then
            break
        end

        local var4 = if var2 > 1 then string.sub(str1, var2 - 1, var2 - 1) else ""
        local var5 = if var3 < #str1 then string.sub(str1, var3 + 1, var3 + 1) else ""
        local bool1 = var4 == "" or not isNameCharacter(var4)
        local bool2 = var5 == "" or not isNameCharacter(var5)

        if bool1 and bool2 then
            return var2, var3
        end
        num1 = var2 + 1
    end

    return nil, nil
end

function module.resolveName(str1: string)
    return tbl1[str1]
end

function module.failureReason()
    return failureReason
end

function module.start(tbl2)
    local var2 = tbl2 and tbl2.root and { tbl2.root } or not (tbl2 and tbl2.roots) and { Workspace, Players, CoreGui } or tbl2.roots
    local players = if tbl2 and tbl2.players then tbl2.players else Players:GetPlayers()

    local var3 = not (tbl2 and tbl2.connectPlayerAdded) and function(func1: (...any) -> (...any))
        local connection = Players.PlayerAdded:Connect(func1)
        return function()
            connection:Disconnect()
        end
    end or tbl2.connectPlayerAdded

    local tbl3 = ({})
    local tbl4 = {}
    local var4 = (setmetatable({}, { __mode = "k" }))
    local tbl5 = ({})
    local tbl6 = {}

    local tbl7 = {}
    local var5 = (setmetatable({}, { __mode = "k" }))
    local tbl8 = ({})
    local var6 = (setmetatable({}, { __mode = "k" }))
    local tbl9 = {}
    local num1 = 1
    local bool1 = false
    local bool2 = false
    tbl1 = tbl3
    failureReason = nil
    for _, player in players do
        if type(player.Name) == "string" and player.Name ~= "" then
            tbl6[string.lower(player.Name)] = true
        end
        if type(player.DisplayName) == "string" and player.DisplayName ~= "" then
            tbl6[string.lower(player.DisplayName)] = true
        end
    end

    local function anonymizeText(str1: string): string
        local num2 = 1
        local tbl10 = {}

        while num2 <= #str1 do
            local var7 = nil
            local var8 = nil
            local var9 = nil
            for _, value in tbl4 do
                local var10, var11 = findWholeName(str1, value, num2)
                if var10 ~= nil and (var7 == nil or var10 < var7) then
                    var9 = tbl3[value]
                    var8 = var11
                    var7 = var10
                end
            end
            if var7 == nil or var8 == nil or var9 == nil then
                table.insert(tbl10, string.sub(str1, num2))
                break
            end

            table.insert(tbl10, string.sub(str1, num2, var7 - 1))
            table.insert(tbl10, var9)
            num2 = var8 + 1
        end
        return table.concat(tbl10)
    end

    local function anonymizeRichText(str1: string): string
        local num2 = 1
        local tbl10 = {}

        while num2 <= #str1 do
            local var7, var8 = string.find(str1, "<[^<>]*>", num2)
            if var7 == nil or var8 == nil then
                table.insert(tbl10, anonymizeText(string.sub(str1, num2)))
                break
            end

            table.insert(tbl10, anonymizeText(string.sub(str1, num2, var7 - 1)))
            table.insert(tbl10, string.sub(str1, var7, var8))
            num2 = var8 + 1
        end
        return table.concat(tbl10)
    end

    local function isRichText(arg1, str1: string): boolean -- Luacid: Inlined by compiler; 1 call site recovered
        if str1 ~= "Text" then
            return false
        end
        local success, result = pcall(function()
            return arg1.RichText
        end)
        return success and result == true
    end

    local function sanitizeProperty(arg1, str1: string)
        local var7 = var5[arg1]
        local var8 = var7 and var7[str1]
        if var8 == nil or var8.applying then
            return
        end

        local success, result = pcall(function()
            return arg1[str1]
        end)
        if not success or type(result) ~= "string" then
            return
        end

        local lastSource

        if result == var8.lastApplied and var8.lastSource ~= nil then
            lastSource = var8.lastSource
        else
            var8.lastSource = result
            lastSource = result
        end

        local replacement = var8.replacement

        if not replacement then
            if isRichText(arg1, str1) then
                replacement = anonymizeRichText(lastSource)
            else
                replacement = anonymizeText(lastSource)
            end
        end

        if replacement == result then
            return
        end

        var8.applying = true
        local success2 = pcall(function()
            arg1[str1] = replacement
        end)
        var8.applying = false
        if success2 then
            var8.lastApplied = replacement
            return
        end

        if var8.writeFailureWarned then
            return
        end

        var8.writeFailureWarned = true
        local str2 = if typeof(arg1) == "Instance" then arg1.ClassName else typeof(arg1)
        local str3 = "write-failed property=" .. str1 .. " instanceType=" .. str2
        warn("[PLAYBACKANON] " .. str3)
        if tbl1 == tbl3 then
            failureReason = str3
        end
    end

    local function trackConnection(connection, arg1) -- Luacid: Inlined by compiler; 4 call sites recovered
        tbl8[connection] = true
        if arg1 == nil then
            return
        end

        local tbl10 = var6[arg1]
        if tbl10 == nil then
            tbl10 = {}
            var6[arg1] = tbl10
        end
        tbl10[connection] = true
    end

    local function unwatchInstance(arg1: Instance) -- Luacid: Inlined by compiler; 1 call site recovered
        var5[arg1] = nil

        var4[arg1] = nil
        local var7 = var6[arg1]
        if var7 == nil then
            return
        end
        var6[arg1] = nil
        for value in var7 do
            value:Disconnect()
            tbl8[value] = nil
        end
    end

    local function ensureInstanceCleanup(arg1)
        if typeof(arg1) ~= "Instance" or var6[arg1] ~= nil then
            return
        end

        var6[arg1] = {}
        trackConnection(arg1.AncestryChanged:Connect(function()
            local bool3 = false
            for _, value in var2 do
                if arg1 == value or arg1:IsDescendantOf(value) then
                    bool3 = true
                    break
                end
            end

            if not bool3 then
                unwatchInstance(arg1)
            end
        end), arg1)
    end

    local function watchProperty(arg1, str1: string, onChanged: ((...any) -> (...any))?, replacement: string?)
        local tbl10 = var5[arg1]
        if tbl10 == nil then
            tbl10 = {}
            var5[arg1] = tbl10
        end
        local var7 = tbl10[str1]
        if var7 ~= nil then
            if replacement ~= nil then
                var7.replacement = replacement
            end
            if onChanged ~= nil then
                var7.onChanged = onChanged
                onChanged()
                return
            end

            if replacement ~= nil then
                sanitizeProperty(arg1, str1)
            end
            return
        end

        tbl10[str1] = {
            applying = false,
            lastSource = nil,
            lastApplied = nil,
            onChanged = onChanged,
            replacement = replacement,
            writeFailureWarned = false
        }

        ensureInstanceCleanup(arg1)
        local success, result = pcall(function()
            return arg1:GetPropertyChangedSignal(str1)
        end)
        if success then
            trackConnection(result:Connect(function()
                local var8 = var5[arg1]
                local var9 = var8 and var8[str1]
                if var9 ~= nil and var9.onChanged ~= nil then
                    var9.onChanged()
                    return
                end
                sanitizeProperty(arg1, str1)
            end), arg1)
        end

        if onChanged ~= nil then
            onChanged()
            return
        end
        sanitizeProperty(arg1, str1)
    end

    local function func1()
        local tbl10 = {}
        for instance, value in pairs(var5) do
            for property in pairs(value) do
                table.insert(tbl10, { instance = instance, property = property })
            end
        end
        for _, value in tbl10 do
            sanitizeProperty(value.instance, value.property)
        end
    end

    local function scheduleSanitizeAll() -- Luacid: Inlined by compiler; 7 call sites recovered
        if bool1 then
            return
        end
        bool1 = true
        task.defer(function()
            if not bool1 then
                return
            end
            bool1 = false
            if not bool2 then
                func1()
            end
        end)
    end

    local function rememberName(arg1, str1: string): boolean
        if type(arg1) ~= "string" or arg1 == "" or arg1 == str1 or tbl3[arg1] ~= nil then
            return false
        end
        if tbl7[string.lower(arg1)] then
            return false
        end
        tbl3[arg1] = str1
        table.insert(tbl4, arg1)
        table.sort(tbl4, function(arg2, arg3): boolean
            return #arg2 > #arg3
        end)
        return true
    end

    local function watchIdentityProperty(arg1, str1: string, str2: string) -- Luacid: unused: defined but never referenced
        watchProperty(arg1, str1, function() -- name: rememberAndSanitize
            local var7 = var5[arg1]
            local var8 = var7 and var7[str1]
            if var8 == nil or var8.applying then
                return
            end

            local success, result = pcall(function()
                return arg1[str1]
            end)

            local bool3 = if success and result ~= var8.lastApplied then rememberName(result, str2) else false
            sanitizeProperty(arg1, str1)
            if bool3 then
                scheduleSanitizeAll()
            end
        end, str2)
    end

    local function watchVisibleInstance(arg1)
        if arg1:IsA("TextLabel") or arg1:IsA("TextButton") or arg1:IsA("TextBox") then
            watchProperty(arg1, "Text")
            return
        end

        if arg1:IsA("StringValue") then
            watchProperty(arg1, "Value")
            return
        end

        if not arg1:IsA("Humanoid") then
            return
        end

        watchProperty(arg1, "DisplayName")
        watchProperty(arg1, "InternalDisplayName")
        local parent = arg1.Parent
        if parent and parent:IsA("Model") then
            watchProperty(parent, "Name")
        end
    end

    local function watchCharacterIdentity(arg1, str1: string)
        local str2 = "Name"

        watchProperty(arg1, "Name", function() -- name: rememberAndSanitize
            local var7 = var5[arg1]
            local var8 = var7 and var7[str2]
            if var8 == nil or var8.applying then
                return
            end

            local success, result = pcall(function()
                return arg1[str2]
            end)

            local bool3 = if success and result ~= var8.lastApplied then rememberName(result, str1) else false
            sanitizeProperty(arg1, str2)
            if bool3 then
                scheduleSanitizeAll()
            end
        end, str1)

        if typeof(arg1) ~= "Instance" then
            return
        end
        local humanoid = arg1:FindFirstChildOfClass("Humanoid")
        if humanoid == nil then
            return
        end

        local str3 = "DisplayName"

        watchProperty(humanoid, "DisplayName", function() -- name: rememberAndSanitize
            local var7 = var5[humanoid]
            local var8 = var7 and var7[str3]
            if var8 == nil or var8.applying then
                return
            end

            local success, result = pcall(function()
                return humanoid[str3]
            end)

            local bool3 = if success and result ~= var8.lastApplied then rememberName(result, str1) else false
            sanitizeProperty(humanoid, str3)
            if bool3 then
                scheduleSanitizeAll()
            end
        end, str1)

        local str4 = "InternalDisplayName"

        watchProperty(humanoid, "InternalDisplayName", function() -- name: rememberAndSanitize
            local var7 = var5[humanoid]
            local var8 = var7 and var7[str4]
            if var8 == nil or var8.applying then
                return
            end

            local success, result = pcall(function()
                return humanoid[str4]
            end)

            local bool3 = if success and result ~= var8.lastApplied then rememberName(result, str1) else false
            sanitizeProperty(humanoid, str4)
            if bool3 then
                scheduleSanitizeAll()
            end
        end, str1)
    end

    local function watchPlayer(arg1)
        if var4[arg1] ~= nil then
            return
        end

        local var7 = tonumber(arg1.UserId)
        if type(arg1.Name) == "string" and arg1.Name ~= "" then
            tbl6[string.lower(arg1.Name)] = true
        end
        if type(arg1.DisplayName) == "string" and arg1.DisplayName ~= "" then
            tbl6[string.lower(arg1.DisplayName)] = true
        end

        local var8 = if var7 == nil or not (var7 > 0) then nil else tbl5[var7]
        local var9

        if var8 ~= nil then
            var9 = var8
        else
            repeat
                var9 = "Player" .. tostring(num1)
                num1 += 1
            until not tbl6[string.lower(var9)]
            if var7 ~= nil and var7 > 0 then
                tbl5[var7] = var9
            end
        end
        var4[arg1] = var9
        tbl7[string.lower(var9)] = true
        rememberName(arg1.Name, var9)
        rememberName(arg1.DisplayName, var9)

        local var10 = var9
        local str1 = "Name"

        watchProperty(arg1, "Name", function() -- name: rememberAndSanitize
            local var11 = var5[arg1]
            local var12 = var11 and var11[str1]
            if var12 == nil or var12.applying then
                return
            end

            local success, result = pcall(function()
                return arg1[str1]
            end)

            local bool3 = if success and result ~= var12.lastApplied then rememberName(result, var10) else false
            sanitizeProperty(arg1, str1)
            if bool3 then
                scheduleSanitizeAll()
            end
        end, var10)

        local var11 = var9
        local str2 = "DisplayName"

        watchProperty(arg1, "DisplayName", function() -- name: rememberAndSanitize
            local var12 = var5[arg1]
            local var13 = var12 and var12[str2]
            if var13 == nil or var13.applying then
                return
            end

            local success, result = pcall(function()
                return arg1[str2]
            end)

            local bool3 = if success and result ~= var13.lastApplied then rememberName(result, var11) else false
            sanitizeProperty(arg1, str2)
            if bool3 then
                scheduleSanitizeAll()
            end
        end, var11)

        local character = arg1.Character
        if character then
            watchCharacterIdentity(character, var9)
        end

        local success, result = pcall(function()
            return arg1.CharacterAdded
        end)
        if success and result then
            trackConnection(result:Connect(function(arg2)
                watchCharacterIdentity(arg2, var9)
            end), arg1)
        end

        scheduleSanitizeAll()
    end

    table.sort(players, function(arg1, arg2): boolean
        local num2 = tonumber(arg1.UserId) or 0
        local num3 = tonumber(arg2.UserId) or 0
        if num2 ~= num3 then
            return num2 < num3
        end

        return tostring(arg1.Name) < tostring(arg2.Name)
    end)
    for _, player in players do
        watchPlayer(player)
    end
    for _, value in var2 do
        for _, descendant in value:GetDescendants() do
            watchVisibleInstance(descendant)
        end
        local connection, var7 = value.DescendantAdded:Connect(watchVisibleInstance)
        trackConnection(connection, var7)
    end
    table.insert(tbl9, var3(watchPlayer))

    func1()
    bool1 = false
    print("[PLAYBACKANON] enabled source=lua")

    return function()
        bool2 = true
        bool1 = false
        for value in tbl8 do
            value:Disconnect()
        end
        for _, value in tbl9 do
            value()
        end
        if tbl1 == tbl3 then
            tbl1 = {}
            failureReason = nil
        end
    end
end

return module
