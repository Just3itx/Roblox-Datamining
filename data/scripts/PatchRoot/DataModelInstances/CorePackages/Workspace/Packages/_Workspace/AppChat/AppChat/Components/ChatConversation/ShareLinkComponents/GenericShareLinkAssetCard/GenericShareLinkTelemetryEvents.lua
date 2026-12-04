-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:32:11Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local Telemetry = require(AppChat.Telemetry.Telemetry)
local namedCounterConfigurationAndFormat = require(AppChat.Telemetry.DefaultTelemetryEvents).namedCounterConfigurationAndFormat

return {
    Rendered = Telemetry.new({
        name = "genericShareLinkCardRendered",
        description = "A v2 share link that chat has no dedicated card for rendered as the generic card.",
        lastUpdated = { 2026, 10, 22 },
        backendsList = {
            namedCounterConfigurationAndFormat("AppChat.ShareLink.GenericCard.Rendered", function(tbl1)
                return {
                    linkType = tbl1.linkType,
                    status = tbl1.status
                }
            end)
        }
    }),
    Tapped = Telemetry.new({
        name = "genericShareLinkCardTapped",
        description = "The user tapped a generic share link card to open the link.",
        lastUpdated = { 2026, 10, 22 },
        backendsList = {
            namedCounterConfigurationAndFormat("AppChat.ShareLink.GenericCard.Tapped", function(tbl1)
                return {
                    linkType = tbl1.linkType
                }
            end)
        }
    })
}
