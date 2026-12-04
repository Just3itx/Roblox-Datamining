-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:51:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local dependencies = require(scriptParentParent.dependencies)

local GuiService = game:GetService("GuiService")
local Roact = dependencies.Roact
local AppCommonLib = dependencies.AppCommonLib
local RobloxAppAssets = dependencies.RobloxAppAssets
local Cryo = dependencies.Cryo

local Immutable = AppCommonLib.Immutable
local GetImageSetData = RobloxAppAssets.GetImageSetData
local GetImageSetPathPattern = RobloxAppAssets.GetImageSetPathPattern

local var1 = Roact.PureComponent:extend("ImageSetLabel")

function var1.render(arg1)
    local var2, var3 = GetImageSetData(GuiService:GetResolutionScale())
    local var4 = var2[arg1.props.Image]

    if not var4 then
        local forwardRef = arg1.props.forwardRef
        local var5 = Immutable.RemoveFromDictionary(arg1.props, "forwardRef")
        var5[Roact.Ref] = forwardRef
        return Roact.createElement("ImageLabel", var5)
    end

    local forwardRef = arg1.props.forwardRef
    local var5 = Immutable.RemoveFromDictionary(arg1.props, "Image", "ImageRectOffset", "ImageRectSize", "SliceCenter", "forwardRef")

    var5[Roact.Ref] = forwardRef

    if arg1.props.Image then
        var5.Image = GetImageSetPathPattern(var4.ImageSet)
    end

    if arg1.props.ImageRectOffset then
        var5.ImageRectOffset = Vector2.new(
            var4.ImageRectOffset.X + arg1.props.ImageRectOffset.X * var3,
            var4.ImageRectOffset.Y + arg1.props.ImageRectOffset.Y * var3
        )
    else
        var5.ImageRectOffset = var4.ImageRectOffset
    end

    if arg1.props.ImageRectSize then
        var5.ImageRectSize = Vector2.new(arg1.props.ImageRectSize.X * var3, arg1.props.ImageRectSize.Y * var3)
    else
        var5.ImageRectSize = var4.ImageRectSize
    end

    if arg1.props.SliceCenter then
        var5.SliceCenter = Rect.new(
            arg1.props.SliceCenter.Min.X * var3,
            arg1.props.SliceCenter.Min.Y * var3,
            arg1.props.SliceCenter.Max.X * var3,
            arg1.props.SliceCenter.Max.Y * var3
        )
        if arg1.props.SliceScale then
            var5.SliceScale = arg1.props.SliceScale / var3
        else
            var5.SliceScale = 1 / var3
        end
    end

    return Roact.createElement("ImageLabel", var5)
end

return Roact.forwardRef(function(arg1, forwardRef)
    return Roact.createElement(var1, Cryo.Dictionary.join(arg1, { forwardRef = forwardRef }))
end)
