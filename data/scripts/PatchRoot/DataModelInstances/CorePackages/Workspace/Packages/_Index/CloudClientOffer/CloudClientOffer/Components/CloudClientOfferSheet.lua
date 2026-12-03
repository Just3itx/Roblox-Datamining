-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:01:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local CloudClientOfferParent = CloudClientOffer.Parent

local Foundation = require(CloudClientOfferParent.Foundation)
local React = require(CloudClientOfferParent.React)
local useLocalization = require(CloudClientOfferParent.Localization).Hooks.useLocalization

local CloudClientOfferSheetText = require(CloudClientOffer.Components.CloudClientOfferSheetText)
local _createCloudClientOffer = require(CloudClientOffer.createCloudClientOffer)

local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local Sheet = Foundation.Sheet
local FoundationText = Foundation.Text
local View = Foundation.View

local function CloudClientOfferSheet(tbl1)
    local var1 = CloudClientOfferSheetText[tbl1.offerKind]
    local tbl2 = {
        title = var1.title,
        body = var1.body,
        accept = var1.accept,
        decline = var1.decline
    }
    for value, value2 in var1.features do
        tbl2[`feature{value}`] = value2
    end
    local var2 = useLocalization(tbl2)

    local var3 = React.useRef(tbl1.onUnmount)
    var3.current = tbl1.onUnmount
    React.useEffect(function()
        return function()
            local current = var3.current
            if current ~= nil then
                current()
            end
        end
    end, {})

    local tbl3 = {
        Body = React.createElement(FoundationText, {
            LayoutOrder = 1,
            Text = var2.body,
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default"
        })
    }

    for value in var1.features do
        local str1 = `Feature{value}`
        tbl3[str1] = React.createElement(FoundationText, {
            LayoutOrder = 1 + value,
            Text = var2[`feature{value}`],
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis"
        })
    end

    return React.createElement(
        Sheet.Root,
        {
            preferCenterSheet = true,
            onClose = tbl1.onDismiss,
            testId = "cloud-client-offer-sheet"
        },
        {
            Header = React.createElement(Sheet.Header, { hasCloseAffordance = true }, {
                Title = React.createElement(
                    FoundationText,
                    {
                        Text = var2.title,
                        tag = "auto-xy text-heading-medium text-align-x-left content-emphasis"
                    }
                )
            }),
            Content = React.createElement(
                Sheet.Content,
                nil,
                {
                    Layout = React.createElement(View, { tag = "col gap-medium size-full-0 auto-y" }, tbl3)
                }
            ),
            Actions = React.createElement(Sheet.Actions, nil, {
                Layout = React.createElement(View, { tag = "col gap-small size-full-0 auto-y" }, {
                    Accept = React.createElement(Button, {
                        LayoutOrder = 1,
                        text = var2.accept,
                        variant = ButtonVariant.Emphasis,
                        width = UDim.new(1, 0),
                        onActivated = tbl1.onAccept,
                        testId = "cloud-client-offer-sheet-try-now"
                    }),
                    Decline = React.createElement(Button, {
                        LayoutOrder = 2,
                        text = var2.decline,
                        variant = ButtonVariant.Utility,
                        width = UDim.new(1, 0),
                        onActivated = tbl1.onDecline,
                        testId = "cloud-client-offer-sheet-join-without"
                    })
                })
            })
        }
    )
end

return CloudClientOfferSheet
