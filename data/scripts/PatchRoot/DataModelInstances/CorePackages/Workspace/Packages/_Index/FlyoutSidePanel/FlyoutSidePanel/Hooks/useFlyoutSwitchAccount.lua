-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:32:13Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local FlyoutSidePanelParent = FlyoutSidePanel.Parent

local React = require(FlyoutSidePanelParent.React)
local FlyoutAccountSwitcherIXP = require(FlyoutSidePanelParent.SharedExperimentDefinition).FlyoutAccountSwitcherIXP
local FlyoutAnalytics = require(FlyoutSidePanel.Analytics.FlyoutAnalytics)
local FFlagFlyoutKeepSwitchAccountBottomButton = require(FlyoutSidePanelParent.SharedFlags).FFlagFlyoutKeepSwitchAccountBottomButton

local function useFlyoutSwitchAccount<T>(callback: ((...any) -> (...any))?, callback2: (...any) -> (...any))
    local dismissRef = React.useRef(nil)

    local var2 = React.useCallback(function(source: string)
        local current = dismissRef.current
        if current then
            current()
        end
        callback2()
        local onFlyoutSwitchAccountClicked = FlyoutAnalytics.onFlyoutSwitchAccountClicked
        local tbl1 = { source = 0 }
        if not FFlagFlyoutKeepSwitchAccountBottomButton then
            source = FlyoutAccountSwitcherIXP.getClickSource()
        end

        tbl1.source = source
        onFlyoutSwitchAccountClicked(tbl1)

        if callback then
            callback()
        end
    end, { callback2, callback })

    local var3 = React.useCallback(function()
        var2(FlyoutAccountSwitcherIXP.getClickSource())
    end, { var2 })

    local var4 = React.useCallback(function()
        var2("bottom_button")
    end, { var2 })

    local anchorRef = React.useRef(nil)

    local tbl1 = {
        onProfileActivated = 0,
        onBottomButtonActivated = 0,
        anchorRef = 0,
        dismissRef = 0
    }

    if not callback then
        var3 = nil
    end

    tbl1.onProfileActivated = var3
    if not callback then
        var4 = nil
    end

    tbl1.onBottomButtonActivated = var4
    tbl1.anchorRef = anchorRef
    tbl1.dismissRef = dismissRef
    return tbl1
end

return useFlyoutSwitchAccount
