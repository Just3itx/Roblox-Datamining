-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:01:50Z
-- Luau bytecode version: 14 | Luau type version: 3
local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")

local Service = require(Chrome.Service)
local IntegrationIds = require(CorePackages.Workspace.Packages.InExperienceSideSheet).Constants.IntegrationIds
local registerConnectIntegration = require(script.Parent.registerConnectIntegration)

return if require(script.Parent.isConnectDropdownEnabled)() then registerConnectIntegration(IntegrationIds.ConnectDropdown, Service.AvailabilitySignal.Available) else nil
