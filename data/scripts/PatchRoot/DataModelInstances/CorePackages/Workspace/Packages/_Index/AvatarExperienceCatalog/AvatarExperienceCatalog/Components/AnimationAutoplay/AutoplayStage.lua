-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:41:22Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local TweenService = game:GetService("TweenService")

local AnimationAutoplayTuning = require(script.Parent.AnimationAutoplayTuning)
local _Types = require(script.Parent.Types)

local brickYellow = Color3.fromRGB(218, 203, 173)

local cloudyGrey = Color3.fromRGB(170, 170, 170)

local var1 = nil
local var2 = nil
local var3 = nil

local function cancelTween() -- Luacid: Inlined by compiler; 5 call sites recovered
    if var3 then
        var3:Cancel()
        var3 = nil
    end
end

local function createStage()
    local animationAutoplayStage = Instance.new("Frame")
    animationAutoplayStage.Name = "AnimationAutoplayStage"
    animationAutoplayStage.Size = UDim2.fromScale(1, 1)
    animationAutoplayStage.BackgroundTransparency = 1
    animationAutoplayStage.Visible = false

    local viewport = Instance.new("ViewportFrame")
    viewport.Name = "Viewport"
    viewport.Size = UDim2.fromScale(1, 1)
    viewport.BackgroundTransparency = 1
    viewport.Ambient = cloudyGrey
    viewport.LightColor = brickYellow
    viewport.LightDirection = Vector3.new(-1, -1, 2)
    viewport.ZIndex = 2
    viewport.Parent = animationAutoplayStage

    local uiCorner = Instance.new("UICorner")
    uiCorner.Parent = viewport

    local worldModel = Instance.new("WorldModel")
    worldModel.Parent = viewport

    local camera = Instance.new("Camera")
    camera.CameraType = Enum.CameraType.Scriptable
    camera.FieldOfView = AnimationAutoplayTuning.cameraFieldOfView
    camera.Parent = viewport
    viewport.CurrentCamera = camera

    animationAutoplayStage.Destroying:Connect(function()
        if var1 and var1.frame == animationAutoplayStage then
            var1 = nil
            var2 = nil
        end
    end)

    return {
        frame = animationAutoplayStage,
        viewport = viewport,
        worldModel = worldModel,
        camera = camera,
        corner = uiCorner
    }
end

local function getStage() -- Luacid: Inlined by compiler; 3 call sites recovered
    if var1 == nil then
        var1 = createStage()
    end
    return var1
end

local function reset(tbl1) -- Luacid: Inlined by compiler; 2 call sites recovered
    cancelTween()
    tbl1.worldModel:ClearAllChildren()
    tbl1.frame.Visible = false
    tbl1.viewport.ImageTransparency = 0
end

local module = {}

function module.acquire(arg1, offset: number)
    getStage()
    local var4 = var1

    if not pcall(function()
        var4.frame.Parent = arg1
    end) then
        var1 = nil
        getStage()
        var4 = var1

        var4.frame.Parent = arg1
    end
    reset(var4)
    var4.corner.CornerRadius = UDim.new(0, offset)

    local tbl1 = {}
    var2 = tbl1
    local function isCurrent(): boolean -- Luacid: Inlined by compiler; 5 call sites recovered
        return var2 == tbl1
    end

    return {
        worldModel = var4.worldModel,
        camera = var4.camera,
        getAspectRatio = function()
            local absoluteSize = var4.viewport.AbsoluteSize

            if absoluteSize.X > 0 and absoluteSize.Y > 0 then
                return absoluteSize.X / absoluteSize.Y
            end

            return 1
        end,
        warmUp = function()
            if isCurrent() then
                var4.viewport.ImageTransparency = 0.99
                var4.frame.Visible = true
            end
        end,
        show = function()
            if isCurrent() then
                cancelTween()
                var4.viewport.ImageTransparency = 0
                var4.frame.Visible = true
            end
        end,
        fadeIn = function(tweenInfo: TweenInfo, callback: (...any) -> (...any))
            if not isCurrent() then
                return
            end

            cancelTween()
            var4.frame.Visible = true
            local tween = TweenService:Create(var4.viewport, tweenInfo, { ImageTransparency = 0 })
            var3 = tween
            tween.Completed:Connect(function(playbackState: Enum.PlaybackState)
                if playbackState == Enum.PlaybackState.Completed and isCurrent() then
                    callback()
                end
            end)
            tween:Play()
        end,
        isCurrent = isCurrent,
        release = function()
            if not isCurrent() then
                return
            end
            var2 = nil
            reset(var4)
            pcall(function()
                var4.frame.Parent = nil
            end)
        end
    }
end

function module.getFrame()
    return getStage().frame
end

return module
