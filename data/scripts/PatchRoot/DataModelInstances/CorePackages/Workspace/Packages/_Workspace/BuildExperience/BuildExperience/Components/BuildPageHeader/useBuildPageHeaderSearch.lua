-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:34Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local Foundation = require(BuildExperienceParent.Foundation)
local Motion = require(BuildExperienceParent.Motion)
local React = require(BuildExperienceParent.React)

local FIntBuildCompactSearchFadeMilliseconds = require(BuildExperience.Flags.FIntBuildCompactSearchFadeMilliseconds)
local _createSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local releaseFocusWithin = require(BuildExperience.utils.releaseFocusWithin)

local function useBuildPageHeaderSearch(tbl1)
    local searchQueryStore = tbl1.searchQueryStore
    local headerRef = React.useRef(nil)
    local var2 = searchQueryStore.useIsSearchActive()
    local isCompactSearchOpen = tbl1.isCompact and var2
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    local var4, var5 = Motion.useMotion({ progress = if isCompactSearchOpen then 1 else 0 })

    React.useEffect(function()
        if not var2 then
            releaseFocusWithin(headerRef.current)
        end
    end, { var2 })

    local var6 = React.useRef(tbl1.isCompact)
    var6.current = tbl1.isCompact

    React.useEffect(function()
        return function()
            if var6.current then
                searchQueryStore.endSearch()
                return
            end
            searchQueryStore.setIsSearchActive(false)
        end
    end, { searchQueryStore })

    React.useEffect(function()
        var5(
            Motion.createState({
                progress = if isCompactSearchOpen then 1 else 0
            }, {
                default = Motion.transition({
                    duration = if reducedMotion then 0 else FIntBuildCompactSearchFadeMilliseconds / 1000,
                    easingStyle = Enum.EasingStyle.Quad
                })
            })
        )
    end, { var5, isCompactSearchOpen, reducedMotion })

    return {
        isCompactSearchOpen = isCompactSearchOpen,
        fadeProgress = var4.progress,
        headerRef = headerRef
    }
end

return useBuildPageHeaderSearch
