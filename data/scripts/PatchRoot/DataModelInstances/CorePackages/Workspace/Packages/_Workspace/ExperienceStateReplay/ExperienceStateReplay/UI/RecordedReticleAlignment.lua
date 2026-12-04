-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:01:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Players = game:GetService("Players")

local AimAlignmentProbe = require(script.Parent.AimAlignmentProbe)

local module = {}

local function translatedPosition(uDim2: UDim2, vector2: Vector2) -- Luacid: Inlined by compiler; 1 call site recovered
    return UDim2.new(uDim2.X.Scale, uDim2.X.Offset + math.round(vector2.X), uDim2.Y.Scale, uDim2.Y.Offset + math.round(vector2.Y))
end

local function isEnabledScreenGuiDescendant(arg1, arg2)
    local parent = arg1.Parent
    while parent ~= nil and parent ~= arg2 do
        if parent:IsA("GuiObject") and not parent.Visible then
            return false
        end
        if parent:IsA("ScreenGui") then
            return parent.Enabled
        end
        if parent:IsA("BillboardGui") or parent:IsA("SurfaceGui") then
            return false
        end
        parent = parent.Parent
    end
    return false
end

local function isWeaponCrosshair(arg1, arg2)
    if string.lower(arg1.Name) ~= "crosshair" then
        return false
    end
    local parent = arg1.Parent
    while parent ~= nil and parent ~= arg2 do
        if parent.Name == "Mouse" then
            return true
        end
        parent = parent.Parent
    end
    return false
end

local function discover(arg1, vector2: Vector2?, vector2_2: Vector2)
    local tbl1 = {}
    local tbl2 = {}
    local tbl3 = ({})
    for _, descendant in arg1:GetDescendants() do
        if not (descendant:IsA("GuiObject") and descendant.Visible and isEnabledScreenGuiDescendant(descendant, arg1)) then
            continue
        end
        local absoluteSize = descendant.AbsoluteSize
        local bool1 = isWeaponCrosshair(descendant, arg1)
        local num1 = if bool1 then 256 else 128
        if not (absoluteSize.X > 0 and absoluteSize.Y > 0 and absoluteSize.X <= num1 and absoluteSize.Y <= num1) then
            continue
        end

        local var1 = descendant.AbsolutePosition + absoluteSize / 2
        local bool2 = not (vector2 == nil or not (math.abs(var1.X - vector2.X) <= 8)) and math.abs(var1.Y - vector2.Y) <= 8
        local var2 = var1.X - vector2_2.X
        local bool3 = math.abs(var2) <= 128 and math.abs(var1.Y - vector2_2.Y) <= 128
        local bool4 = not (vector2 == nil or not (math.abs(var1.X - vector2.X) <= 128)) and math.abs(var1.Y - vector2.Y) <= 128

        if bool1 then
            if var1.X >= 0 and var1.Y >= 0 and var1.X <= vector2_2.X * 2 then
                bool1 = var1.Y <= vector2_2.Y * 2
            else
                bool1 = false
            end
        end

        if AimAlignmentProbe.isAimName(descendant.Name) and (bool3 or bool4 or bool1) then
            table.insert(tbl1, descendant)
            tbl3[descendant] = var1
        elseif bool2 then
            table.insert(tbl2, descendant)
            tbl3[descendant] = var1
        end
    end

    if #tbl1 > 0 then
        tbl2 = tbl1
    end

    local tbl4 = ({})
    for _, value in tbl2 do
        tbl4[value] = true
    end
    local tbl5 = {}
    for _, value in tbl2 do
        local valueParent = value.Parent
        local bool1 = false

        while valueParent ~= nil and valueParent ~= arg1 do
            if tbl4[valueParent] then
                bool1 = true
                break
            end

            valueParent = valueParent.Parent
        end
        if not bool1 then
            table.insert(tbl5, value)
        end
    end
    return tbl5, #tbl1 > 0, tbl3
end

function module.create(arg1)
    local tbl1 = {}
    local tbl2 = {}
    local num1 = 0
    local var1 = arg1 or function(): PlayerGui? | Player
        local localPlayer = Players.LocalPlayer
        return localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")
    end

    local function clear()
        for _, value in tbl1 do
            if value.object.Parent ~= nil and value.object.Position == value.applied then
                value.object.Position = value.base
            end
        end
        tbl1 = {}
        tbl2 = {}
        num1 = 0
    end

    return {
        step = function(arg2, arg3)
            if arg2 == nil then
                clear()
                return
            end
            local viewportSize = arg2.ViewportSize
            local dmctRecordedViewportSize = if arg3 then arg3:GetAttribute("DMCTRecordedViewportSize") else nil

            if typeof(dmctRecordedViewportSize) ~= "Vector2" and arg2.GetAttribute then
                dmctRecordedViewportSize = arg2:GetAttribute("DMCTRecordedViewportSize")
            end
            if viewportSize.X < 16 or viewportSize.Y < 16 then
                clear()
                return
            end

            local bool1 = typeof(dmctRecordedViewportSize) == "Vector2" and dmctRecordedViewportSize.X >= 16 and dmctRecordedViewportSize.Y >= 16
            local var2 = if bool1 then (viewportSize - dmctRecordedViewportSize) / 2 else Vector2.zero
            local var3 = var1()
            if var3 == nil then
                clear()
                return
            end

            num1 += 1
            local bool2 = false
            for i = #tbl1, 1, -1 do
                local var4 = tbl1[i]

                if var4.object:IsDescendantOf(var3) and var4.object.Visible and isEnabledScreenGuiDescendant(var4.object, var3) then
                    continue
                end
                if var4.object.Parent ~= nil and var4.object.Position == var4.applied then
                    var4.object.Position = var4.base
                end
                print("[AIMALIGN] deselecting " .. var4.object:GetFullName())
                table.remove(tbl1, i)
                bool2 = true
            end

            if bool2 then
                tbl2 = {}
            end
            if #tbl1 == 0 and (bool2 or num1 % 60 == 1) then
                local func1 = discover
                local var4 = if bool1 then dmctRecordedViewportSize / 2 else nil
                local tbl3, bool3, tbl4 = func1(var3, var4, viewportSize / 2)
                local tbl5 = ({})
                for _, value in tbl3 do
                    if bool3 or tbl2[value] then
                        table.insert(tbl1, {
                            object = value,
                            base = value.Position,
                            applied = value.Position,
                            offset = if bool3 then viewportSize / 2 - tbl4[value] else nil
                        })
                        print("[AIMALIGN] centering " .. value:GetFullName())
                    else
                        tbl5[value] = true
                    end
                end
                tbl2 = tbl5
            end

            for _, value in tbl1 do
                local objectPosition = value.object.Position
                if objectPosition ~= value.applied then
                    value.base = objectPosition
                end
                value.applied = translatedPosition(value.base, value.offset or var2)
                value.object.Position = value.applied
            end
            if num1 % 300 == 1 and #tbl1 > 0 then
                local var4 = tbl1[1]
                print(
                    "[AIMALIGN] active=" .. var4.object:GetFullName() .. " applied=" .. tostring(var4.applied) .. " absolute=" .. tostring(var4.object.AbsolutePosition)
                )
            end
        end,
        clear = clear
    }
end
return module
