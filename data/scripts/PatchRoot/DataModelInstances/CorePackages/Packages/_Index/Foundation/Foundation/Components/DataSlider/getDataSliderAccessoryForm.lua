-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:21:39Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function getTrackWidth(tbl1, bool1: boolean)
    if not tbl1.isSides then
        return tbl1.width
    end

    local width = tbl1.width
    for _, value in tbl1.accessories do
        local var1 = if value.hasIcon and (bool1 or not value.hasText) then tbl1.iconWidth else value.textWidth

        if var1 == nil then
            return nil
        end
        width -= var1 + tbl1.gap
    end
    return width
end

local function getDataSliderAccessoryForm(tbl1): string
    local trackWidth = getTrackWidth(tbl1, false)
    if trackWidth == nil or tbl1.textMinTrackWidth <= trackWidth then
        return "Text"
    end

    local trackWidth2 = getTrackWidth(tbl1, true)
    return if trackWidth2 and tbl1.accessoryMinTrackWidth <= trackWidth2 then "Icon" else "Hidden"
end

return getDataSliderAccessoryForm
