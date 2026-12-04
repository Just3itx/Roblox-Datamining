-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:01:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MomentsParent = script:FindFirstAncestor("Moments").Parent

local UserInputService = game:GetService("UserInputService")

local React = require(MomentsParent.React)

local function useTouchScrollEnabled()
    local function isNonTouch(userInputType): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
        return userInputType == Enum.UserInputType.MouseWheel
            or userInputType == Enum.UserInputType.MouseButton1
            or userInputType == Enum.UserInputType.MouseMovement
            or userInputType == Enum.UserInputType.Keyboard
    end

    local var1, var2 = React.useState(function(): boolean
        return not isNonTouch((UserInputService:GetLastInputType()))
    end)

    React.useEffect(function()
        local connection = UserInputService.LastInputTypeChanged:Connect(function(lastInputType: Enum.UserInputType)
            if lastInputType == Enum.UserInputType.Touch then
                var2(true)
            elseif isNonTouch(lastInputType) then
                var2(false)
            end
        end)
        return function()
            connection:Disconnect()
        end
    end, {})

    return var1
end

return useTouchScrollEnabled
