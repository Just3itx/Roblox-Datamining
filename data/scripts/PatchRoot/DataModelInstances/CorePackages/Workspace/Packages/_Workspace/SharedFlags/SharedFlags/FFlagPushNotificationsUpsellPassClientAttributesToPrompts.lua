-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T19:51:34Z
-- Luau bytecode version: 14 | Luau type version: 3
local GetFFlagEnablePushNotificationsUpsellModal = require(script.Parent.GetFFlagEnablePushNotificationsUpsellModal)

return game:DefineFastFlag("PushNotificationsUpsellPassClientAttributesToPrompts", false)
    and GetFFlagEnablePushNotificationsUpsellModal()
