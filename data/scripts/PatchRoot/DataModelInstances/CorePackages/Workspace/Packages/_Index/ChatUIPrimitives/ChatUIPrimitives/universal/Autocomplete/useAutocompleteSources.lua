-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:01:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local ChatUIPrimitivesParent = ChatUIPrimitives.Parent
local React = require(ChatUIPrimitivesParent.React)

local _AutocompleteTypes = require(script.Parent.AutocompleteTypes)
local assertUniqueSourceIds = require(script.Parent.assertUniqueSourceIds)
local textBoxRange = require(script.Parent.textBoxRange)
local useAutocompleteKeyboardNavigation = require(script.Parent.useAutocompleteKeyboardNavigation)
local FFlagExpChatAutocompleteRematchOnCursorMove = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteRematchOnCursorMove)
local FFlagExpChatComposerReportFocusAfterPick = require(ChatUIPrimitives.Flags.FFlagExpChatComposerReportFocusAfterPick)

local tbl1 = {
    activated = false,
    sections = {},
    rows = {},
    selectedIndex = 0,
    keyboardIndex = 0
}

local function nextIndex(keyCode, selectedIndex: number, num1: number) -- Luacid: Inlined by compiler; 2 call sites recovered
    if keyCode == Enum.KeyCode.Up then
        return if selectedIndex <= 0 then 1 elseif selectedIndex == 1 then num1 else selectedIndex - 1
    end

    if keyCode ~= Enum.KeyCode.Down then
        return nil
    end

    local num2 = selectedIndex + 1
    return if num1 < num2 then 1 else num2
end

local function indexSources(current) -- Luacid: Inlined by compiler; 1 call site recovered
    local result = {}
    if current == nil then
        return result
    end
    assertUniqueSourceIds(current.sources)
    for _, value in current.sources do
        result[value.id] = value
    end
    return result
end

local function capResults(tbl2, num1: number) -- Luacid: Inlined by compiler; 1 call site recovered
    if #tbl2 <= num1 then
        return tbl2
    end
    local result = ({})
    for i = 1, num1 do
        result[i] = tbl2[i]
    end
    return result
end

