-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:22:45Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SearchResultsParent = script:FindFirstAncestor("SearchResults").Parent

local React = require(SearchResultsParent.React)
local Foundation = require(SearchResultsParent.Foundation)
local SignalsReact = require(SearchResultsParent.SignalsReact)
local RoactGamepad = require(SearchResultsParent.RoactGamepad)
local SduiSharedUtilities = require(SearchResultsParent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useUiStatus = SduiSharedUtilities.useUiStatus
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore

local getSearchAutocompleteConfigKey = require(script.Parent.getSearchAutocompleteConfigKey)
local getTopmostFocusableDescendant = require(script.Parent.getTopmostFocusableDescendant)
local SearchAutocompleteSurface = require(script.Parent.SearchAutocompleteSurface)

local useTokens = Foundation.Hooks.useTokens

local function getDisplayedPrefix(current: string, prefix: string, str1: string?, bool1: boolean): string -- Luacid: Inlined by compiler; 1 call site recovered
    if prefix == "" then
        return ""
    end

    if current == "" or str1 == "Error" or str1 == "Resolved" and not bool1 then
        return prefix
    end

    return current
end

return React.memo(React.forwardRef(function(tbl1, arg1) -- name: SduiSearchAutocomplete
    local var1 = useTokens()
    local var2, ref = React.useState(nil)
    local var4, var3 = React.useState(nil)
    local var6, var7 = React.useState(0)
    local defaultChild = React.useRef(nil)
    local searchAutocompleteConfigKey = getSearchAutocompleteConfigKey(tbl1.prefix)
    local var9 = useUiStatus(searchAutocompleteConfigKey)

    local var10 = React.useCallback(function(arg2)
        local var10, var11 = getSduiApiStore().getData(searchAutocompleteConfigKey)
        var10.data(arg2)
        var10.status(arg2)
        return var11
    end, { searchAutocompleteConfigKey })

    SignalsReact.useSignalState(var10)
    local _, var11 = getSduiApiStore().getData(searchAutocompleteConfigKey)
    local var12 = React.useRef("")
    var12.current = getDisplayedPrefix(var12.current, tbl1.prefix, var9, var11)
    local current = var12.current

    React.useEffect(function()
        if var2 == nil then
            return
        end

        local tbl2 = ({})
        local var13 = nil
        local nextSelectionUp = nil
        local bool1 = false
        local bool2 = false

        local function unlinkRow() -- Luacid: Inlined by compiler; 2 call sites recovered
            if var13 then
                var13.NextSelectionUp = nextSelectionUp
                var13 = nil
                nextSelectionUp = nil
            end
        end
        local function updateFocusable()
            bool1 = false
            local topmostFocusableDescendant = getTopmostFocusableDescendant(var2)
            if var13 ~= topmostFocusableDescendant then
                unlinkRow()

                if topmostFocusableDescendant then
                    var13 = topmostFocusableDescendant
                    nextSelectionUp = topmostFocusableDescendant.NextSelectionUp
                end
            end
            if topmostFocusableDescendant then
                topmostFocusableDescendant.NextSelectionUp = if tbl1.nextSelectionUp then tbl1.nextSelectionUp.current else nil
            end
            defaultChild.current = topmostFocusableDescendant
            if typeof(arg1) == "function" then
                arg1(topmostFocusableDescendant)
            elseif typeof(arg1) == "table" then
                arg1.current = topmostFocusableDescendant
            end
        end
        local function requestUpdate() -- Luacid: Inlined by compiler; 2 call sites recovered
            if bool1 then
                return
            end
            bool1 = true
            task.defer(function()
                if not bool2 and bool1 then
                    updateFocusable()
                end
            end)
        end
        local function trackRow(arg2)
            if not arg2:IsA("GuiObject") or tbl2[arg2] then
                return
            end
            tbl2[arg2] = {
                arg2.AncestryChanged:Connect(requestUpdate),
                arg2:GetPropertyChangedSignal("Selectable"):Connect(requestUpdate),
                arg2:GetPropertyChangedSignal("Visible"):Connect(requestUpdate),
                arg2:GetPropertyChangedSignal("AbsolutePosition"):Connect(requestUpdate)
            }
        end

        local function untrackRow(arg2) -- Luacid: Inlined by compiler; 2 call sites recovered
            local var14 = tbl2[arg2]
            if not var14 then
                return
            end

            for _, value in var14 do
                value:Disconnect()
            end
            tbl2[arg2] = nil
        end

        local function updateContentHeight() -- Luacid: Inlined by compiler; 1 call site recovered
            var7(var2.AbsoluteSize.Y)
        end
        for _, descendant in var2:GetDescendants() do
            trackRow(descendant)
        end
        updateFocusable()
        updateContentHeight()

        local connection = var2.DescendantAdded:Connect(function(descendant: Instance)
            trackRow(descendant)
            requestUpdate()
        end)

        local connection2 = var2.DescendantRemoving:Connect(function(descendant: Instance)
            untrackRow(descendant)
            requestUpdate()
        end)

        local connection3 = var2:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateContentHeight)
        return function()
            bool2 = true
            connection:Disconnect()
            connection2:Disconnect()
            connection3:Disconnect()
            for value in tbl2 do
                untrackRow(value)
            end

            unlinkRow()
            defaultChild.current = nil
            if typeof(arg1) == "function" then
                arg1(nil)
            elseif typeof(arg1) == "table" then
                arg1.current = nil
            end
        end
    end, { var2, arg1, tbl1.nextSelectionUp })

    React.useEffect(function()
        if var4 == nil or tbl1.onAbsoluteSizeChange == nil then
            return
        end

        local function reportSize() -- Luacid: Inlined by compiler; 1 call site recovered
            tbl1.onAbsoluteSizeChange(var4)
        end

        reportSize()
        local connection = var4:GetPropertyChangedSignal("AbsoluteSize"):Connect(reportSize)
        return function()
            connection:Disconnect()
        end
    end, { var4, tbl1.onAbsoluteSizeChange })

    if tbl1.prefix == "" then
        return nil
    end

    local yOffset = if var6 > 0 then var1.Padding.XSmall else 0
    local yOffset2 = var6 + yOffset
    local yOffset3 = math.max(0, math.min(yOffset2, tbl1.maxHeight or yOffset2))
    return React.createElement(RoactGamepad.Focusable.Frame, {
        LayoutOrder = tbl1.LayoutOrder,
        Size = if tbl1.Size then UDim2.new(tbl1.Size.X.Scale, tbl1.Size.X.Offset, 0, yOffset3) else UDim2.new(1, 0, 0, yOffset3),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        SelectionGroup = true,
        SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        defaultChild = defaultChild,
        inputBindings = tbl1.onCancel and {
            CancelSearch = RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonB, tbl1.onCancel)
        } or nil,
        ref = var3
    }, {
        Scroll = React.createElement("ScrollingFrame", {
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.fromOffset(0, yOffset2),
            ScrollBarThickness = 0,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Selectable = false,
            ClipsDescendants = true
        }, {
            Content = React.createElement(SduiFeatureEntryPoint, {
                appPage = SearchAutocompleteSurface,
                configKey = getSearchAutocompleteConfigKey(current),
                shouldDisplayLoading = false,
                shouldDisplayError = false,
                Position = UDim2.fromOffset(0, yOffset),
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                additionalAnalyticsData = { prefix = current },
                ref = ref
            })
        })
    })
end))
