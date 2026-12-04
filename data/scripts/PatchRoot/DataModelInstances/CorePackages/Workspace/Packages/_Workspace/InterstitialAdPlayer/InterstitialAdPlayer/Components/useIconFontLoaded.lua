-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:32:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InterstitialAdPlayerParent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local BuilderIcons = require(InterstitialAdPlayerParent.BuilderIcons)
local React = require(InterstitialAdPlayerParent.React)

local function useIconFontLoaded(callback: (...any) -> (...any))
    local var1, var2 = React.useState(false)
    React.useEffect(function()
        local tbl1 = {}
        for _, value in BuilderIcons.IconVariant do
            local textLabel = Instance.new("TextLabel")
            textLabel.FontFace = BuilderIcons.Font[value]
            textLabel.Text = "x"
            table.insert(tbl1, textLabel)
        end
        local bool1 = true
        local function stopWaiting() -- Luacid: Inlined by compiler; 1 call site recovered
            if bool1 then
                var2(true)
            end
        end
        task.spawn(function()
            pcall(callback, tbl1)
            for _, value in tbl1 do
                value:Destroy()
            end

            stopWaiting()
        end)

        local var3 = task.delay(2, stopWaiting)
        return function()
            bool1 = false
            task.cancel(var3)
        end
    end, { callback })
    return var1
end

return useIconFontLoaded