local function useAutocompleteSources(tbl2, current, arg1, current2: ((...any) -> (...any))?)
    local var1, var2 = React.useState(tbl1)
    local var3 = React.useRef(var1)
    var3.current = var1

    local var4 = React.useRef(nil)
    local var5 = React.useRef({})
    local var6 = React.useRef(current)
    local var7 = React.useRef(0)
    local var8 = React.useRef("")
    local var9 = React.useRef(false)
    local var10 = React.useRef(0)
    local var11 = React.useRef(0)
    local var12 = React.useRef(current2)
    var12.current = current2

    local function reportRefocus(current3) -- Luacid: Inlined by compiler; 10 call sites recovered
        local current4 = var12.current
        if current4 ~= nil and current3:IsFocused() then
            current4()
        end
    end

    local function readCursor() -- Luacid: Inlined by compiler; 5 call sites recovered
        local current3 = tbl2.current
        if current3 ~= nil then
            local var13 = textBoxRange.readCursor(current3)
            if var13 ~= nil then
                return var13
            end
        end
        return var7.current
    end

    local function restoreFocus(num1: number?) -- Luacid: Inlined by compiler; 8 call sites recovered
        task.defer(function()
            var9.current = false
            if FFlagExpChatAutocompleteRematchOnCursorMove then
                var10.current = 0
            end
            local current3 = tbl2.current
            if current3 == nil then
                return
            end
            current3:CaptureFocus()

            if num1 ~= nil then
                textBoxRange.placeCursor(current3, num1)
            end
            if FFlagExpChatComposerReportFocusAfterPick then
                reportRefocus(current3)
            end
        end)
    end

    local function commitRow(num1: number): boolean
        local current3 = var3.current
        local row = current3.rows[num1]
        local current4 = tbl2.current
        if row == nil or current4 == nil then
            var9.current = true
            restoreFocus(nil)

            return false
        end
        local section = current3.sections[row.sectionIndex]
        local var13 = var5.current[row.sourceId]
        if section == nil or var13 == nil then
            var9.current = true
            restoreFocus(nil)

            return false
        end

        local var14 = var13.select(row.item)

        if var14 == nil then
            restoreFocus((readCursor()))
            return true
        end

        if var14.kind == "insert" then
            var9.current = true

            local var15, var16 = textBoxRange.splice(current4, section.replaceStart, section.replaceFinish, var14.text)
            if var15 then
                var2(tbl1)
            end

            restoreFocus(var16)
            return var15 == true
        end

        if var14.kind ~= "sendDraft" then
            restoreFocus((readCursor()))
            return true
        end

        local current5 = var4.current
        local onAction = if current5 == nil then nil else current5.onAction

        if onAction == nil or not onAction(var14) then
            restoreFocus((readCursor()))
        else
            var9.current = true
            current4.Text = ""
            var2(tbl1)
            restoreFocus(1)
        end
        return true
    end

    local var13 = React.useCallback(function(str1: string)
        if var9.current then
            return
        end
        local current3 = var4.current
        if current3 == nil then
            return
        end

        if utf8.len(str1) == nil then
            if var3.current.activated then
                var2(tbl1)
            end

            return
        end

        local var13 = readCursor()
        local current4 = tbl2.current
        if current4 ~= nil then
            for _, value in current3.sources do
                if value.matchCompletion == nil then
                    continue
                end

                local var14 = value.matchCompletion(str1, var13)
                if var14 == nil then
                    continue
                end

                var9.current = true
                local var15, var16 = textBoxRange.splice(current4, var14.replaceStart, var14.replaceFinish, var14.replacement)

                if var15 then
                    if var3.current.activated then
                        var2(tbl1)
                    end

                    restoreFocus(var16)
                    return
                end
                var9.current = false
            end
        end

        local sections = {}
        local rows = {}
        for _, value in current3.sources do
            local var14 = value.matchTrigger(str1, var13)
            if var14 == nil then
                continue
            end

            local var15 = if value.maxResults == nil then 20 else value.maxResults
            local results = capResults(value.search(var14.query), var15)
            if not (#results > 0) then
                continue
            end

            table.insert(
                sections,
                {
                    sourceId = value.id,
                    results = results,
                    replaceStart = var14.replaceStart,
                    replaceFinish = var14.replaceFinish
                }
            )
            local sectionsLen = #sections
            for rowIndex, value3 in results do
                table.insert(rows, { sourceId = value.id, item = value3, sectionIndex = sectionsLen, rowIndex = rowIndex })
            end
        end

        if not (#rows > 0) then
            if var3.current.activated then
                var2(tbl1)
            end

            return
        end

        var2({ activated = true, sections = sections, rows = rows, selectedIndex = 0, keyboardIndex = 0 })
    end, {})

    React.useEffect(function()
        local current3 = tbl2.current
        if current3 == nil or current == nil then
            return
        end

        local connection = current3:GetPropertyChangedSignal("CursorPosition"):Connect(function()
            local var14 = textBoxRange.readCursor(current3)
            if var14 == nil then
                return
            end

            var7.current = var14

            if not FFlagExpChatAutocompleteRematchOnCursorMove or not (os.clock() <= var10.current) then
                return
            end

            var10.current = 0

            if current3:IsFocused() and current3.Text == var8.current and var14 ~= var11.current then
                var13(current3.Text)
            end
        end)

        return function()
            connection:Disconnect()
        end
    end, { tbl2.current, current })

    local var14 = React.useCallback(function(keyCode)
        local current3 = var3.current
        if not current3.activated or #current3.rows == 0 then
            return
        end

        if keyCode == Enum.KeyCode.Escape then
            var2(tbl1)
            if FFlagExpChatAutocompleteRematchOnCursorMove then
                var10.current = 0
            end
            local current4 = tbl2.current
            local current5 = var7.current
            task.defer(function()
                if not current4 then
                    return
                end

                current4:CaptureFocus()
                textBoxRange.placeCursor(current4, current5)
                if FFlagExpChatComposerReportFocusAfterPick then
                    reportRefocus(current4)
                end
            end)
        elseif nextIndex(keyCode, current3.selectedIndex, #current3.rows) ~= nil then
            var2(function(tbl3)
                local var14 = nextIndex(keyCode, tbl3.selectedIndex, #tbl3.rows)

                if var14 == nil then
                    return tbl3
                end

                return {
                    activated = tbl3.activated,
                    sections = tbl3.sections,
                    rows = tbl3.rows,
                    selectedIndex = var14,
                    keyboardIndex = var14
                }
            end)
        end
    end, {})

    local var15 = useAutocompleteKeyboardNavigation
    local var16 = var1.activated and #var1.rows > 0
    if current == nil then
        var14 = nil
    end

    var15(var16, var14, arg1)

    React.useEffect(function()
        local current3 = var4.current
        if current3 == nil then
            return
        end

        local bool1 = false
        local tbl3 = {}
        for _, value in current3.sources do
            if value.subscribe == nil then
                continue
            end

            table.insert(tbl3, (value.subscribe(function()
                if bool1 then
                    return
                end
                var13(var8.current)
            end)))
        end
        local current4 = tbl2.current
        local var17 = if current4 ~= nil then current4.Text else var8.current
        var8.current = var17
        var13(var17)
        return function()
            bool1 = true
            for _, value in tbl3 do
                value()
            end
            var2(tbl1)
        end
    end, { current, var13 })

    local onTextChanged = React.useCallback(function(current3: string)
        var8.current = current3
        if FFlagExpChatAutocompleteRematchOnCursorMove and not var9.current then
            var10.current = os.clock() + 0.5
            var11.current = readCursor()
        end
        var13(current3)
    end, { var13 })

    local commitSelection = React.useCallback(function(num1: number)
        commitRow(num1)
    end, {})

    local interceptSend = React.useCallback(function(_, bool1: boolean)
        if not bool1 then
            return false
        end
        local current3 = var3.current
        if not current3.activated or #current3.rows == 0 or current3.selectedIndex < 1 then
            return false
        end
        return (commitRow(current3.selectedIndex))
    end, {})

    local dismiss = React.useCallback(function()
        var2(tbl1)
    end, {})

    local setSelectedIndex = React.useCallback(function(num1: number)
        var2(function(tbl3)
            return {
                activated = tbl3.activated,
                sections = tbl3.sections,
                rows = tbl3.rows,
                selectedIndex = math.clamp(num1, 1, math.max(1, #tbl3.rows)),
                keyboardIndex = tbl3.keyboardIndex
            }
        end)
    end, {})

    local renderEntry = React.useCallback(function(tbl3, bool1: boolean)
        local var22 = var5.current[tbl3.sourceId]
        if var22 == nil then
            return nil
        end
        return var22.renderEntry(tbl3.item, bool1)
    end, {})

    local tbl3 = indexSources(current)

    if var6.current ~= current then
        var6.current = current
        if var1.activated then
            var2(tbl1)
        end
    end
    var4.current = current
    var5.current = tbl3

    return {
        isOpen = var1.activated and #var1.rows > 0,
        results = var1.rows,
        selectedIndex = var1.selectedIndex,
        keyboardIndex = var1.keyboardIndex,
        renderEntry = renderEntry,
        onTextChanged = onTextChanged,
        setSelectedIndex = setSelectedIndex,
        commitSelection = commitSelection,
        interceptSend = interceptSend,
        dismiss = dismiss
    }
end

return useAutocompleteSources
