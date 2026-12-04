-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:11Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TrustedFriendCandidatesParent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local SocialLuaAnalytics = require(TrustedFriendCandidatesParent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local Sources = SocialLuaAnalytics.Analytics.Enums.Sources

local ButtonNames = require(script.Parent.ButtonNames)
local EventNames = require(script.Parent.EventNames)

local function identity<T>(arg1: T): T
    return arg1
end

local FriendsLandingTrustedCandidates = Sources.FriendsLandingTrustedCandidates

local dynamicCustomFields = {
    targetUserId = identity,
    absolutePosition = identity,
    contextType = identity,
    friendRequestOriginSource = identity,
    candidateState = identity
}

local function rowEvent(description: string, overrideName: string, staticCustomFields)
    return {
        description = description,
        lastUpdated = { 26, 11, 11 },
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function()
                    return overrideName
                end,
                staticCustomFields = staticCustomFields,
                dynamicCustomFields = dynamicCustomFields
            },
            {
                type = SupportedTelemetryBackends.RobloxTelemetryCounter
            }
        }
    }
end

return {
    defaults = {
        throttlingThousandths = game:DefineFastInt("TrustedFriendCandidatesAnalyticsThrottlingThousandths", 10000),
        links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/trusted_connections.proto"
    },
    [EventNames.SectionSeen] = {
        description = "Trusted friend candidates section shown",
        lastUpdated = { 26, 11, 11 },
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function()
                    return EventTypes.UserSeen
                end,
                staticCustomFields = {
                    eventContext = Contexts.FriendsLanding,
                    namespace = "TrustedFriendCandidates",
                    source = FriendsLandingTrustedCandidates
                }
            },
            {
                type = SupportedTelemetryBackends.RobloxTelemetryCounter
            }
        }
    },
    [EventNames.RowSeen] = rowEvent("Trusted friend candidate rows shown", EventTypes.UserSeen, {
        eventContext = Contexts.FriendsLanding,
        namespace = "TrustedFriendCandidates",
        source = FriendsLandingTrustedCandidates
    }),
    [EventNames.AddClicked] = rowEvent("Trusted friend candidate Add button clicked", EventTypes.ButtonClick, {
        eventContext = Contexts.FriendsLanding,
        namespace = "TrustedFriendCandidates",
        source = FriendsLandingTrustedCandidates,
        btn = ButtonNames.AddTrustedConnection
    }),
    [EventNames.AcceptClicked] = rowEvent("Trusted friend candidate Accept button clicked", EventTypes.ButtonClick, {
        eventContext = Contexts.FriendsLanding,
        namespace = "TrustedFriendCandidates",
        source = FriendsLandingTrustedCandidates,
        btn = ButtonNames.AcceptTrustedConnection
    })
}
