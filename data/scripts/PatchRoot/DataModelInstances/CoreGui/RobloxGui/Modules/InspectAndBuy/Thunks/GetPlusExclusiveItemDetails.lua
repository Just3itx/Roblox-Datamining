-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T20:11:36Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local CorePackages = game:GetService("CorePackages")
local scriptParentParent = script.Parent.Parent
local Thunk = require(scriptParentParent.Thunk)
local Network = require(scriptParentParent.Services.Network)
local SendCounter = require(scriptParentParent.Thunks.SendCounter)
local Constants = require(scriptParentParent.Constants)
local AssetInfo = require(scriptParentParent.Models.AssetInfo)
local SetAssets = require(scriptParentParent.Actions.SetAssets)
local _AvatarExperienceInspectAndBuy = require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

local tbl1 = { Network }

local function GetPlusExclusiveItemDetails(tbl2)
    return Thunk.new(script.Name, tbl1, function(arg1, arg2)
        local var1 = arg2[Network]

        local tbl3 = {}
        for _, value in tbl2 do
            table.insert(tbl3, { itemType = Enum.AvatarItemType.Asset.Value, id = tonumber(value) or 0 })
        end

        return var1.getBatchItemDetailsV2(tbl3):andThen(function(arg3)
            if arg3 and arg3.data then
                local tbl4 = {}
                for _, value in arg3.data do
                    table.insert(tbl4, AssetInfo.fromGetItemDetailsV2(value))
                end
                arg1:dispatch(SetAssets(tbl4))
            end
            arg1:dispatch(SendCounter(Constants.Counters.BatchGetItemDetails .. Constants.CounterSuffix.RequestSucceeded))
        end, function()
            arg1:dispatch(SendCounter(Constants.Counters.BatchGetItemDetails .. Constants.CounterSuffix.RequestRejected))
        end)
    end)
end

return GetPlusExclusiveItemDetails
