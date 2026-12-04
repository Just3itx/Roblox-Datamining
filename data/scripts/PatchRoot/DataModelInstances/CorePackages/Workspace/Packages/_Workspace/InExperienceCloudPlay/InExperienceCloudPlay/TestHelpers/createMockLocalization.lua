-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:56Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local function createMockLocalization()
    return {
        Format = function(_, str1: string, tbl1): string
            if tbl1 and tbl1.productName then
                return `localized:{str1}:{tbl1.productName}`
            end

            return `localized:{str1}`
        end,
        GetLocale = function(): string
            return "en-us"
        end,
        changed = {
            connect = function()
                return {
                    disconnect = function() end
                }
            end
        }
    }
end

return createMockLocalization
