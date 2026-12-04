-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:50Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CollectionService = game:GetService("CollectionService")

local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local VideoUtils = require(SearchResultsParent.VideoUtils)
local ReadingOrderPosition = VideoUtils.ReadingOrderPosition
local ViewportAutoplayAnchorTileTag = VideoUtils.ViewportAutoplayAnchorTileTag

local FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx = require(SearchResultsParent.SharedFlags).FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx

local num1 = game:DefineFastInt("LuaAppVideoAutoplayWinnerLineTieMarginTenthsPx", 5) / 10

local function getFirstTwoAnchors(scrollingFrame: ScrollingFrame, num2: number)
    local var1 = nil
    local var2 = nil
    local var3 = nil
    local var4 = nil
    for _, value in CollectionService:GetTagged(ViewportAutoplayAnchorTileTag) do
        if not (value:IsA("GuiObject") and value:IsDescendantOf(scrollingFrame)) then
            continue
        end

        local absolutePosition = value.AbsolutePosition
        local absoluteSize = value.AbsoluteSize
        if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
            continue
        end

        local var5 = ReadingOrderPosition.get(absolutePosition.Y, absolutePosition.X, absoluteSize.Y, num2)
        if var2 == nil or var5 < var2 then
            var3 = var1
            var1 = value
            var4 = var2
            var2 = var5
        elseif var4 == nil or var5 < var4 then
            var3 = value
            var4 = var5
        end
    end

    return var1, var2, var3, var4
end

local function createSearchResultsVideoAutoplayWinnerLine()
    local var1 = nil
    local var2 = nil
    local var3 = nil
    local var4 = nil

    return function(arg1, arg2)
        local num2 = math.max(arg1.max.X - arg1.min.X, 1)
        if not arg2:IsA("ScrollingFrame") or arg2.CanvasPosition.Y ~= 0 then
            if num2 == var1
                and var4 ~= nil
                and var2 ~= nil
                and var2:IsDescendantOf(arg2)
                and (var3 == nil or var3:IsDescendantOf(arg2))
            then
                return var4 - arg1.min.Y
            end

            return nil
        end

        var1 = nil
        var2 = nil
        var3 = nil
        var4 = nil

        local var5, var6, var7, var8 = getFirstTwoAnchors(arg2, num2)
        if var5 == nil or var6 == nil then
            return nil
        end

        local var9

        if var7 ~= nil and var8 ~= nil and var5.Parent == var7.Parent then
            var9 = (var6 + var8) / 2 - num1
        else
            var9 = math.min(
                var5.AbsolutePosition.Y + var5.AbsoluteSize.Y / 2,
                arg1.min.Y + FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx
            )
        end

        if arg1.max.Y < var9 then
            return nil
        end

        var1 = num2
        var2 = var5
        var3 = var7
        var4 = var9
        return var9 - arg1.min.Y
    end
end

return createSearchResultsVideoAutoplayWinnerLine
