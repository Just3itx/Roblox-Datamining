-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:32:02Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InterstitialAdPlayerParent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local var1 = require(InterstitialAdPlayerParent.React).Component:extend("ReportAdErrorBoundary")

function var1.getDerivedStateFromError(_)
    return { hasError = true }
end

function var1.init(arg1)
    arg1.state = { hasError = false }
end

function var1.componentDidCatch(arg1)
    arg1.props.onError()
end

function var1.render(arg1)
    return if arg1.state.hasError then nil else arg1.props.children
end

return var1
