-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:31:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local _Types = require(script.Types)
local windowShownBesideSideSheet = require(script.windowShownBesideSideSheet)

return {
    Analytics = require(script.Analytics.AnalyticsConstants),
    Constants = require(script.Constants),
    GetSideSheetStore = require(script.Stores.GetSideSheetStore),
    getClaimedWindowAreaBesideSideSheet = require(script.getClaimedWindowAreaBesideSideSheet),
    getSideSheetVisibility = require(script.getSideSheetVisibility),
    getWindowShownBesideSideSheet = windowShownBesideSideSheet.getWindowShownBesideSideSheet,
    logSidesheetClosed = require(script.Analytics.SidesheetAnalytics).logSidesheetClosed,
    releaseWindowBesideSideSheet = require(script.releaseWindowBesideSideSheet),
    setWindowShownBesideSideSheet = windowShownBesideSideSheet.setWindowShownBesideSideSheet,
    ["jest.config"] = script["jest.config"]
}
