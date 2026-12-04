-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:33Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local Display = require(BuildExperienceParent.Display)
local Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)
local SharedFlags = require(BuildExperienceParent.SharedFlags)
local SignalsReact = require(BuildExperienceParent.SignalsReact)
local UIBlox = require(BuildExperienceParent.UIBlox)
local useLocalization = require(BuildExperienceParent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagEnableHomeRobloxLogo = SharedFlags.FFlagEnableHomeRobloxLogo
local FFlagAppThemeHalloween2026BuildBackground = require(BuildExperience.Flags.FFlagAppThemeHalloween2026BuildBackground)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local useThemeBackground = require(BuildExperienceParent.ThemeBackground).useThemeBackground

local HeaderBar = UIBlox.App.Bar.HeaderBar
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local View = Foundation.View

local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens

local FlyoutSidePanelIXP = require(BuildExperienceParent.SharedExperimentDefinition).FlyoutSidePanelIXP
local FlyoutLeftHeader = require(BuildExperienceParent.FlyoutSidePanel).Components.FlyoutLeftHeader
local SearchBarContainer = require(BuildExperience.Components.SearchBar.SearchBarContainer)
local useBuildPageHeaderSearch = require(script.Parent.useBuildPageHeaderSearch)
local GetSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore)
local _createSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

local num1 = game:DefineFastInt("BuildSearchBarWidth", 400)

local function renderFlyoutLeftHeader(titleText: string?)
    return React.createElement(FlyoutLeftHeader, {
        titleText = titleText,
        isRobloxLogoEnabled = false,
        isFlyoutEntrypointEnabled = if FFlagEnableHomeRobloxLogo then FlyoutSidePanelIXP.isFlyoutSidePanelEnabled() else nil,
        isAlternateEntryPointEnabled = FlyoutSidePanelIXP.isAlternateEntryPointEnabled()
    })
end

local function renderEmptyRight()
    return nil
end

local function HeaderSearch(tbl1)
    local xOffset = useScaledValue(num1)
    local size2200 = useTokens().Size.Size_2200
    local searchQueryStore = tbl1.searchQueryStore
    local var1 = searchQueryStore.useIsSearchActive()
    local query = SignalsReact.useSignalBinding(searchQueryStore.getDraftQuery)
    local var3 = useLocalization(
        {
            searchbarPlaceholder = "Feature.Build.Label.SearchGames",
            cancelText = "Feature.Build.Action.Cancel"
        }
    )

    if not FFlagBuildUpdatedSearchUXForGA then
        React.useEffect(function()
            return function()
                searchQueryStore.setIsSearchActive(false)
            end
        end, { searchQueryStore })
    end

    local createElement = React.createElement
    local var4 = View
    local tbl2 = {
        tag = "row align-y-center gap-small size-full",
        testId = "BuildPageHeader.CenterSearchContainer"
    }

    local tbl3 = {
        LeftSpacer = React.createElement(View, { LayoutOrder = 1, tag = "fill size-0-full" }),
        SearchBarContainer = React.createElement(
            View,
            {
                LayoutOrder = 2,
                Size = UDim2.new(0, xOffset, 1, 0),
                tag = "row align-y-center shrink"
            },
            {
                SearchBar = React.createElement(SearchBarContainer, {
                    clear = searchQueryStore.clear,
                    onDismiss = searchQueryStore.endSearch,
                    onFocusGained = searchQueryStore.beginSearch,
                    onFocusLost = searchQueryStore.endSearchIfEmpty,
                    placeholder = var3.searchbarPlaceholder,
                    query = query,
                    setQuery = searchQueryStore.setQuery
                })
            }
        ),
        RightContainer = React.createElement(View, {
            LayoutOrder = 3,
            tag = "row align-y-center fill size-0-full"
        }, {
            Cancel = if var1 then React.createElement(Button, {
                width = UDim.new(0, size2200),
                text = var3.cancelText,
                variant = ButtonVariant.Utility,
                size = InputSize.Medium,
                onActivated = searchQueryStore.endSearch,
                testId = "BuildPageHeader.SearchCancelButton"
            }) else nil
        })
    }
    return createElement(var4, tbl2, tbl3)
end

local function HeaderCenter(tbl1)
    local displayStore = Display.GetDisplayStore(false)
    if SignalsReact.useSignalState(displayStore.getDisplaySize) == Enum.DisplaySize.Small then
        return nil
    end

    return React.createElement(HeaderSearch, { searchQueryStore = tbl1.searchQueryStore or GetSearchQueryStore() })
end

