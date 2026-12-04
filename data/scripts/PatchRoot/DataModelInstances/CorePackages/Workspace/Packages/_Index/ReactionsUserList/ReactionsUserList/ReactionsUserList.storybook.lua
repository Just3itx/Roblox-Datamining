-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:32:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ReactionsUserList = script:FindFirstAncestor("ReactionsUserList")
local ReactionsUserListParent = ReactionsUserList.Parent

local Foundation = require(ReactionsUserListParent.Foundation)
local React = require(ReactionsUserListParent.React)
local Localization = require(ReactionsUserListParent.Dev.Localization)
local ReactRoblox = require(ReactionsUserListParent.Dev.ReactRoblox)
local RoactNavigation = require(ReactionsUserListParent.Dev.RoactNavigation)
local RoactRodux = require(ReactionsUserListParent.Dev.RoactRodux)
local RobloxAppLocales = require(ReactionsUserListParent.Dev.RobloxAppLocales)
local Rodux = require(ReactionsUserListParent.Dev.Rodux)

local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local FoundationProvider = Foundation.FoundationProvider
local LocalizationProvider = Localization.LocalizationProvider
local useStyleSheet = Foundation.Hooks.useStyleSheet

local function StyleLinkPortal(tbl1)
    local styleSheet = useStyleSheet()
    return ReactRoblox.createPortal(React.createElement("StyleLink", { StyleSheet = styleSheet }), tbl1.overlay)
end

local function createStore()
    return Rodux.Store.new(function<T>(arg1: T): T
        return arg1
    end, {
        ScreenSize = Vector2.new(600, 600),
        TopBar = { topBarHeight = 0 },
        GlobalGuiInset = { left = 0, top = 0, right = 0, bottom = 0 }
    }, { Rodux.thunkMiddleware })
end

local value = {
    state = { routeName = "appPage" },
    isFocused = function(): boolean
        return true
    end,
    addListener = function()
        return {
            remove = function() end
        }
    end,
    getParam = function<T>(_, arg1: T): T
        return arg1
    end,
    navigate = function() end
}

local localization = RobloxAppLocales.Localization.new("en-us")

return {
    name = ReactionsUserList.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(arg1)
        return function(arg2)
            local var1 = React.useRef(nil)
            if var1.current == nil then
                local foundationOverlay = Instance.new("Frame")
                foundationOverlay.Name = "FoundationOverlay"
                foundationOverlay.Size = UDim2.fromScale(1, 1)
                foundationOverlay.BackgroundTransparency = 1
                foundationOverlay.ZIndex = 1000
                var1.current = foundationOverlay
            end
            local current = var1.current
            if current.Parent ~= arg2.focus then
                current.Parent = arg2.focus
            end

            React.useEffect(function()
                return function()
                    current:Destroy()
                end
            end, { current })

            return React.createElement(FoundationProvider, {
                colorMode = ColorMode[arg2.theme] or ColorMode.Dark,
                device = Device[arg2.platform] or Device.Desktop,
                overlayGui = current
            }, {
                StyleLink = React.createElement(StyleLinkPortal, { overlay = current }),
                Localization = React.createElement(LocalizationProvider, {
                    localization = localization
                }, {
                    Store = React.createElement(RoactRodux.StoreProvider, {
                        store = createStore()
                    }, {
                        Navigation = React.createElement(RoactNavigation.Provider, { value = value }, { Story = React.createElement(arg1, arg2) })
                    })
                })
            })
        end
    end,
    storyRoots = { ReactionsUserList }
}
