-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:11:34Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)

local _createSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

local function useActiveTabQuery(arg1, bool1: boolean)
    local current = arg1.useDebouncedQuery()
    local var2 = React.useRef("")
    if bool1 then
        var2.current = current
    end
    return var2.current
end

return useActiveTabQuery
