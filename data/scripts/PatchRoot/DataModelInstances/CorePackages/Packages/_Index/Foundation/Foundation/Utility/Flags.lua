-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:42:02Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local FoundationParent = script:FindFirstAncestor("Foundation").Parent
local SafeFlags = require(FoundationParent.SafeFlags)

local FoundationFixColorOnScrubbableNumberInput = SafeFlags.createGetFFlag("FoundationFixColorOnScrubbableNumberInput")()
local FoundationEducationalTooltipRefresh = SafeFlags.createGetFFlag("FoundationEducationalTooltipRefresh3")()

local FoundationEducationalTooltipMinMediaWidth = SafeFlags.createGetFFlag("FoundationEducationalTooltipMinMediaWidth3")()
local var4 = SafeFlags.createGetFFlag("FoundationSliderRebuild2")()
local FoundationSliderAutoSizeFix = var4 and SafeFlags.createGetFFlag("FoundationSliderAutoSizeFix")()
local FoundationSliderCapture = SafeFlags.createGetFFlag("FoundationSliderCapture")() or FoundationSliderAutoSizeFix
local FoundationSliderRebuild = FoundationSliderCapture and var4
local FoundationNumberInputScrubCallbackProps = SafeFlags.createGetFFlag("FoundationNumberInputScrubCallbackProps2")()

