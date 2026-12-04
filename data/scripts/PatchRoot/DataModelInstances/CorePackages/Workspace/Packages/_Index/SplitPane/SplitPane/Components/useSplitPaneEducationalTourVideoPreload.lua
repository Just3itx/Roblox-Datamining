-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:52:06Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SplitPaneParent = script:FindFirstAncestor("SplitPane").Parent

local React = require(SplitPaneParent.React)
local Responsive = require(SplitPaneParent.Responsive)
local useIsTvRemoteDevice = require(SplitPaneParent.RoactUtils).Hooks.useIsTvRemoteDevice

local FFlagSplitPaneMicroGamepadPointerControls = require(SplitPaneParent.SharedFlags).FFlagSplitPaneMicroGamepadPointerControls

local SplitPaneEducationalTourSteps = require(script.Parent.SplitPaneEducationalTourSteps)
local getSplitPaneEducationalTourVideoAssetId = require(script.Parent.getSplitPaneEducationalTourVideoAssetId)

local function getPreloadAssetIds(bool1: boolean)
    local preloadAssetIds = {}
    local tbl1 = ({})
    local function add(str1: string) -- Luacid: Inlined by compiler; 2 call sites recovered
        if not tbl1[str1] then
            tbl1[str1] = true
            table.insert(preloadAssetIds, str1)
        end
    end
    for k, splitPaneEducationalTourStep in SplitPaneEducationalTourSteps do
        add((getSplitPaneEducationalTourVideoAssetId(splitPaneEducationalTourStep, bool1, false)))
        if k == 1 then
            add((getSplitPaneEducationalTourVideoAssetId(splitPaneEducationalTourStep, bool1, true)))
        end
    end
    return preloadAssetIds
end

local function useSplitPaneEducationalTourVideoPreload(bool1: boolean, tbl1)
    local var1 = if FFlagSplitPaneMicroGamepadPointerControls then useIsTvRemoteDevice() else false
    local bool2 = Responsive.usePreferredInput() == Responsive.Input.Directional and not var1
    local var2 = React.useRef(false)

    React.useEffect(function()
        if not bool1 or var2.current then
            return
        end
        var2.current = true
        local var3 = tbl1 or game:GetService("ContentProvider")
        local preloadAssetIds = getPreloadAssetIds(bool2)
        task.spawn(function()
            pcall(function()
                var3:PreloadAsync(preloadAssetIds)
            end)
        end)
    end, { bool1, bool2, tbl1 })
end

return useSplitPaneEducationalTourVideoPreload
