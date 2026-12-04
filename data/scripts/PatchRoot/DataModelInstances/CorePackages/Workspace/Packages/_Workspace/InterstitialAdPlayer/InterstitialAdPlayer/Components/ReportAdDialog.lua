-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:32:00Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InterstitialAdPlayerParent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local Foundation = require(InterstitialAdPlayerParent.Foundation)
local Localization = require(InterstitialAdPlayerParent.Localization)
local React = require(InterstitialAdPlayerParent.React)
local DefaultTwoStepReportFlow = require(InterstitialAdPlayerParent.GenericAbuseReporting.DefaultTwoStepReportFlow)
local UIBlox = require(InterstitialAdPlayerParent.UIBlox)

local Button = Foundation.Button
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local ColorMode = Foundation.Enums.ColorMode
local InputSize = Foundation.Enums.InputSize
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local useLocalization = Localization.Hooks.useLocalization

local reportCategories = {{
    localizationKey = "CoreScripts.Ads.Label.InappropriateAd",
    value = "ABUSE_CATEGORY_INAPPROPRIATE_AD"
}}

local function ReportAdDialog(tbl2)
    local var1 = useLocalization({ IllegalContent = "CoreScripts.Ads.Label.IllegalContentReportingLink" })
    local illegalContentReportingUrl = tbl2.illegalContentReportingUrl
    local var2 = React.useCallback(function()
        if illegalContentReportingUrl == nil then
            return nil
        end
        local var2 = illegalContentReportingUrl
        return React.createElement(View, {
            tag = "col size-full-0 auto-y margin-x-medium padding-top-medium"
        }, {
            IllegalContent = React.createElement(Button, {
                text = var1.IllegalContent,
                variant = ButtonVariant.Link,
                size = InputSize.Small,
                onActivated = function()
                    tbl2.onOpenExternally(var2)
                end
            })
        })
    end, { var1.IllegalContent, illegalContentReportingUrl, tbl2.onOpenExternally })

    local createElement = React.createElement
    local var3 = AppStyleProvider
    local tbl3 = {
        style = {
            themeName = ColorMode.Dark
        }
    }
    local tbl4 = { Flow = 0 }
    local createElement2 = React.createElement
    local var4 = DefaultTwoStepReportFlow
    local tbl5 = {
        analyticsContext = "Ad",
        onCloseProps = {
            hasPreviousSteps = false,
            onAbandon = tbl2.onClose
        },
        onSubmitProps = {
            hasNextSteps = false,
            onSubmit = tbl2.reportAbuse
        },
        onComplete = tbl2.onClose,
        reportCategories = reportCategories,
        reportCategoryDefaultKey = reportCategories[1].value,
        isReportCategoryReadonly = true,
        localizationKeys = {
            formTitle = "CoreScripts.Ads.Label.ReportAd",
            completeTitle = "Feature.ReportAbuse.Title.SelectInSceneThankYou",
            completeDescription = "Feature.ReportAbuse.Label.SelectInSceneComplete"
        },
        footerContent = 0
    }

    if not illegalContentReportingUrl then
        var2 = nil
    end

    tbl5.footerContent = var2
    tbl4.Flow = createElement2(var4, tbl5)
    return createElement(var3, tbl3, tbl4)
end

return ReportAdDialog
