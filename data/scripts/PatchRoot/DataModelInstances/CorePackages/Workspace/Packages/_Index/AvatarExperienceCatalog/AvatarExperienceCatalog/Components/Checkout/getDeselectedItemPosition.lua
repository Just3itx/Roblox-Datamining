-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:41:32Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceCatalogParent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent

local UnifiedEventLogConstants = require(AvatarExperienceCatalogParent.AvatarExperienceAnalytics).UnifiedEventLogConstants

local function numberAttribute(tbl1, str1: string): number? -- Luacid: Inlined by compiler; 6 call sites recovered
    local var1 = tbl1[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. str1]
    return if type(var1) == "number" then var1 else nil
end

local function getDeselectedItemPosition(tbl1, str1: string, arg1)
    local attributePrefix = UnifiedEventLogConstants.ATTRIBUTE_PREFIX
    local var1 = attributePrefix .. UnifiedEventLogConstants.FIELD_ITEM_ID
    local var2 = attributePrefix .. UnifiedEventLogConstants.FIELD_ITEM_TYPE
    for _, value in tbl1 do
        if tostring(value[var1]) ~= tostring(str1) or tostring(value[var2]) ~= tostring(arg1) then
            continue
        end
        return {
            gridPositionRow = numberAttribute(value, UnifiedEventLogConstants.FIELD_GRID_POSITION_ROW),
            gridPositionColumn = numberAttribute(value, UnifiedEventLogConstants.FIELD_GRID_POSITION_COLUMN),
            elementSizeHeight = numberAttribute(value, UnifiedEventLogConstants.FIELD_ELEMENT_SIZE_HEIGHT),
            elementSizeWidth = numberAttribute(value, UnifiedEventLogConstants.FIELD_ELEMENT_SIZE_WIDTH),
            screenSizeHeight = numberAttribute(value, UnifiedEventLogConstants.FIELD_SCREEN_SIZE_HEIGHT),
            screenSizeWidth = numberAttribute(value, UnifiedEventLogConstants.FIELD_SCREEN_SIZE_WIDTH)
        }
    end

    return {}
end

return getDeselectedItemPosition
