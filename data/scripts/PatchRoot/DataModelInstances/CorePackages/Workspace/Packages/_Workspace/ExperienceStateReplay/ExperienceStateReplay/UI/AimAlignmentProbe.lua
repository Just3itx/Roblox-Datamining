-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:01:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")

local module = {}

local function hasSightWord(name: string)
    local str1 = string.lower(name)
    local num1 = 1

    while true do
        local var1, var2 = string.find(str1, "sight", num1, true)
        if var1 == nil or var2 == nil then
            break
        end

        local var3 = if var1 > 1 then string.sub(name, var1 - 1, var1 - 1) else ""
        local str2 = string.sub(name, var1, var1)
        local str3 = string.sub(name, var2 + 1, var2 + 1)
        if str3 == "s" then
            str3 = string.sub(name, var2 + 2, var2 + 2)
        end
        local bool1 = var3 == "" or string.match(var3, "%l") == nil or str2 == "S"
        local bool2 = str3 == "" or string.match(str3, "%l") == nil
        if bool1 and bool2 then
            return true
        end
        num1 = var1 + 1
    end

    return false
end

function module.isAimName(name: string): boolean
    local str1 = string.lower(name)
    return string.find(str1, "crosshair", 1, true) ~= nil or string.find(str1, "reticle", 1, true) ~= nil or hasSightWord(name)
end

function module.offsetFromViewportCenter(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2)
    return vector2 + vector2_2 / 2 - vector2_3 / 2
end

local function firstHiddenAncestor(arg1, arg2: PlayerGui? | Player)
    local parent = arg1.Parent
    while parent ~= nil and parent ~= arg2 do
        if parent:IsA("GuiObject") and not parent.Visible then
            return parent
        end
        if parent:IsA("ScreenGui") and not parent.Enabled then
            return parent
        end
        parent = parent.Parent
    end
    return nil
end

function module.sample(arg1, recordedCameraPresent)
    if arg1 == nil then
        return
    end

    local viewportSize = arg1.ViewportSize
    if viewportSize.X < 16 or viewportSize.Y < 16 then
        return
    end

    local dmctRecordedViewportSize = if recordedCameraPresent == nil then nil else recordedCameraPresent:GetAttribute("DMCTRecordedViewportSize")

    if typeof(dmctRecordedViewportSize) ~= "Vector2" and arg1.GetAttribute then
        dmctRecordedViewportSize = arg1:GetAttribute("DMCTRecordedViewportSize")
    end
    if typeof(dmctRecordedViewportSize) ~= "Vector2" then
        dmctRecordedViewportSize = Vector2.new(0, 0)
    end
    print(
        string.format(
            "[AIMALIGN] renderViewport=%.0fx%.0f recordedViewport=%.0fx%.0f recordedCameraPresent=%s",
            viewportSize.X,
            viewportSize.Y,
            dmctRecordedViewportSize.X,
            dmctRecordedViewportSize.Y,
            tostring(recordedCameraPresent ~= nil)
        )
    )
    local vector2, vector2_2 = GuiService:GetGuiInset()
    print(string.format("[AIMALIGN] guiInset topLeft=%s bottomRight=%s", tostring(vector2), tostring(vector2_2)))

    local localPlayer = Players.LocalPlayer
    local var1 = localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")
    if var1 == nil then
        print("[AIMALIGN] PlayerGui unavailable")
        return
    end

    local num1 = 0
    local num2 = 0
    local tbl1 = {}
    for _, child in var1:GetChildren() do
        if not child:IsA("ScreenGui") then
            continue
        end

        num2 += 1
        if num2 <= 12 then
            print(
                string.format(
                    "[AIMALIGN] screenGui=%s enabled=%s ignoreInset=%s",
                    child:GetFullName(),
                    tostring(child.Enabled),
                    tostring(child.IgnoreGuiInset)
                )
            )
        end
    end

    print("[AIMALIGN] screenGuiCount=" .. tostring(num2))
    for _, descendant in var1:GetDescendants() do
        if not descendant:IsA("GuiObject") then
            continue
        end

        local success, result, result2 = pcall(function()
            return descendant.AbsolutePosition, descendant.AbsoluteSize
        end)
        if not success or result == nil or result2 == nil then
            continue
        end

        local center = result + result2 / 2
        local var3 = firstHiddenAncestor(descendant, var1)

        if descendant.Visible
            and var3 == nil
            and result2.X > 0
            and result2.Y > 0
            and result2.X <= 128
            and result2.Y <= 128
            and math.abs(center.X - viewportSize.X / 2) <= 160
            and math.abs(center.Y - viewportSize.Y / 2) <= 100
        then
            table.insert(
                tbl1,
                {
                    object = descendant,
                    center = center,
                    size = result2,
                    distance = (center - viewportSize / 2).Magnitude
                }
            )
        end

        local nearRecordedCenter

        if dmctRecordedViewportSize.X > 16
            and dmctRecordedViewportSize.Y > 16
            and result2.X > 0
            and result2.Y > 0
            and result2.X <= 128
            and result2.Y <= 128
            and math.abs(center.X - dmctRecordedViewportSize.X / 2) <= 8
        then
            nearRecordedCenter = math.abs(center.Y - dmctRecordedViewportSize.Y / 2) <= 8
        else
            nearRecordedCenter = false
        end

        local var4 = module.isAimName(descendant.Name) or nearRecordedCenter
        if var4 then
            num1 += 1
        end
        if var4 and num1 <= 12 then
            local var5 = module.offsetFromViewportCenter(result, result2, viewportSize)
            local descendantParent = descendant.Parent
            local var6 = if descendantParent and descendantParent:IsA("GuiObject") then string.format(" pos=%s size=%s", tostring(descendantParent.AbsolutePosition), tostring(descendantParent.AbsoluteSize)) else ""
            print(
                string.format(
                    "[AIMALIGN] candidate=%s nearRecordedCenter=%s visible=%s hiddenAncestor=%s pos=(%.1f,%.1f) size=(%.1f,%.1f) centerOffset=(%.1f,%.1f) authored=%s anchor=%s parent=%s%s",
                    descendant:GetFullName(),
                    tostring(nearRecordedCenter),
                    tostring(descendant.Visible),
                    if var3 then var3:GetFullName() else "none",
                    result.X,
                    result.Y,
                    result2.X,
                    result2.Y,
                    var5.X,
                    var5.Y,
                    tostring(descendant.Position),
                    tostring(descendant.AnchorPoint),
                    if descendantParent then descendantParent:GetFullName() else "nil",
                    var6
                )
            )
        end
    end

    print("[AIMALIGN] candidateCount=" .. tostring(num1))
    table.sort(tbl1, function(arg2, arg3): boolean
        return arg2.distance < arg3.distance
    end)
    local num3 = #tbl1

    for i = 1, math.min(num3, 12) do
        local var2 = tbl1[i]
        print(
            string.format(
                "[AIMALIGN] nearCenterVisible=%s class=%s center=(%.1f,%.1f) size=(%.1f,%.1f) parent=%s",
                var2.object:GetFullName(),
                var2.object.ClassName,
                var2.center.X,
                var2.center.Y,
                var2.size.X,
                var2.size.Y,
                var2.object.Parent:GetFullName()
            )
        )
    end
end

return module
