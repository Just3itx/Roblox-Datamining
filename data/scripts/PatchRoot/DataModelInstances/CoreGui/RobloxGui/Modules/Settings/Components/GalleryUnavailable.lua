-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:11:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local View = Foundation.View
local FoundationText = Foundation.Text
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local useTokens = Foundation.Hooks.useTokens
local getCloudClientService = require(CorePackages.Workspace.Packages.InExperienceCloudPlay).getCloudClientService

local FFlagLuaAppCloudClientRobloxRealityNameParam = require(CorePackages.Workspace.Packages.InExperienceCloudPlay.FFlagLuaAppCloudClientRobloxRealityNameParam)

local FStringLuaAppCloudClientRobloxRealityName = require(CorePackages.Workspace.Packages.InExperienceCloudPlay.FStringLuaAppCloudClientRobloxRealityName)

local tbl1 = {
    title = "Feature.CloudClient.Heading.GalleryUnavailableCloudPlay",
    body = "Feature.CloudClient.Description.GalleryUnavailableCloudPlay"
}

local var1 = FFlagLuaAppCloudClientRobloxRealityNameParam
    and {
        title = {
            "Feature.CloudClient.Heading.GalleryUnavailableRobloxRealityV2",
            productName = FStringLuaAppCloudClientRobloxRealityName
        },
        body = {
            "Feature.CloudClient.Description.GalleryUnavailableRobloxRealityV2",
            productName = FStringLuaAppCloudClientRobloxRealityName
        }
    }
    or {
        title = "Feature.CloudClient.Heading.GalleryUnavailableRobloxReality",
        body = "Feature.CloudClient.Description.GalleryUnavailableRobloxReality"
    }

local function GalleryUnavailable()
    local var2 = useTokens()
    local cloudClientService = getCloudClientService()
    local var3 = if cloudClientService and cloudClientService.IsRobloxRealityEnvironment then var1 else tbl1
    local var4 = useLocalization({ title = var3.title, body = var3.body })

    return React.createElement(View, {
        tag = "col align-x-center align-y-center size-full",
        padding = {
            bottom = UDim.new(0, var2.Margin.Large)
        },
        testId = "gallery-unavailable"
    }, {
        IconFrame = React.createElement(
            View,
            { tag = "col align-x-center align-y-center size-2400-2400", LayoutOrder = 1 },
            {
                Icon = React.createElement(Icon, { name = IconName.TriangleExclamation, size = var2.Size.Size_1800 })
            }
        ),
        Message = React.createElement(View, {
            tag = "col gap-xsmall size-full-0 auto-y",
            LayoutOrder = 2
        }, {
            Title = React.createElement(FoundationText, {
                tag = "size-full-0 auto-y text-label-large text-wrap content-emphasis",
                Text = var4.title,
                testId = "gallery-unavailable-title",
                LayoutOrder = 1
            }),
            Body = React.createElement(FoundationText, {
                tag = "size-full-0 auto-y text-body-medium text-wrap content-default",
                Text = var4.body,
                testId = "gallery-unavailable-body",
                LayoutOrder = 2
            })
        })
    })
end

return GalleryUnavailable
