-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:40Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local CloudPlayTelemetry = require(script.CloudPlayTelemetry)
local UnsuccessfulJoin = require(script.UnsuccessfulJoin)
local showUnsupportedFeatureSnackbar = require(script.showUnsupportedFeatureSnackbar)

return {
    markUnsuccessfulJoin = UnsuccessfulJoin.markUnsuccessfulJoin,
    consumeUnsuccessfulJoin = UnsuccessfulJoin.consumeUnsuccessfulJoin,
    mountCloudPlayUIOverlay = require(script.mountCloudPlayUIOverlay),
    getCloudClientService = require(script.getCloudClientService),
    showUnsupportedFeatureSnackbar = showUnsupportedFeatureSnackbar,
    CloudPlayTelemetry = CloudPlayTelemetry,
    ["jest.config"] = script["jest.config"]
}
