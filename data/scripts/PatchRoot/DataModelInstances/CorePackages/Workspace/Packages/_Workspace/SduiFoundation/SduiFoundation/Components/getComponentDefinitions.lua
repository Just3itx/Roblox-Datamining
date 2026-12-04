-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:01:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SduiFoundation = script:FindFirstAncestor("SduiFoundation")
local SduiFoundationParent = SduiFoundation.Parent

local SduiComponentType = require(SduiFoundationParent.SduiCoreSystem).SduiComponentType

local FFlagSduiFoundationFloatingBanner = require(SduiFoundation.Flags.FFlagSduiFoundationFloatingBanner)
local FFlagSduiFoundationRating = require(SduiFoundation.Flags.FFlagSduiFoundationRating)
local FFlagSduiFoundationStatusBadge = require(SduiFoundation.Flags.FFlagSduiFoundationStatusBadge)
local FFlagSduiFoundationStatusIndicator = require(SduiFoundation.Flags.FFlagSduiFoundationStatusIndicator)

local function getComponentDefinitions()
    return {
        [SduiComponentType.FloatingBanner] = FFlagSduiFoundationFloatingBanner and {
            getLazyComponent = function()
                return require(SduiFoundation.Components.SduiFloatingBanner)
            end
        } or nil,
        [SduiComponentType.Rating] = FFlagSduiFoundationRating and {
            getLazyComponent = function()
                return require(SduiFoundation.Components.SduiRating)
            end
        } or nil,
        [SduiComponentType.StatusBadge] = FFlagSduiFoundationStatusBadge and {
            getLazyComponent = function()
                return require(SduiFoundation.Components.SduiStatusBadge)
            end
        } or nil,
        [SduiComponentType.StatusIndicator] = FFlagSduiFoundationStatusIndicator and {
            getLazyComponent = function()
                return require(SduiFoundation.Components.SduiStatusIndicator)
            end
        } or nil
    }
end

return getComponentDefinitions
