-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:41:24Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Workspace = game:GetService("Workspace")

local AnimationAutoplayTuning = require(script.Parent.AnimationAutoplayTuning)
local _Types = require(script.Parent.Types)

local carouselMinVisibleFraction = AnimationAutoplayTuning.carouselMinVisibleFraction

local function getVisibleSize(tbl1, tbl2)
    local left = tbl1.left
    local top = tbl1.top
    local right = tbl1.right
    local bottom = tbl1.bottom
    for _, value in tbl2 do
        left = math.max(left, value.left)
        top = math.max(top, value.top)
        right = math.min(right, value.right)
        bottom = math.min(bottom, value.bottom)
    end
    return right - left, bottom - top
end

local function boundsOf(vector2: Vector2, vector2_2: Vector2) -- Luacid: Inlined by compiler; 4 call sites recovered
    return {
        left = vector2.X,
        top = vector2.Y,
        right = vector2.X + vector2_2.X,
        bottom = vector2.Y + vector2_2.Y
    }
end

local function inspect(arg1)
    local var1 = arg1
    local tbl1 = {}
    local var2 = nil
    local var3 = nil

    while arg1 do
        if arg1:IsA("GuiObject") then
            if not arg1.Visible then
                return false, tbl1, nil, nil
            end
            if arg1 ~= var1 then
                if arg1:IsA("ScrollingFrame") then
                    table.insert(tbl1, boundsOf(arg1.AbsolutePosition, arg1.AbsoluteWindowSize))
                    local scrollingDirection = arg1.ScrollingDirection
                    local absoluteCanvasSize = arg1.AbsoluteCanvasSize
                    local absoluteWindowSize2 = arg1.AbsoluteWindowSize
                    if var2 == nil and scrollingDirection ~= Enum.ScrollingDirection.X and absoluteCanvasSize.Y > absoluteWindowSize2.Y + 1 then
                        var2 = arg1
                    end

                    if var3 == nil and scrollingDirection ~= Enum.ScrollingDirection.Y and absoluteCanvasSize.X > absoluteWindowSize2.X + 1 then
                        var3 = arg1
                    end
                elseif arg1.ClipsDescendants then
                    table.insert(tbl1, boundsOf(arg1.AbsolutePosition, arg1.AbsoluteSize))
                end
            end
        elseif arg1:IsA("LayerCollector") and not arg1.Enabled then
            return false, tbl1, nil, nil
        end
        arg1 = arg1.Parent
    end
    return true, tbl1, var2, var3
end

return {
    measureAnimationTiles = function(tbl1)
        local currentCamera = Workspace.CurrentCamera
        local vector2 = if currentCamera then currentCamera.ViewportSize else Vector2.new(1920, 1080)
        local tbl2 = {
            left = 0,
            top = 0,
            right = vector2.X,
            bottom = vector2.Y
        }
        local tbl3 = ({})
        local num1 = 0
        local function idOf(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
            local var1 = tbl3[arg1]
            if var1 == nil then
                num1 += 1
                var1 = num1
                tbl3[arg1] = var1
            end
            return var1
        end

        local result = {}
        for key, value2 in tbl1 do
            local absoluteSize = value2.AbsoluteSize
            if value2.Parent == nil or absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
                continue
            end

            local absolutePosition = value2.AbsolutePosition
            local func1 = getVisibleSize
            local tbl4 = boundsOf(absolutePosition, absoluteSize)

            local var1, var2 = func1(tbl4, { tbl2 })
            if var2 <= 0 or var1 < absoluteSize.X * carouselMinVisibleFraction then
                continue
            end

            local bool1, tbl5, var3, var4 = inspect(value2)
            if not bool1 then
                continue
            end

            table.insert(tbl5, tbl2)
            local func2 = getVisibleSize
            local tbl6 = boundsOf(absolutePosition, absoluteSize)

            local var5, visibleHeight = func2(tbl6, tbl5)
            if visibleHeight <= 0 or var5 < absoluteSize.X * carouselMinVisibleFraction then
                continue
            end

            table.insert(result, {
                key = key,
                x = absolutePosition.X,
                y = absolutePosition.Y,
                height = absoluteSize.Y,
                visibleHeight = visibleHeight,
                groupId = if var4 then `carousel:{idOf(var4)}` else `grid:{if var3 then idOf(var3) else 0}`,
                isCarousel = var4 ~= nil
            })
        end
        return result
    end,
    isTileShown = function(arg1)
        if arg1.Parent == nil then
            return false
        end
        return (inspect(arg1))
    end,
    getVisibleSize = getVisibleSize
}
