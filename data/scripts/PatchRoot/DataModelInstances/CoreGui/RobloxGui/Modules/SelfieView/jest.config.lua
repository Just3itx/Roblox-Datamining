-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:11:44Z
-- Luau bytecode version: 14 | Luau type version: 3
local CorePackages = game:GetService("CorePackages")

local JestConfigs = require(CorePackages.Workspace.Packages.JestConfigs)

return {
    displayName = "CoreScripts-SelfieView",
    testMatch = { "**/*.test" },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.LogHandler,
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes
    }
}
