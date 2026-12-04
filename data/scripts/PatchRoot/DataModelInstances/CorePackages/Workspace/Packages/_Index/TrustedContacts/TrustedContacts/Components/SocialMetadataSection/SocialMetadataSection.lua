-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:11:43Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local TrustedContactsParent = TrustedContacts.Parent

local React = require(TrustedContactsParent.React)
local UserProfiles = require(TrustedContactsParent.UserProfiles)
local useLocalization = require(TrustedContactsParent.Localization).Hooks.useLocalization

local _GraphQLServer = require(TrustedContactsParent.GraphQLServer)

local isCustomNil = require(TrustedContacts.Utils.isCustomNil)

local Signals = require(TrustedContactsParent.Signals)
local SignalsReact = require(TrustedContactsParent.SignalsReact)

local Foundation = require(TrustedContactsParent.Foundation)
local Skeleton = Foundation.Skeleton

local View = Foundation.View

local UserTile = require(TrustedContactsParent.UserTile).UserTile
local LayoutMode = require(TrustedContactsParent.UserTile).LayoutMode

local SocialMetadataIconsAndTextsSection = require(script.Parent.SocialMetadataIconsAndTextsSection)
local useSignalProfileInsightsByUserId = require(TrustedContactsParent.ProfileInsights).useSignalProfileInsightsByUserId
local AmpUpsell = require(TrustedContactsParent.AmpUpsell)
local AmpApiProvider = AmpUpsell.AmpApiProvider
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local FFlagProfilePlatformAddTC = require(TrustedContactsParent.SharedFlags).FFlagProfilePlatformAddTC
local FStringParentLinkAmpNameSpace = require(TrustedContactsParent.SharedFlags).FStringParentLinkAmpNameSpace
local FFlagTFClassmatesProfileInsight = require(TrustedContactsParent.SharedFlags).FFlagTFClassmatesProfileInsight

local var1 = UserProfiles.Stores.UserProfileStore.get()

return function(tbl1)
    local var2 = React.useMemo(function()
        return Signals.createComputed(function(arg1)
            local var2 = var1 and var1.fetchNamesByUserIds({ tostring(tbl1.userId) })(arg1)

            local var3 = var2 and var2.data and var2.data[1]
            local names = var3 and var3.names
            return {
                combinedName = if names then names.getCombinedName(arg1) else "",
                username = if names then names.getUsername() else ""
            }
        end)
    end, { tbl1.userId })

    local var3 = SignalsReact.useSignalState(var2)
    local username = var3.username
    local combinedName = var3.combinedName

    local var4, var5 = useSignalProfileInsightsByUserId({ userId = tbl1.userId, rankingStrategy = "tc_info_boost", forceFetch = true })
    local userAgeVerifiedBracket = if isCustomNil(var4.userAgeVerifiedBracket) then nil else var4.userAgeVerifiedBracket
    local var6 = useLocalization(
        {
            userAgeVerifiedBracket = userAgeVerifiedBracket,
            yourLinkedParent = "Feature.Friends.Label.YourLinkedParent"
        }
    )

    local var7, var8 = React.useState(false)
    local var9 = var7
    local var10 = var8

    React.useEffect(function()
        local tbl2 = {
            name = "otherUser",
            type = "UserId",
            value = tbl1.userId
        }
        local var11 = AmpApiProvider.upsellFeatureAccess("IsLinkedChildOf", {}, FStringParentLinkAmpNameSpace, { tbl2 })

        var10(var11.access == AccessResponseEnum.Granted)
    end, { tbl1.userId })

    local var11 = React.useMemo(function()
        if var6.userAgeVerifiedBracket then
            return ` \226\128\162 {var6.userAgeVerifiedBracket}`
        end
        return nil
    end, { var6.userAgeVerifiedBracket })

    local avatarWithNames = React.useMemo(function()
        local var12 = Foundation.Hooks.useTokens()
        local createElement = React.createElement
        local var13 = View
        local tbl2 = { tag = "size-0-1200 auto-x row align-y-center", LayoutOrder = 1 }
        local tbl3 = {
            UserTile = React.createElement(UserTile, {
                userId = tbl1.userId,
                userPresenceType = Foundation.Enums.UserPresence.None,
                layoutMode = LayoutMode.wide,
                title = if var9 then var6.yourLinkedParent else combinedName,
                subtitle = if username == "" then nil else `@{username}{var11 or ""}`,
                titleStyle = var12.Typography.TitleMedium,
                subtitleStyle = var12.Typography.BodyMedium,
                onActivated = nil
            })
        }
        return createElement(var13, tbl2, tbl3)
    end, {
        tbl1.userId,
        combinedName,
        var9,
        var10,
        var6.yourLinkedParent,
        username,
        var11
    })

    local profileInsightIconItems = React.useMemo(function()
        return {
            mutualFriends = if isCustomNil(var4.mutualFriends) then nil else var4.mutualFriends,
            friendshipAgeUnixSeconds = if isCustomNil(var4.friendshipAgeUnixSeconds) then nil else var4.friendshipAgeUnixSeconds,
            friendRequestOriginSource = if isCustomNil(var4.friendRequestOriginSource) then nil else var4.friendRequestOriginSource,
            accountCreationDateUnixSeconds = if isCustomNil(var4.accountCreationDateUnixSeconds) then nil else var4.accountCreationDateUnixSeconds,
            localizedCountryName = if isCustomNil(var4.localizedCountryName) then nil else var4.localizedCountryName,
            isClassmate = if FFlagTFClassmatesProfileInsight and var4.isClassmate == true then true else nil
        }
    end, { var4 })

    return React.createElement(View, {
        tag = {
            ["col size-full-0 auto-y align-x-left radius-medium bg-shift-100"] = true,
            ["gap-medium padding-medium"] = tbl1.isVerticallyConstrained,
            ["gap-large padding-large"] = not tbl1.isVerticallyConstrained
        },
        LayoutOrder = 2
    }, {
        AvatarWithNames = avatarWithNames,
        SocialMetadataIconAndTextList = if var5 then React.createElement(
            Skeleton,
            {
                Size = UDim2.new(1, 0, 0, 50),
                LayoutOrder = if FFlagProfilePlatformAddTC then tbl1.layoutOrder else 2
            }
        ) else React.createElement(SocialMetadataIconsAndTextsSection, {
            profileInsightIconItems = profileInsightIconItems,
            isVerticallyConstrained = tbl1.isVerticallyConstrained,
            layoutOrder = if FFlagProfilePlatformAddTC then tbl1.layoutOrder else 2
        })
    })
end
