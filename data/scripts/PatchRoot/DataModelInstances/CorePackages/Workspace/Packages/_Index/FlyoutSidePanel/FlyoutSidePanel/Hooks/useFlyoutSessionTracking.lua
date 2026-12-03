-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:32:10Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FlyoutSidePanelParent = script:FindFirstAncestor("FlyoutSidePanel").Parent

local React = require(FlyoutSidePanelParent.React)
local useDrawerVisible = require(FlyoutSidePanelParent.Drawer).Hooks.useDrawerVisible
local useRoactService = require(FlyoutSidePanelParent.RobloxAppHooks).useRoactService
local AppSessionService = require(FlyoutSidePanelParent.RoactServiceTags).AppSessionService
local Level2b = require(FlyoutSidePanelParent.RobloxAppSessionization).SessionType.StructuralIdentifier.Level2b

local function setFlyoutSession(tbl1) -- Luacid: Inlined by compiler; 2 call sites recovered
    if tbl1:SessionExists(Level2b) and not tbl1:SessionExists("flyout") then
        tbl1:SetSession(Level2b, "flyout", "Flyout")
    end
end

local function removeFlyoutSession(tbl1) -- Luacid: Inlined by compiler; 2 call sites recovered
    if tbl1:SessionExists("flyout") then
        tbl1:RemoveSession("flyout")
    end
end

local function useFlyoutSessionTracking()
    local var1 = useDrawerVisible()
    local var2 = useRoactService(AppSessionService)

    React.useLayoutEffect(function()
        if var2 == nil then
            return
        end

        local var3 = var2

        if not var1 then
            removeFlyoutSession(var3)
            return
        end

        setFlyoutSession(var3)

        local connection = if typeof(var3) ~= "Instance" and var3.SessionChangedSignal ~= nil then var3.SessionChangedSignal:connect(function(arg1)
            if arg1 ~= "flyout" then
                setFlyoutSession(var3)
            end
        end) else nil

        return function()
            if connection ~= nil then
                connection:disconnect()
            end
            removeFlyoutSession(var3)
        end
    end, { var1, var2 })
end

return useFlyoutSessionTracking
