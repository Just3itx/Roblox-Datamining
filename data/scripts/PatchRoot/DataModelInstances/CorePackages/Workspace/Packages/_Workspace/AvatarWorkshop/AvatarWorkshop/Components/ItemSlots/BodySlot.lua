-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:31:35Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Players = game:GetService("Players")

local AvatarWorkshopParent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(AvatarWorkshopParent.React)

local brickYellow = Color3.fromRGB(218, 203, 173)

local mediumStoneGrey = Color3.fromRGB(163, 162, 165)

local function createBodyDescription(tbl1): HumanoidDescription -- Luacid: Inlined by compiler; 1 call site recovered
    local humanoidDescription = Instance.new("HumanoidDescription")
    humanoidDescription.Head = tbl1.head
    humanoidDescription.Torso = tbl1.torso
    humanoidDescription.RightArm = tbl1.rightArm
    humanoidDescription.LeftArm = tbl1.leftArm
    humanoidDescription.RightLeg = tbl1.rightLeg
    humanoidDescription.LeftLeg = tbl1.leftLeg

    humanoidDescription.HeadColor = mediumStoneGrey
    humanoidDescription.TorsoColor = mediumStoneGrey
    humanoidDescription.RightArmColor = mediumStoneGrey
    humanoidDescription.LeftArmColor = mediumStoneGrey
    humanoidDescription.RightLegColor = mediumStoneGrey
    humanoidDescription.LeftLegColor = mediumStoneGrey

    return humanoidDescription
end

local function BodySlot(tbl1)
    local ref = React.useRef(nil)
    local var1 = React.useRef(nil)
    local var2 = React.useRef(nil)
    local var4, var5 = React.useBinding(CFrame.new())

    React.useLayoutEffect(function()
        if ref.current then
            ref.current.CurrentCamera = var2.current
        end
    end, {})

    local head = tbl1.head
    local torso = tbl1.torso
    local rightArm = tbl1.rightArm
    local leftArm = tbl1.leftArm
    local rightLeg = tbl1.rightLeg
    local leftLeg = tbl1.leftLeg

    React.useEffect(function()
        local bool1 = false

        task.spawn(function()
            local success, result = pcall(function(): Model
                return Players:CreateHumanoidModelFromDescriptionAsync(
                    createBodyDescription(
                        {
                            head = head,
                            torso = torso,
                            rightArm = rightArm,
                            leftArm = leftArm,
                            rightLeg = rightLeg,
                            leftLeg = leftLeg
                        }
                    ),
                    Enum.HumanoidRigType.R15
                )
            end)

            local var6 = if success then result else nil
            local current = var1.current
            if bool1 or current == nil then
                if var6 then
                    var6:Destroy()
                end
                return
            end

            current:ClearAllChildren()

            if not var6 then
                warn("Players:CreateHumanoidModelFromDescriptionAsync error:", result)
                return
            end

            local humanoidRootPart = var6:FindFirstChild("HumanoidRootPart")
            if humanoidRootPart and humanoidRootPart:IsA("BasePart") then
                humanoidRootPart.Anchored = true
            end

            var6:PivotTo(CFrame.new())
            local pivot = var6:GetPivot()
            var5(CFrame.new(pivot.Position + pivot.LookVector * 6, pivot.Position) - Vector3.new(0, 0.75, 0))

            var6.Parent = current
        end)

        return function()
            bool1 = true
        end
    end, {
        head,
        torso,
        rightArm,
        leftArm,
        rightLeg,
        leftLeg
    })
    return React.createElement("ViewportFrame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        LightColor = brickYellow,
        LightDirection = Vector3.new(-1, -1, 2),
        ref = ref
    }, {
        WorldModel = React.createElement("WorldModel", { ref = var1 }),
        Camera = React.createElement("Camera", { CameraType = Enum.CameraType.Scriptable, CFrame = var4, ref = var2 })
    })
end

return BodySlot
