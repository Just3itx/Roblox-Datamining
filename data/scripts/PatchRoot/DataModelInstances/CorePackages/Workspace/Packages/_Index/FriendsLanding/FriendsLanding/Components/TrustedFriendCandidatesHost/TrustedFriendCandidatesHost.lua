-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:42:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local FriendsLandingParent = FriendsLanding.Parent

local React = require(FriendsLandingParent.React)
local _AppCommonLib = require(FriendsLandingParent.AppCommonLib)
local useNavigation = require(FriendsLandingParent.Navigation).useNavigation
local AppPage = require(FriendsLandingParent.RobloxAppEnums).AppPage
local Sources = require(FriendsLandingParent.SocialLuaAnalytics).Analytics.Enums.Sources
local TrustedFriendCandidatesSection = require(FriendsLandingParent.TrustedFriendCandidates).TrustedFriendCandidatesSection
local FFlagEnableSplitPane = require(FriendsLandingParent.SharedFlags).FFlagEnableSplitPane
local FFlagFriendsLandingRefreshKeepsFilter = require(FriendsLandingParent.SharedFlags).FFlagFriendsLandingRefreshKeepsFilter

local Constants = require(FriendsLanding.Common.Constants)
local EnumScreens = require(FriendsLanding.EnumScreens)

local function TrustedFriendCandidatesHost(tbl1)
    local var1 = useNavigation()

    local onAddPress = React.useCallback(function(userId: string, onRequestSent: (...any) -> (...any))
        var1.push(
            AppPage.TrustedContactsModal,
            {
                props = {
                    userId = userId,
                    source = Sources.FriendsLandingTrustedCandidates,
                    onRequestSent = onRequestSent
                }
            }
        )
    end, { var1 })

    local onAcceptPress = React.useCallback(function(userId: string)
        var1.push(
            AppPage.TrustedContactsModal,
            {
                props = {
                    userId = userId,
                    source = Sources.FriendsLandingTrustedCandidates
                }
            }
        )
    end, { var1 })

    local onRowSelected = React.useCallback(function(detail: string)
        (if FFlagEnableSplitPane then var1.push else var1.navigate)(
            AppPage.ProfilePlatform,
            {
                detail = detail,
                extraProps = {
                    source = Constants.FriendsLandingTrustedCandidatesSourceName
                }
            }
        )
    end, { var1 })

    return React.createElement(TrustedFriendCandidatesSection, {
        onAddPress = onAddPress,
        onAcceptPress = onAcceptPress,
        onRowSelected = onRowSelected,
        pageContext = EnumScreens.FriendsLanding,
        layoutOrder = tbl1.layoutOrder,
        refreshSignal = if FFlagFriendsLandingRefreshKeepsFilter then tbl1.refreshSignal else nil
    })
end

return TrustedFriendCandidatesHost
