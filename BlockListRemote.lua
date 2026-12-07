-- Local Remote (dinamik)

local State = {
    remote = nil, -- Remote burada saklanir
    -- diger State alanlari...
}

local REMOTE_NAMES = {
    "SetPlayerBlockList",
    "UpdatePlayerBlockList",
    "SetBlockList",
    "UpdateBlockList",
    "PlayerBlockList",
    "BlockList",
}

local function findRemote()
    local rrs = game:FindFirstChild("RobloxReplicatedStorage")
    if not rrs then
        pcall(function()
            rrs = game:GetService("RobloxReplicatedStorage")
        end)
    end
    if not rrs then return nil end

    -- Belirli isimlerle arama
    for _, name in ipairs(REMOTE_NAMES) do
        local r = rrs:FindFirstChild(name)
        if r and (r:IsA("RemoteEvent") or r:IsA("UnreliableRemoteEvent")) then
            return r
        end
    end

    -- Yedek arama: adinda "block" veya "playerlist" gecen Remote
    for _, c in ipairs(rrs:GetChildren()) do
        if c:IsA("RemoteEvent") or c:IsA("UnreliableRemoteEvent") then
            local n = string.lower(tostring(c.Name))
            if string.find(n, "block", 1, true) or string.find(n, "playerlist", 1, true) then
                return c
            end
        end
    end

    return nil
end

-- Kullanim
State.remote = findRemote()
print("State.remote:", State.remote)
