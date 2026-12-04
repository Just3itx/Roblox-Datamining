-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:41:41Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local DataHydration = script:FindFirstAncestor("DataHydration")
local DataHydrationParent = DataHydration.Parent

local HttpClient = require(DataHydrationParent.HttpClient)
local _MomentsTypes = require(DataHydrationParent.MomentsTypes)
local _MomentsStoreTypes = require(DataHydration.Moments.MomentsStoreTypes)
local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)

local tbl1 = { comments = true, reactionMilestone = true, likes = true, rollup = true }

local tbl2 = { creator = true, commenter = true }

local function optionalNumber(arg1): number? -- Luacid: Inlined by compiler; 7 call sites recovered
    return if type(arg1) == "number" then arg1 else nil
end

local function asObject(arg1) -- Luacid: Inlined by compiler; 2 call sites recovered
    return if type(arg1) == "table" then arg1 else {}
end

local function decodeToast(toast)
    assert(type(toast) == "table", "postNextToast: toast was not an object")

    local kind = toast.kind
    assert(type(kind) == "string" and tbl1[kind], `postNextToast: unknown toast kind {tostring(kind)}`)
    local feedItemId = toast.feedItemId
    assert(type(feedItemId) == "string", "postNextToast: toast had no feedItemId")

    local tbl3 = {}
    local actorUserIds = toast.actorUserIds
    if type(actorUserIds) == "table" then
        for _, actorUserId in actorUserIds do
            if type(actorUserId) == "number" then
                table.insert(tbl3, actorUserId)
            end
        end
    end

    local category = toast.category
    if type(category) ~= "string" or not tbl2[category] then
        category = nil
    end

    local tbl4 = asObject(toast.counts)
    local counts = {
        comments = optionalNumber(tbl4.comments),
        commenters = optionalNumber(tbl4.commenters),
        milestone = optionalNumber(tbl4.milestone),
        moments = optionalNumber(tbl4.moments),
        reactionMilestones = optionalNumber(tbl4.reactionMilestones),
        likedComments = optionalNumber(tbl4.likedComments)
    }
    local commentId = toast.commentId

    local tbl6 = {
        kind = kind,
        category = category,
        feedItemId = feedItemId,
        commentId = 0,
        actorUserIds = 0,
        counts = 0,
        truncated = 0
    }

    if type(commentId) ~= "string" then
        commentId = nil
    end

    tbl6.commentId = commentId
    tbl6.actorUserIds = tbl3
    tbl6.counts = counts
    tbl6.truncated = toast.truncated == true
    return tbl6
end

local function postNextToast(body, network)
    local url, headers = constructApiUrl("engagement-activity-api/v1/activity/next-toast")

    return HttpClient.fetch({
        method = "POST",
        url = url,
        headers = headers,
        body = body,
        analyticsKey = "moments.next-toast",
        network = network,
        retry = false,
        decode = function(arg1)
            local tbl3 = asObject(arg1)

            return {
                toast = if tbl3.toast == nil then nil else decodeToast(tbl3.toast),
                retryAfter = optionalNumber(tbl3.retryAfter)
            }
        end
    })
end

return postNextToast
