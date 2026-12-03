-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:11:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function createDefaultVoiceDeviceRequester(tbl1)
    local tbl2 = ({})
    local tbl3 = ({})

    local function tryCreateDevice(arg1)
        local success, result = pcall(tbl1.isVoiceEnabledAsync, arg1)
        if not success then
            tbl1.log("Error getting voice enabled status for", arg1.Name, ": \"", result, "\"")
            return
        end
        tbl1.log("Voice enabled for", arg1.Name, ":", result)
        if result and tbl1.isPlayerInGame(arg1) then
            xpcall(tbl1.createDevice, function(arg2)
                tbl1.log("Error creating voice device for", arg1.Name, ": \"", arg2, "\"")
            end, arg1)
        end
    end

    return function(arg1)
        if tbl2[arg1] then
            tbl3[arg1] = true
            return
        end

        if tbl1.playerHasDevice(arg1) then
            tbl1.log("Skipping voice device for", arg1.Name, "that already has one")
            return
        end

        tbl2[arg1] = true
        repeat
            tbl3[arg1] = nil
            tryCreateDevice(arg1)
        until not tbl3[arg1] or tbl1.playerHasDevice(arg1) or not tbl1.isPlayerInGame(arg1)

        tbl2[arg1] = nil
        tbl3[arg1] = nil
    end
end

return createDefaultVoiceDeviceRequester
