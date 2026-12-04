-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:11:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local AvatarExperienceCommonParent = AvatarExperienceCommon.Parent
local _Signals = require(AvatarExperienceCommonParent.Signals)
local createSessionScopedSignal = require(AvatarExperienceCommonParent.SignalsUtils).createSessionScopedSignal
local tutils = require(AvatarExperienceCommonParent.tutils)
local _CharacterHistoryStateChangeButtonActivated = require(AvatarExperienceCommon.State.CharacterHistoryStateChangeButtonActivated)

local function createAppearanceSnapshotStore()
    local getSnapshot, var2 = createSessionScopedSignal(nil)
    return {
        getSnapshot = getSnapshot,
        captureSnapshot = function(arg1)
            var2(tutils.deepCopy(arg1))
        end,
        reset = function()
            var2(nil)
        end
    }
end

return createAppearanceSnapshotStore
