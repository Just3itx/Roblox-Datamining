-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:51:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local scriptParentParent = script.Parent.Parent
local Logging = require(scriptParentParent.AppCommonLib).Logging

local agreementTypes = {
    TermsOfService = true,
    PrivacyPolicy = true,
    RiderTerms = true,
    ChildrenPrivacyPolicy = true,
    LuobuThirdPartyDataUse = true,
    TransferPersonalInformationPolicy = true,
    OptionalPersonalInformationPolicy = true,
    ThirdPartyPersonalInformationPolicy = true,
    PersonalInformationPolicy = true,
    StudioTermsForVNGSKU = true
}

setmetatable(agreementTypes, {
    __index = function(_, type): boolean
        Logging.warn(string.format("Unknown User Agreement Type: %s", tostring(type)))
        return false
    end
})

local module = { agreementTypes = agreementTypes }

function module.CheckAgreementTypeExists(arg1)
    return agreementTypes[arg1]
end

return module
