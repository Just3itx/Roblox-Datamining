-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:41:53Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(BuildExperienceParent.React)

local FundedErrorDialogView = require(script.Parent.FundedErrorDialogView)
local useFundedErrorDialogViewModel = require(script.Parent.useFundedErrorDialogViewModel)

local function FundedErrorDialogContainer(arg1)
    local var1 = useFundedErrorDialogViewModel(arg1)
    return React.createElement(FundedErrorDialogView, var1)
end

return FundedErrorDialogContainer
