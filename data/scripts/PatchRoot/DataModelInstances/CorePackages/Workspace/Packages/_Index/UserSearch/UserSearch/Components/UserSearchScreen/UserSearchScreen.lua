-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:01:49Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local HttpService = game:GetService("HttpService")

local UserSearch = script:FindFirstAncestor("UserSearch")
local UserSearchParent = UserSearch.Parent

local React = require(UserSearchParent.React)

local AppPage = require(UserSearchParent.RobloxAppEnums).AppPage

local useStyle = require(UserSearchParent.UIBlox).Core.Style.useStyle
local FullscreenPageWithSafeArea = require(UserSearchParent.AppBlox).FullscreenPageWithSafeArea

local useNavigation = require(UserSearchParent.Navigation).useNavigation
local useLocalization = require(UserSearchParent.Localization).Hooks.useLocalization
local SocialPersonalizationSurfaceKeys = require(UserSearchParent.SocialCommon).Enums.SocialPersonalizationSurfaceKeys

local UserSearchHeaderBar = require(UserSearch.Components.UserSearchHeaderBar)

local Analytics = require(UserSearch.Analytics)

local FFlagUserSearchResultsHeaderEnabled = require(UserSearchParent.SharedFlags).FFlagUserSearchResultsHeaderEnabled
local EventNames = Analytics.EventNames
local useUserSearchAnalytics = Analytics.useUserSearchAnalytics

local Friends_AddFriends_Search = SocialPersonalizationSurfaceKeys.Friends_AddFriends_Search

local function UserSearchScreen(tbl1)
    local renderUserSearchResults = tbl1.renderUserSearchResults

    local var1 = useNavigation()

    local var2 = useStyle()
    local tokens = var2.Tokens

    local searchKeyword = var1.getParam("searchKeyword")
    local param2 = var1.getParam("shouldShowUserSearchLandingPage")
    local param3 = var1.getParam("entryPoint")
    local var3 = if FFlagUserSearchResultsHeaderEnabled then useLocalization({ resultsHeaderTitle = "Feature.PlayerSearchResults.Heading.SearchResults" }) else nil
    local resultsHeaderTitle = if FFlagUserSearchResultsHeaderEnabled then var3.resultsHeaderTitle else nil
    local var4 = if FFlagUserSearchResultsHeaderEnabled then var1.getParam("personalizationSettingsSurfaceKey") or Friends_AddFriends_Search else nil
    local var5 = React.useRef(HttpService:GenerateGUID(false))
    local var6 = useUserSearchAnalytics({ currentPage = param3, userSearchSessionId = var5.current })

    React.useEffect(function()
        if param2 then
            var6.fireAnalyticsEvent(EventNames.UserSearchBarOpen)
        end
    end, {})

    local useCallback = React.useCallback

    local function func1(arg1)
        var1.replace(AppPage.UserSearch, {
            searchKeyword = arg1,
            entryPoint = param3,
            personalizationSettingsSurfaceKey = if FFlagUserSearchResultsHeaderEnabled then var4 else nil
        })

        var6.fireAnalyticsEvent(EventNames.UserSearchBarSubmit, { kwd = arg1 })
    end

    local var7 = if FFlagUserSearchResultsHeaderEnabled then var4 else nil
    local onSubmitSearch = useCallback(func1, { param3, var7 })

    local onBackClick = React.useCallback(function()
        var1.pop()

        var6.fireAnalyticsEvent(EventNames.UserSearchBarCancel)
    end, {})

    local useMemo = React.useMemo
    local function func2()
        return renderUserSearchResults({
            searchKeyword = searchKeyword,
            shouldShowUserSearchLandingPage = param2,
            searchUuid = var5.current,
            resultsHeaderTitle = if FFlagUserSearchResultsHeaderEnabled then resultsHeaderTitle else nil,
            personalizationSettingsSurfaceKey = if FFlagUserSearchResultsHeaderEnabled then var4 else nil
        })
    end

    local var10 = if FFlagUserSearchResultsHeaderEnabled then resultsHeaderTitle else nil
    local var11 = if FFlagUserSearchResultsHeaderEnabled then var4 else nil
    local userSearchPage = useMemo(func2, { searchKeyword, param2, var5, var10, var11 })

    return React.createElement(FullscreenPageWithSafeArea, {
        includeStatusBar = true,
        BackgroundColor3 = var2.Theme.BackgroundDefault.Color,
        BackgroundTransparency = var2.Theme.BackgroundDefault.Transparency,
        buttonRef = tbl1.containerRef
    }, {
        UserSearchHeaderBar = React.createElement(UserSearchHeaderBar, {
            searchKeyword = searchKeyword,
            focusOnSearchInput = param2,
            onSubmitSearch = onSubmitSearch,
            onBackClick = onBackClick,
            headerHeight = tokens.Size.Size_1200
        }),
        PageContent = React.createElement("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 0, 0, tokens.Size.Size_1200),
            Size = UDim2.new(1, 0, 1, -tokens.Size.Size_1200)
        }, { UserSearchPage = userSearchPage })
    })
end

return UserSearchScreen
