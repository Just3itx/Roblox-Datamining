-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:12:22Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local View = Foundation.View
local IconName = Foundation.Enums.IconName

local num1 = game:DefineFastInt("SpawnEffectTooltipDurationSeconds", 4)

local function SpawnEffectTooltipApp(tbl1)
    local var1, var2 = React.useState(true)
    React.useEffect(function()
        local var3 = task.delay(num1, function()
            var2(false)
            tbl1.onDismissed()
        end)
        return function()
            task.cancel(var3)
        end
    end, { tbl1.onDismissed })

    if not var1 then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center anchor-bottom-center size-full-0 auto-y",
            Position = UDim2.fromScale(0.5, 0.9)
        },
        {
            SnackbarContent = React.createElement(Snackbar_DEPRECATED, {
                title = RobloxTranslator:FormatByKey("Feature.RobloxSubscription.Notification.SpawnEffectFTUX"),
                icon = IconName.RobloxPlus
            })
        }
    )
end
return SpawnEffectTooltipApp
