-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T19:42:13Z
-- Luau bytecode version: 14 | Luau type version: 3
local FFlagEditProfileImageR15UpgradePrompt = require(script.Parent.FFlagEditProfileImageR15UpgradePrompt)
local FFlagEditProfileImageV2ConsoleEnabled = require(script.Parent.FFlagEditProfileImageV2ConsoleEnabled)

local bool1 = game:DefineFastFlag("EditProfileImageV2Enabled7", false)

local engineFeature = game:GetEngineFeature("AvatarEditorServiceApplyProfileConfigurationEnabled")
    and game:GetEngineFeature("ThumbnailCustomizationsInProfileConfigurationEnabled")

return (bool1 or FFlagEditProfileImageV2ConsoleEnabled) and engineFeature and FFlagEditProfileImageR15UpgradePrompt
