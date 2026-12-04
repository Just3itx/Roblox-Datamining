-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:41:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(BuildExperienceParent.Foundation)
local React = require(BuildExperienceParent.React)

local Dialog = Foundation.Dialog
local Icon = Foundation.Icon
local FoundationText = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local IconName = Foundation.Enums.IconName

local function FundedErrorDialogView(tbl1)
    local var1 = useTokens()

    local tbl2 = {
        LayoutOrder = 3,
        actions = {{
            text = tbl1.retryText,
            variant = ButtonVariant.Emphasis,
            isLoading = tbl1.isRetryPending,
            onActivated = tbl1.onRetry,
            ref = tbl1.retryRef
        }}
    }

    return React.createElement(Dialog.Root, {
        ref = tbl1.dialogRef,
        disablePortal = false,
        hasBackdrop = true,
        size = DialogSize.Medium,
        onClose = if tbl1.isRetryPending then nil else tbl1.onDismiss,
        testId = "two-options-ad-campaign-funded-error-dialog"
    }, {
        Title = React.createElement(Dialog.Title, { LayoutOrder = 1, text = tbl1.title }),
        Content = React.createElement(Dialog.Content, { LayoutOrder = 2 }, {
            Body = React.createElement(View, {
                tag = "col align-x-center gap-medium size-full-0 auto-y"
            }, {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = IconName.TriangleExclamation,
                        size = var1.Size.Size_1200,
                        tag = "content-emphasis"
                    }
                ),
                Description = React.createElement(FoundationText, {
                    LayoutOrder = 2,
                    Text = tbl1.description,
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default"
                })
            })
        }),
        Actions = React.createElement(Dialog.Actions, tbl2)
    })
end

return FundedErrorDialogView
