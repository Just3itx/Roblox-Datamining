-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T21:31:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function getButtonStackHeight(buttonStackProps) -- Luacid: Inlined by compiler; 1 call site recovered
    if buttonStackProps == nil or buttonStackProps.buttons == nil then
        return 0
    end
    local buttonsLen = #buttonStackProps.buttons
    if buttonsLen == 0 then
        return 0
    end
    local buttonHeight = buttonStackProps.buttonHeight or 36
    local marginBetween = buttonStackProps.marginBetween or 12

    return buttonsLen * buttonHeight + (buttonsLen - 1) * marginBetween
end

return {
    getMaxMiddleHeight = function(tbl1, num1: number?): number
        local var1 = getButtonStackHeight(tbl1.buttonStackProps) + 72 + 24 + 12

        return math.max((num1 or tbl1.screenSize.Y) - var1, 48)
    end,
    SCROLL_GAP = 12
}
