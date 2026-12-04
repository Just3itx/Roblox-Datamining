-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TrustedFriendCandidatesParent = script:FindFirstAncestor("TrustedFriendCandidates").Parent
local React = require(TrustedFriendCandidatesParent.React)
local Foundation = require(TrustedFriendCandidatesParent.Foundation)
local UserList = require(TrustedFriendCandidatesParent.UserList)
local _AppCommonLib = require(TrustedFriendCandidatesParent.AppCommonLib)
local ScreenSizeImpressionsTracker = require(TrustedFriendCandidatesParent.Impressions).ScreenSizeImpressionsTracker

local UserListLayoutAdaptor = UserList.UserListLayoutAdaptor
local LayoutMode = UserList.Enums.LayoutMode

local function TrustedFriendCandidatesSectionView(tbl1)
    if not tbl1.isVisible then
        return nil
    end

    return React.createElement(Foundation.View, {
        tag = "col size-full-0 auto-y padding-top-xlarge",
        testId = "TrustedFriendCandidatesSectionView",
        LayoutOrder = tbl1.layoutOrder,
        ref = tbl1.containerRef,
        onAbsolutePositionChanged = tbl1.onLayoutChanged,
        onAbsoluteSizeChanged = tbl1.onLayoutChanged
    }, {
        UserList = React.createElement(UserListLayoutAdaptor, {
            layoutMode = LayoutMode.Vertical,
            header = {
                title = tbl1.title
            },
            entities = tbl1.entities,
            isScrollEnabled = false,
            hasMore = tbl1.hasMore,
            onLoadMore = tbl1.onLoadMore,
            renderRow = tbl1.renderRow,
            onRowSelectedOverride = tbl1.onRowSelected
        }),
        ImpressionsTracker = React.createElement(ScreenSizeImpressionsTracker, {
            parentRef = tbl1.containerRef,
            pageContext = tbl1.impressions.pageContext,
            dataUpdatedTimestamp = tbl1.impressions.dataUpdatedTimestamp,
            impressionsTag = tbl1.impressions.impressionsTag,
            sendImpressions = tbl1.impressions.sendImpressions,
            scrollViewPositionChangedSignal = tbl1.impressions.scrollViewPositionChangedSignal
        })
    })
end

return TrustedFriendCandidatesSectionView
