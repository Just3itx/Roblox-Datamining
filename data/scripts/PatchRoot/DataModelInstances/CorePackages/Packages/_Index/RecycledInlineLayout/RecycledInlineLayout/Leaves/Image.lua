-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:11:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local RecycledInlineLayoutParent = RecycledInlineLayout.Parent

local React = require(RecycledInlineLayoutParent.React)

local Toolkit = require(RecycledInlineLayout.Toolkit)

local function withDefault(arg1, arg2) -- Luacid: Inlined by compiler; 6 call sites recovered
    return arg1:map(function(arg3)
        return if arg3 == nil then arg2 else arg3
    end)
end

local Image, definition = Toolkit.defineLeaf({
    name = "Image",
    view = React.memo(function(arg1) -- name: ImageView
        local ref = React.useRef(nil)
        Toolkit.Utils.useTestId(arg1.testId, { ref })
        return React.createElement("ImageLabel", {
            ref = ref,
            Size = UDim2.fromScale(1, 1),
            Image = arg1.Image,
            ImageColor3 = withDefault(arg1.ImageColor3, Color3.new(1, 1, 1)),
            ImageTransparency = withDefault(arg1.ImageTransparency, 0),
            BackgroundColor3 = withDefault(arg1.BackgroundColor3, Color3.new(1, 1, 1)),
            BackgroundTransparency = withDefault(arg1.BackgroundTransparency, 1),
            BorderSizePixel = 0,
            ScaleType = withDefault(arg1.ScaleType, Enum.ScaleType.Stretch),
            ResampleMode = withDefault(arg1.ResampleMode, Enum.ResamplerMode.Default)
        })
    end),
    props = {
        Width = { layout = "measure", delivery = "binding" },
        Height = { layout = "measure", delivery = "binding" },
        Image = { layout = "none", delivery = "binding" },
        ImageColor3 = { layout = "none", delivery = "binding" },
        ImageTransparency = { layout = "none", delivery = "binding" },
        BackgroundColor3 = { layout = "none", delivery = "binding" },
        BackgroundTransparency = { layout = "none", delivery = "binding" },
        ScaleType = { layout = "none", delivery = "binding" },
        ResampleMode = { layout = "none", delivery = "binding" }
    },
    measure = function(arg1): Vector2
        return Vector2.new(arg1.Width or 0, arg1.Height or 0)
    end
})
return { Image = Image, definition = definition }
