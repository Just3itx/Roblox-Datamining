-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:31:16Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GameInvite = script:FindFirstAncestor("GameInvite")
local Context = GameInvite.Context
local GameInviteParent = GameInvite.Parent

local React = require(GameInviteParent.React)
local UIBlox = require(GameInviteParent.UIBlox)
local SharedFlags = require(GameInviteParent.SharedFlags)
local FFlagGameInviteModalUnlockMouse = SharedFlags.FFlagGameInviteModalUnlockMouse
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local GameInviteModalLayoutContext = require(Context.GameInviteModalLayoutContext)
local GameInviteModalManager = require(GameInvite.GameInviteModalManager)
local useInviteFriendsAreaBesideSideSheet = require(GameInvite.utils.useInviteFriendsAreaBesideSideSheet)

local useStyle = UIBlox.Core.Style.useStyle
local ImageSet = UIBlox.Core.ImageSet
local Images = UIBlox.App.ImageSet.Images

local rect = Rect.new(8, 8, 9, 9)

return function(tbl1)
    local var1 = useStyle()
    local theme = var1.Theme

    local var2 = React.useContext(GameInviteModalLayoutContext)
    local isFullWidth = var2.isFullWidth
    local isFullHeight = var2.isFullHeight
    local modalSize = var2.modalSize
    local var3 = if FFlagKeepSideSheetOpenBesideMenu then useInviteFriendsAreaBesideSideSheet() else nil

    if var3 and not tbl1.isSpatialPanel then
        return React.createElement(ImageSet.ImageSetButton, {
            Name = "GameInviteBesideSideSheet",
            Selectable = false,
            Size = UDim2.fromOffset(var3.size.X, var3.size.Y),
            Position = UDim2.fromOffset(var3.position.X, var3.position.Y),
            AnchorPoint = Vector2.zero,
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            Active = false,
            Modal = false,
            ZIndex = 0
        }, {
            GameInviteModalContainer = React.createElement(ImageSet.ImageSetButton, {
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.zero,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Image = Images["component_assets/circle_17"],
                ImageColor3 = theme.BackgroundDefault.Color,
                ImageTransparency = theme.BackgroundDefault.Transparency,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = rect,
                AutoButtonColor = false,
                ClipsDescendants = true,
                Selectable = false
            }, tbl1.children)
        })
    end

    local var4, var5, str1

    if isFullWidth or isFullHeight then
        var4 = Vector2.new(0.5, 1)

        var5 = UDim2.new(0.5, 0, 1, 0)
        str1 = "component_assets/bullet_17"
    else
        var4 = Vector2.new(0.5, 0.5)

        var5 = UDim2.new(0.5, 0, 0.5, 0)
        str1 = "component_assets/circle_17"
    end

    local createElement = React.createElement
    local imageSetButton = ImageSet.ImageSetButton
    local tbl2 = {
        Selectable = false,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = var1.Theme.Overlay.Color,
        Transparency = var1.Theme.Overlay.Transparency,
        AutoButtonColor = false,
        Modal = if FFlagGameInviteModalUnlockMouse then true else nil,
        ZIndex = 0
    }

    tbl2[React.Event.Activated] = function()
        GameInviteModalManager:closeModal()
    end

    return createElement(imageSetButton, tbl2, {
        GameInviteModalContainer = React.createElement(ImageSet.ImageSetButton, {
            Position = var5,
            Size = modalSize,
            AnchorPoint = var4,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = Images[str1],
            ImageColor3 = theme.BackgroundDefault.Color,
            ImageTransparency = theme.BackgroundDefault.Transparency,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = rect,
            AutoButtonColor = false,
            ClipsDescendants = true,
            Selectable = false
        }, tbl1.children)
    })
end
