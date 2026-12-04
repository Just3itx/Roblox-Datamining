-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:22:02Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local _Types = require(script.Common.Types)

local module = {}
function module.useVpcLauncher()
    return require(script.useVpcLauncher)()
end
module.AccountSettingsUpsell = require(script.Components.Upsells.AccountSettingsUpsell)
module.VPCUpsellContainer = require(script.Components.Upsells.ParentalRequest.VPCUpsellContainer)
module.VPCPrologue = require(script.Components.Prologues.VPCPrologue)
module.WizardContainer = require(script.Components.WizardContainer)
module.FAEUpsellContainer = require(script.Components.Upsells.FacialAgeEstimation.FAEUpsellContainer)
module.OpenAmpWizardContainer = require(script.Common.OpenAmpWizardContainer)
module.AmpWizardLaunchReceiver = require(script.Components.AmpWizardLaunchReceiver)
module.AmpEnums = require(script.Common.Enums)
module.AmpApiProvider = require(script.Common.AmpApiProvider)
module.IDVUpsellContainer = require(script.Components.Upsells.IdentityVerification.IDVUpsellContainer)
module.GetFFlagEnableAmpEmailUpsellSupport = require(script.Flags.GetFFlagEnableAmpEmailUpsellSupport)
module.GetFFlagEnableAmpIDVUpsellSupport = require(script.Flags.GetFFlagEnableAmpIDVUpsellSupport)
module.GetFFlagEnableAmpSubscriptionUpsell = require(script.Flags.GetFFlagEnableAmpSubscriptionUpsell)
module.InExpAmpWizardController = require(script.Components.InExpAmpWizardController)
module.GetFFlagEnableAmpVPCPrologue = require(script.Flags.GetFFlagEnableAmpVPCPrologue)
module.GetFFlagEnableReusableVPCPrologue = require(script.Flags.GetFFlagEnableReusableVPCPrologue)
module.GetFFlagEnableAmpWizardVPCNavigationFix = require(script.Flags.GetFFlagEnableAmpWizardVPCNavigationFix)
module.AmpWizardUserMismatchModal = require(script.Components.AmpWizardUserMismatchModal)
module["jest.config"] = script["jest.config"]
return module