local function CompactHeaderSearch(tbl1)
    local searchQueryStore = tbl1.searchQueryStore
    local query = SignalsReact.useSignalBinding(searchQueryStore.getDraftQuery)
    local var2 = useLocalization({ searchbarPlaceholder = LocalizationStrings.BUILD_SEARCH_PLACEHOLDER })

    return React.createElement(React.Fragment, nil, {
        Back = React.createElement(IconButton, {
            LayoutOrder = 1,
            icon = IconName.ChevronLargeLeft,
            isCircular = true,
            onActivated = searchQueryStore.endSearch,
            size = InputSize.Medium,
            testId = "BuildPageHeader.SearchBackButton",
            variant = ButtonVariant.Utility
        }),
        SearchBarContainer = React.createElement(View, { LayoutOrder = 2, tag = "fill auto-y" }, {
            SearchBar = React.createElement(SearchBarContainer, {
                clear = searchQueryStore.clear,
                onFocusGained = searchQueryStore.beginSearch,
                placeholder = var2.searchbarPlaceholder,
                query = query,
                setQuery = searchQueryStore.setQuery,
                shouldFocus = tbl1.shouldFocus
            })
        })
    })
end

local function BuildPageHeader(tbl1)
    local title = useLocalization({ title = LocalizationStrings.BUILD_HEADER_TITLE }).title
    local bool1 = if FFlagAppThemeHalloween2026BuildBackground then useThemeBackground() ~= nil else false
    local var1 = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled()
    local searchQueryStore = tbl1.searchQueryStore or GetSearchQueryStore()
    local displayStore = Display.GetDisplayStore(false)
    local isCompact = SignalsReact.useSignalState(displayStore.getDisplaySize) == Enum.DisplaySize.Small
    local bool3 = not isCompact
    local bool4 = isCompact and tbl1.onOpenSearch ~= nil

    local var2 = FFlagBuildUpdatedSearchUXForGA and isCompact
    local var3 = if FFlagBuildUpdatedSearchUXForGA then useBuildPageHeaderSearch({ searchQueryStore = searchQueryStore, isCompact = isCompact }) else nil

    local renderCenter = bool3 and function()
        return React.createElement(HeaderCenter, { searchQueryStore = searchQueryStore })
    end or nil

    local renderRight = bool4 and function()
        return React.createElement(
            View,
            {
                tag = "row align-y-center gap-medium auto-xy",
                testId = "BuildPageHeader.RightActions"
            },
            {
                Search = if bool4 then React.createElement(IconButton, {
                    LayoutOrder = 1,
                    icon = IconName.MagnifyingGlass,
                    isCircular = true,
                    onActivated = tbl1.onOpenSearch,
                    size = InputSize.Medium,
                    testId = "BuildPageHeader.SearchButton",
                    variant = ButtonVariant.Utility
                }) else nil
            }
        )
    end or renderEmptyRight

    local headerBar = React.createElement(HeaderBar, {
        barHeight = tbl1.height,
        isTitleCentered = false,
        paddingLeft = UDim.new(0, 0),
        paddingRight = UDim.new(0, 0),
        renderLeft = var1 and function()
            return renderFlyoutLeftHeader(title)
        end or nil,
        title = if var1 then nil else title,
        renderCenter = renderCenter,
        renderRight = renderRight,
        backgroundTransparency = if var2 or bool1 then 1 else nil
    })

    local createElement = React.createElement
    local var6 = View
    local tbl2 = {
        LayoutOrder = tbl1.LayoutOrder,
        ZIndex = 3,
        ref = if FFlagBuildUpdatedSearchUXForGA then var3.headerRef else nil,
        tag = FFlagBuildUpdatedSearchUXForGA
            and {
                ["size-full-0 auto-y"] = true,
                ["composition-content-header"] = not var2,
                ["bg-surface-0"] = var2 and not bool1
            }
            or "composition-content-header size-full-0 auto-y",
        Size = UDim2.new(1, 0, 0, tbl1.height),
        testId = "BuildPageHeader"
    }

    return createElement(
        var6,
        tbl2,
        var2
            and {
                DefaultBar = React.createElement(View, {
                    GroupTransparency = var3.fadeProgress,
                    Visible = var3.fadeProgress:map(function(num2: number): boolean
                        return num2 < 1
                    end),
                    tag = "composition-content-header size-full",
                    testId = "BuildPageHeader.DefaultBar"
                }, { HeaderBar = headerBar }),
                CompactSearch = React.createElement(View, {
                    GroupTransparency = var3.fadeProgress:map(function(num2: number): number
                        return 1 - num2
                    end),
                    Visible = if var3.isCompactSearchOpen then true else var3.fadeProgress:map(function(num2: number): boolean
                        return num2 > 0
                    end),
                    ZIndex = 2,
                    tag = "composition-content-header row align-y-center gap-small size-full",
                    testId = "BuildPageHeader.CompactSearchContainer"
                }, {
                    Content = React.createElement(
                        CompactHeaderSearch,
                        {
                            searchQueryStore = searchQueryStore,
                            shouldFocus = var3.isCompactSearchOpen and tbl1.isFocused
                        }
                    )
                })
            }
            or { HeaderBar = headerBar }
    )
end

return BuildPageHeader
