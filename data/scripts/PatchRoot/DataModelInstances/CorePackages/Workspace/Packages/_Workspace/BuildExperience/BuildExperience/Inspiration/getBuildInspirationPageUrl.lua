-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:14Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local Url = require(BuildExperienceParent.Http).Url
local var1 = require(BuildExperienceParent.UrlBuilder).UrlBuilder.new(
    {
        base = Url.APIS_URL,
        path = "landing-page-api/v1/build-page"
    }
)

local function getBuildInspirationPageUrl()
    return var1()
end

return getBuildInspirationPageUrl
