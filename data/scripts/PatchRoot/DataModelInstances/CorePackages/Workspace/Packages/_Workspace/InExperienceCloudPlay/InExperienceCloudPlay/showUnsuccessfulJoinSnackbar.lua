-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local InExperienceCloudPlayParent = InExperienceCloudPlay.Parent

local Foundation = require(InExperienceCloudPlayParent.Foundation)
local _InExperienceLocales = require(InExperienceCloudPlayParent.InExperienceLocales)
local TransientUIOverlay = require(InExperienceCloudPlayParent.TransientUIOverlay)
local CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)
local DefaultLoadingScreen = require(InExperienceCloudPlay.DefaultLoadingScreen)
local UnsuccessfulJoin = require(InExperienceCloudPlay.UnsuccessfulJoin)

local num1 = game:DefineFastInt("CloudPlayUnsuccessfulJoinSnackbarSeconds", 7)

local function showUnsuccessfulJoinSnackbar(arg1)
    local var1, var2 = UnsuccessfulJoin.consumeUnsuccessfulJoin()
    if not var1 then
        return
    end

    local function show()
        TransientUIOverlay.displaySnackbar({
            kind = "snackbar",
            title = arg1:Format("Feature.CloudClient.Label.CloudPlayJoinFailed"),
            icon = Foundation.Enums.IconName.TriangleExclamation
        }, num1)

        CloudPlayTelemetry.logUnsuccessfulJoinSnackbarShown(var2, "connection_failure")
    end

    if DefaultLoadingScreen.isRemoved() then
        show()
        return
    end
    local var3 = nil
    var3 = DefaultLoadingScreen.subscribeRemoved(function()
        var3()
        show()
    end)
end

return showUnsuccessfulJoinSnackbar
