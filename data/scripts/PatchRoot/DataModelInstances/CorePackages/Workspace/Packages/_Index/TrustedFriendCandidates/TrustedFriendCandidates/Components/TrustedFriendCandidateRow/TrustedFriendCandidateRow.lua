-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:41:19Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TrustedFriendCandidatesParent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local React = require(TrustedFriendCandidatesParent.React)
local Foundation = require(TrustedFriendCandidatesParent.Foundation)
local _UserList = require(TrustedFriendCandidatesParent.UserList)
local useImpressionsTagger = require(TrustedFriendCandidatesParent.Impressions).useImpressionsTagger

local useTrustedFriendCandidateRowViewModel = require(script.Parent.useTrustedFriendCandidateRowViewModel)

local View = Foundation.View

local function TrustedFriendCandidateRow(arg1)
    local var1 = useTrustedFriendCandidateRowViewModel(arg1)
    local ref = React.useRef(nil)

    useImpressionsTagger(ref, arg1.impressionsTag, arg1.absolutePosition)

    return React.createElement(View, { tag = "size-full-0 auto-y", ref = ref }, { Row = arg1.createRow(var1) })
end

return TrustedFriendCandidateRow