return {
    FoundationUsePath2DSpinner = SafeFlags.createGetFFlag("FoundationUsePath2DSpinner")(),
    FoundationGuiObjectInputSinkProperty = SafeFlags.createGetFFlag("FoundationGuiObjectInputSinkProperty")(),
    FoundationDisableTokenScaling = SafeFlags.createGetFFlag("FoundationDisableTokenScaling2")(),
    FoundationBaseMenuContentSizing = SafeFlags.createGetFFlag("FoundationBaseMenuContentSizing")(),
    FoundationViewMemoizationChanges = SafeFlags.createGetFFlag("FoundationViewMemoizationChanges")(),
    FoundationWidgetManagerSnapshotFlush = SafeFlags.createGetFFlag("FoundationWidgetManagerSnapshotFlush")(),
    FoundationSegmentedControlBeta = SafeFlags.createGetFFlag("FoundationSegmentedControlBeta")(),
    FoundationTooltipPressedOutside = SafeFlags.createGetFFlag("FoundationTooltipPressedOutside")(),
    FoundationListItemDecoupledInput = SafeFlags.createGetFFlag("FoundationListItemDecoupledInput")(),
    FoundationPopoverPluginAnchorRefresh = SafeFlags.createGetFFlag("FoundationPopoverPluginAnchorRefresh")(),
    FoundationPopoverClickOutsideInGuiShadow = SafeFlags.createGetFFlag("FoundationPopoverClickOutsideInGuiShadow")(),
    FoundationPopoverContentAnchorFix = SafeFlags.createGetFFlag("FoundationPopoverContentAnchorFix")(),
    FoundationPopoverRecomputeContentSize = SafeFlags.createGetFFlag("FoundationPopoverRecomputeContentSize")(),
    FoundationAnimatedHighlightSettling = SafeFlags.createGetFFlag("FoundationAnimatedHighlightSettling")(),
    FoundationNumberInputScrubCallbackProps = FoundationNumberInputScrubCallbackProps,
    FoundationPopoverPluginFocusable = SafeFlags.createGetFFlag("FoundationPopoverPluginFocusable")(),
    FoundationProviderStableEmptyTable = SafeFlags.createGetFFlag("FoundationProviderStableEmptyTable")(),
    FoundationPopoverClampMinBound = SafeFlags.createGetFFlag("FoundationPopoverClampMinBound")(),
    FoundationFixColorOnScrubbableNumberInput = FoundationFixColorOnScrubbableNumberInput,
    FoundationPluginShadowSize = SafeFlags.createGetFFlag("FoundationPluginShadowSize")(),
    FoundationNumberInputScrubbingUsesOffset = FoundationFixColorOnScrubbableNumberInput and SafeFlags.createGetFFlag("FoundationNumberInputScrubbingUsesOffset")(),
    FoundationEducationalTooltipMinMediaWidth = FoundationEducationalTooltipMinMediaWidth,
    FoundationFixChipAccessoryLayout = SafeFlags.createGetFFlag("FoundationFixChipAccessoryLayout")(),
    FoundationRemoveDeprecatedSemanticTokens = SafeFlags.createGetFFlag("FoundationRemoveDeprecatedSemanticTokens")(),
    FoundationBottomSheetOverlayShadow = SafeFlags.createGetFFlag("FoundationBottomSheetOverlayShadow")(),
    FoundationPopoverOverlayShadow = SafeFlags.createGetFFlag("FoundationPopoverOverlayShadow")(),
    FoundationFixTabsFitGap = SafeFlags.createGetFFlag("FoundationFixTabsFitGap")(),
    FoundationSliderRebuild = FoundationSliderRebuild,
    FoundationAlertUseLink = SafeFlags.createGetFFlag("FoundationAlertUseLink")(),
    FoundationBadgeBetaUpdate = SafeFlags.createGetFFlag("FoundationBadgeBetaUpdate4")(),
    FoundationBadgeOverMediaAdaptive = SafeFlags.createGetFFlag("FoundationBadgeOverMediaAdaptive")(),
    FoundationBaseMenuAccessorySizing = SafeFlags.createGetFFlag("FoundationBaseMenuAccessorySizing")(),
    FoundationBottomSheetInternalBackdrop = SafeFlags.createGetFFlag("FoundationBottomSheetInternalBackdrop")(),
    FoundationCenterSheetInternalBackdrop = SafeFlags.createGetFFlag("FoundationCenterSheetInternalBackdrop")(),
    FoundationDevOnlyPropAsserts = SafeFlags.createGetFFlag("FoundationDevOnlyPropAsserts")(),
    FoundationDialogInternalBackdrop = SafeFlags.createGetFFlag("FoundationDialogInternalBackdrop")(),
    FoundationEducationalTooltipBodyOnlyContentLayout = FoundationEducationalTooltipRefresh
        and FoundationEducationalTooltipMinMediaWidth
        and SafeFlags.createGetFFlag("FoundationEducationalTooltipBodyOnlyContentLayout")(),
    FoundationEducationalTooltipRefresh = FoundationEducationalTooltipRefresh,
    FoundationSideSheetInternalBackdrop = SafeFlags.createGetFFlag("FoundationSideSheetInternalBackdrop")(),
    FoundationTabsStableOnActivated = SafeFlags.createGetFFlag("FoundationTabsStableOnActivated")(),
    FoundationInternalNoticeUseLink = SafeFlags.createGetFFlag("FoundationInternalNoticeUseLink")(),
    FoundationLightweightGuiControlState = SafeFlags.createGetFFlag("FoundationLightweightGuiControlState")(),
    FoundationNumberInputScrubEndedAlone = FoundationNumberInputScrubCallbackProps and SafeFlags.createGetFFlag("FoundationNumberInputScrubEndedAlone")(),
    FoundationSideSheetInternalDrawer = SafeFlags.createGetFFlag("FoundationSideSheetInternalDrawer")(),
    FoundationTabsAccessory = SafeFlags.createGetFFlag("FoundationTabsAccessory")(),
    FoundationBottomSheetClearsActionsHeight = SafeFlags.createGetFFlag("FoundationBottomSheetClearsActionsHeight")(),
    FoundationBottomSheetKeepsSnapPoint = SafeFlags.createGetFFlag("FoundationBottomSheetKeepsSnapPoint")(),
    FoundationFloatingElevationLayer = SafeFlags.createGetFFlag("FoundationFloatingElevationLayer")(),
    FoundationHeaderBarSlotSizing = SafeFlags.createGetFFlag("FoundationHeaderBarSlotSizing")(),
    FoundationMetadataTruncateFallback = SafeFlags.createGetFFlag("FoundationMetadataTruncateFallback")(),
    FoundationPopoverPluginPoolReclaim = SafeFlags.createGetFFlag("FoundationPopoverPluginPoolReclaim")(),
    FoundationScreenRegionProvider = SafeFlags.createGetFFlag("FoundationScreenRegionProvider")(),
    FoundationSharedViewportBreakpoint = SafeFlags.createGetFFlag("FoundationSharedViewportBreakpoint")(),
    FoundationColorPickerSliderRebuild = SafeFlags.createGetFFlag("FoundationColorPickerSliderRebuild")(),
    FoundationPopoverClampOffscreenAnchor = SafeFlags.createGetFFlag("FoundationPopoverClampOffscreenAnchor")(),
    FoundationSliderSharedPieces = FoundationSliderRebuild and SafeFlags.createGetFFlag("FoundationSliderSharedPieces")(),
    FoundationNumberInputBetterFormatting = SafeFlags.createGetFFlag("FoundationNumberInputBetterFormatting")(),
    FoundationPopoverPluginSettleRenders = SafeFlags.createGetFFlag("FoundationPopoverPluginSettleRenders")(),
    FoundationScrimLayerPixelSnap = SafeFlags.createGetFFlag("FoundationScrimLayerPixelSnap")(),
    FoundationCenterSheetOverlayShadow = SafeFlags.createGetFFlag("FoundationCenterSheetOverlayShadow2")(),
    FoundationDialogOverlayShadow = SafeFlags.createGetFFlag("FoundationDialogOverlayShadow2")(),
    FoundationInputSliderTypedValueSteps = SafeFlags.createGetFFlag("FoundationInputSliderTypedValueSteps")(),
    FoundationShareTokenSets = SafeFlags.createGetFFlag("FoundationShareTokenSets")(),
    FoundationSliderAutoSizeFix = FoundationSliderAutoSizeFix,
    FoundationSliderCapture = FoundationSliderCapture
}
