-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:01:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local CreateTemporaryOverlay = require(script.Parent.CreateTemporaryOverlay)
local AimAlignmentProbe = require(script.Parent.AimAlignmentProbe)
local RecordedReticleAlignment = require(script.Parent.RecordedReticleAlignment)
local bool1 = game:DefineFastFlag("ExperienceStateReplayAimAlignmentProbe", false)

local bool2 = game:DefineFastFlag("ExperienceStateReplayCenterRecordedReticle", false)

local FFlagExperienceStateReplayRestoreRecordedClothing = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRestoreRecordedClothing)

local FFlagExperienceStateReplayUseRecordedCurrentCamera = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayUseRecordedCurrentCamera)

local module = {}

function module.create()
    local tbl1 = ({})
    local var1 = nil
    local bool3 = false
    local connection = nil
    local connection2 = nil
    local tbl2 = ({})
    local var2 = nil
    local var3 = nil
    local hasSyncedRecordedCamera = false
    local var4 = nil
    local num1 = 0

    local var5 = nil

    local bool5 = false
    local bool6 = false
    local num2 = 0
    local var6 = RecordedReticleAlignment.create()
    local bool7 = false
    local var7 = nil
    local tbl3 = ({})
    local tbl4 = {
        "BasePart",
        "Decal",
        "Beam",
        "ParticleEmitter",
        "Trail"
    }

    local function clearRecordedPovCameraState() -- Luacid: Inlined by compiler; 3 call sites recovered
        if var2 ~= nil then
            local camera = var2.camera
            if camera.Parent ~= nil then
                camera.CameraType = var2.cameraType
                camera.CameraSubject = var2.cameraSubject
                camera.Focus = var2.focus
                camera.FieldOfView = var2.fieldOfView
            end
            var2 = nil
        end

        var3 = nil
    end

    local function captureRecordedPovCameraState(camera: Camera)
        if var2 ~= nil and var2.camera == camera then
            return
        end

        clearRecordedPovCameraState()
        var4 = nil
        num1 = 0
        if var5 ~= nil and var5.camera ~= camera then
            var5 = nil
        end
        var2 = {
            camera = camera,
            cameraType = camera.CameraType,
            cameraSubject = camera.CameraSubject,
            focus = camera.Focus,
            fieldOfView = camera.FieldOfView
        }
    end

    local function restoreViewmodelPart(arg1, arg2) -- Luacid: Inlined by compiler; 3 call sites recovered
        local var8 = arg1.originalProperties[arg2]
        if var8 == nil then
            return
        end

        if var8.anchored ~= nil and arg2:IsA("BasePart") then
            arg2.Anchored = var8.anchored
        end
        arg2.LocalTransparencyModifier = var8.localTransparencyModifier
    end

    local function hasLocalTransparencyModifier(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
        for _, value in tbl4 do
            if arg1:IsA(value) then
                return true
            end
        end
        return false
    end

    local function removeCachedViewmodelPart(tbl5: {originalProperties: {[any]: any}, partIndices: {[any]: any}, parts: {[any]: any}}, arg1: Instance) -- Luacid: Inlined by compiler; 1 call site recovered
        local partIndex = tbl5.partIndices[arg1]
        if partIndex == nil then
            return
        end

        local part = tbl5.parts[#tbl5.parts]
        tbl5.parts[partIndex] = part
        tbl5.parts[#tbl5.parts] = nil
        tbl5.partIndices[arg1] = nil
        if part ~= arg1 then
            tbl5.partIndices[part] = partIndex
        end
        tbl5.originalProperties[arg1] = nil
    end

    local function getViewmodelParts(firstPersonViewmodel)
        local var8 = tbl1[firstPersonViewmodel]
        if var8 ~= nil then
            return var8.parts
        end

        local tbl5 = {
            parts = {},
            partIndices = {},
            originalProperties = {}
        }
        local function addPart(arg1)
            if not hasLocalTransparencyModifier(arg1) or tbl5.partIndices[arg1] ~= nil then
                return
            end

            table.insert(tbl5.parts, arg1)
            tbl5.partIndices[arg1] = #tbl5.parts
            local originalProperties = tbl5.originalProperties
            originalProperties[arg1] = {
                anchored = if arg1:IsA("BasePart") then arg1.Anchored else nil,
                localTransparencyModifier = arg1.LocalTransparencyModifier
            }
        end

        for _, descendant in firstPersonViewmodel:GetDescendants() do
            addPart(descendant)
        end
        tbl5.descendantAdded = firstPersonViewmodel.DescendantAdded:Connect(addPart)
        tbl5.descendantRemoving = firstPersonViewmodel.DescendantRemoving:Connect(function(descendant: Instance)
            restoreViewmodelPart(tbl5, descendant)
            removeCachedViewmodelPart(tbl5, descendant)
        end)
        tbl1[firstPersonViewmodel] = tbl5
        return tbl5.parts
    end

    local function clearViewmodelPartState(arg1)
        local var8 = tbl1[arg1]
        if var8 == nil then
            return
        end

        var8.descendantAdded:Disconnect()
        var8.descendantRemoving:Disconnect()
        for value in var8.originalProperties do
            restoreViewmodelPart(var8, value)
        end

        tbl1[arg1] = nil
    end

    local function clearViewmodelPartStates()
        local tbl5 = tbl1
        tbl1 = {}
        for _, value in tbl5 do
            value.descendantAdded:Disconnect()
            value.descendantRemoving:Disconnect()
            for value2 in value.originalProperties do
                restoreViewmodelPart(value, value2)
            end
        end

        var1 = nil
        bool3 = false
        tbl2 = {}
        if connection ~= nil then
            connection:Disconnect()
            connection = nil
        end
        if connection2 ~= nil then
            connection2:Disconnect()
            connection2 = nil
        end
    end

    local function clearHiddenAvatarParts() -- Luacid: Inlined by compiler; 3 call sites recovered
        for value, localTransparencyModifier in tbl3 do
            value.LocalTransparencyModifier = localTransparencyModifier
        end
        tbl3 = {}
        var7 = nil
    end

    local function clear() -- Luacid: Inlined by compiler; 1 call site recovered
        clearHiddenAvatarParts()
        clearViewmodelPartStates()
        clearRecordedPovCameraState()
        hasSyncedRecordedCamera = false
        var4 = nil
        var5 = nil
        bool5 = false
        num1 = 0
        bool6 = false
        num2 = 0
        var6.clear()
        bool7 = false
    end

    local function considerFirstPersonViewmodel(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
        if not arg1:IsA("Model") or arg1.Name ~= "FirstPerson" then
            return
        end
        if var1 ~= nil and var1 ~= arg1 then
            local var8 = var1
            clearViewmodelPartState(var8)
            if var8:IsDescendantOf(Workspace) then
                tbl2[var8] = true
            end
        end
        var1 = arg1
        tbl2[arg1] = nil
    end

    local function reconsiderPendingFirstPersonModels(arg1)
        local tbl5 = tbl2
        tbl2 = {}
        for value in tbl5 do
            if value:IsDescendantOf(Workspace) and (arg1 == nil or not value:IsDescendantOf(arg1)) then
                considerFirstPersonViewmodel(value)
            end
        end
    end

    local function findFirstPersonViewmodel()
        if var1 ~= nil then
            if var1:IsDescendantOf(Workspace) then
                return var1
            end
            local var8 = var1
            clearViewmodelPartState(var8)
            var1 = nil
            reconsiderPendingFirstPersonModels(var8)
        end

        if connection == nil then
            connection = Workspace.DescendantAdded:Connect(considerFirstPersonViewmodel)
            connection2 = Workspace.DescendantRemoving:Connect(function(descendant: Instance)
                tbl2[descendant] = nil
                if descendant == var1 then
                    clearViewmodelPartState(descendant)
                    var1 = nil
                    reconsiderPendingFirstPersonModels(descendant)
                end
            end)
        end

        local viewModels = Workspace:FindFirstChild("ViewModels")
        local firstPerson = viewModels and viewModels:FindFirstChild("FirstPerson")
        if firstPerson ~= nil and firstPerson:IsA("Model") then
            var1 = firstPerson
            tbl2[firstPerson] = nil
            return var1
        end

        if not bool3 then
            bool3 = true
            for _, descendant in Workspace:GetDescendants() do
                considerFirstPersonViewmodel(descendant)
            end
        end

        return var1
    end

    local function findRecordedCamera(currentCamera: Camera)
        if bool5 and currentCamera.Name == "Camera" and currentCamera.Parent == Workspace then
            var3 = currentCamera
            return currentCamera
        end

        local isDescendantOf = not (var3 == nil or var3 == currentCamera) and var3:IsDescendantOf(Workspace)

        if isDescendantOf and var3.Name == "Camera" then
            return var3
        end

        var3 = nil
        for _, child in Workspace:GetChildren() do
            if child:IsA("Camera") and child ~= currentCamera and child.Name == "Camera" then
                var3 = child
                return var3
            end
        end
        return nil
    end

    local function isUnsetFocus(cFrame: CFrame): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
        return cFrame == CFrame.new() or cFrame == CFrame.new(0, 0, -5)
    end

    local function stepAvatarVisibility(camera: Camera)
        if camera == nil then
            return
        end

        local cameraCFramePosition = camera.CFrame.Position
        local var8 = nil
        local num3 = 1.8
        for _, player in Players:GetPlayers() do
            local character = player.Character
            if player == Players.LocalPlayer or character == nil then
                continue
            end

            local head = character:FindFirstChild("Head")
            if head == nil or not head:IsA("BasePart") then
                continue
            end

            local magnitude = (head.Position - cameraCFramePosition).Magnitude
            if magnitude < num3 then
                var8 = character
                num3 = magnitude
            end
        end

        if var8 ~= var7 then
            clearHiddenAvatarParts()

            if var8 ~= nil then
                print("[CAMVIS] hiding camera-occupying avatar distance=" .. tostring(num3))
            end
            var7 = var8
        end
        if var7 == nil then
            return
        end

        for value, localTransparencyModifier in tbl3 do
            if not value:IsDescendantOf(var7) then
                value.LocalTransparencyModifier = localTransparencyModifier
                tbl3[value] = nil
            end
        end

        for _, descendant in var7:GetDescendants() do
            if not (descendant:IsA("BasePart") or descendant:IsA("Decal")) or descendant:FindFirstAncestorOfClass("Tool") ~= nil then
                continue
            end
            if tbl3[descendant] == nil then
                tbl3[descendant] = descendant.LocalTransparencyModifier
            end
            descendant.LocalTransparencyModifier = 1
        end
    end

    local function syncRecordedCamera()
        local currentCamera = Workspace.CurrentCamera
        if currentCamera == nil then
            return
        end
        local recordedCamera = findRecordedCamera(currentCamera)
        if recordedCamera == nil then
            return
        end

        captureRecordedPovCameraState(currentCamera)
        currentCamera.CameraType = Enum.CameraType.Scriptable
        currentCamera.CameraSubject = nil
        if recordedCamera ~= currentCamera then
            hasSyncedRecordedCamera = true
            currentCamera.CFrame = recordedCamera.CFrame
            local focus = recordedCamera.Focus

            if isUnsetFocus(focus) then
                focus = recordedCamera.CFrame
            end

            currentCamera.Focus = focus
            currentCamera.FieldOfView = recordedCamera.FieldOfView
            return
        end

        if var5 ~= nil and var5.camera == currentCamera then
            if currentCamera.CFrame ~= var5.cframe then
                currentCamera.CFrame = var5.cframe
            end
            if currentCamera.Focus ~= var5.focus then
                currentCamera.Focus = var5.focus
            end
            if currentCamera.FieldOfView ~= var5.fieldOfView then
                currentCamera.FieldOfView = var5.fieldOfView
            end
        end
    end
    local function stepRecordedPov()
        syncRecordedCamera()
        local currentCamera = Workspace.CurrentCamera
        if FFlagExperienceStateReplayRestoreRecordedClothing then
            stepAvatarVisibility(currentCamera)
        end

        if currentCamera ~= nil and var3 == nil then
            local currentCameraCFrame = currentCamera.CFrame
            if var4 ~= nil and currentCameraCFrame ~= var4 then
                num1 += 1
                if num1 >= 3 and not hasSyncedRecordedCamera then
                    hasSyncedRecordedCamera = true
                    print("[CAMDRV] synchronized moving in-place playback camera")
                end
            end
            var4 = currentCameraCFrame
        end
        if bool2 and not bool7 then
            local success, result = pcall(var6.step, currentCamera, currentCamera and findRecordedCamera(currentCamera))
            if not success then
                bool7 = true
                warn("[AIMALIGN] reticle correction failed: " .. tostring(result))
            end
        end
        if bool1 then
            num2 += 1
            if num2 % 300 == 1 then
                local success, result = pcall(AimAlignmentProbe.sample, currentCamera, currentCamera and findRecordedCamera(currentCamera))
                if not success then
                    warn("[AIMALIGN] probe failed: " .. tostring(result))
                end
            end
        end
        if not bool6 then
            return
        end

        local firstPersonViewmodel = findFirstPersonViewmodel()
        if currentCamera == nil then
            return
        end

        for _, value in firstPersonViewmodel == nil and {} or getViewmodelParts(firstPersonViewmodel) do
            if value:IsA("BasePart") then
                value.Anchored = true
            end
            value.LocalTransparencyModifier = 0
        end
    end

    return {
        activate = function(arg1, callback, arg2)
            clear()
            bool5 = FFlagExperienceStateReplayUseRecordedCurrentCamera and arg2 == true
            arg1 = string.gsub(arg1 or "RECORDED_POV_VIEWMODEL", "^%s+", "")
            arg1 = string.gsub(arg1, "%s+$", "")
            arg1 = if arg1 == "" then "RECORDED_POV_VIEWMODEL" else arg1

            if arg1 ~= "RECORDED_POV" and arg1 ~= "RECORDED_POV_VIEWMODEL" then
                warn("Unsupported headless replay camera mode: " .. arg1 .. "; using RECORDED_POV_VIEWMODEL")
                arg1 = "RECORDED_POV_VIEWMODEL"
            end

            bool6 = arg1 == "RECORDED_POV_VIEWMODEL"
            CreateTemporaryOverlay.hideOverlay()
            callback("ReplayCam", Enum.RenderPriority.Last.Value, stepRecordedPov)
            if not bool5 then
                return
            end
            local currentCamera = Workspace.CurrentCamera
            if currentCamera ~= nil and findRecordedCamera(currentCamera) == currentCamera then
                syncRecordedCamera()
            end
        end,
        clear = clear,
        hasSyncedRecordedCamera = function()
            return hasSyncedRecordedCamera
        end,
        noteAppliedProjection = function()
            if not bool5 then
                return
            end
            local currentCamera = Workspace.CurrentCamera
            if currentCamera == nil or findRecordedCamera(currentCamera) ~= currentCamera then
                return
            end

            local focus = currentCamera.Focus
            local tbl5 = {
                camera = currentCamera,
                cframe = currentCamera.CFrame,
                focus = 0,
                fieldOfView = 0
            }

            if isUnsetFocus(focus) then
                focus = currentCamera.CFrame
            end

            tbl5.focus = focus
            tbl5.fieldOfView = currentCamera.FieldOfView
            var5 = tbl5

            if not hasSyncedRecordedCamera then
                hasSyncedRecordedCamera = true
                print("[CAMDRV] synchronized recorded CurrentCamera from the source clock")
            end
        end
    }
end

return module
