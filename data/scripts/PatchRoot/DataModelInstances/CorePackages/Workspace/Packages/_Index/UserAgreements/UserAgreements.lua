-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:51:32Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local useUserAgreements = require(script.useUserAgreements)
local FetchUpdatedUserAgreements = require(script.FetchUpdatedUserAgreements)
local FetchSignupUserAgreements = require(script.FetchSignupUserAgreements)
local UserAgreementsCounterNames = require(script.UserAgreementsCounterNames)
local UserAgreementErrorCodes = require(script.UserAgreementErrorCodes)
local UserAgreementUtils = require(script.UserAgreementUtils)
local UserAgreementsList = require(script.Components.UserAgreementsList)

return {
    ["jest.config"] = script["jest.config"],
    useUserAgreements = useUserAgreements,
    FetchUpdatedUserAgreements = FetchUpdatedUserAgreements,
    FetchSignupUserAgreements = FetchSignupUserAgreements,
    UserAgreementsCounterNames = UserAgreementsCounterNames,
    UserAgreementErrorCodes = UserAgreementErrorCodes,
    UserAgreementUtils = UserAgreementUtils,
    UserAgreementsList = UserAgreementsList
}
