-- CarbonWare | Experiences.lua

local Experiences = {
    {
        Name = "BedWars",
        PlaceIds = {6872265039},
        Status = "Recognised"
    },
    {
        Name = "Murder Mystery 2",
        PlaceIds = {142823291},
        Status = "Recognised"
    },
    {
        Name = "Welcome to Bloxburg",
        PlaceIds = {185655149},
        Status = "Recognised"
    },
    {
        Name = "Aura Edit Arena",
        PlaceIds = {106502313058092},
        Status = "Recognised"
    },
    {
        Name = "+1 Strength Per Click",
        PlaceIds = {120766736586332},
        Status = "Recognised"
    }
}

local Registry = {}

function Registry:GetAll()
    return Experiences
end

function Registry:FindByPlaceId(placeId)
    for _, experience in ipairs(Experiences) do
        for _, id in ipairs(experience.PlaceIds) do
            if id == placeId then
                return experience
            end
        end
    end

    return nil
end

function Registry:Detect(placeId)
    local experience = self:FindByPlaceId(placeId)

    if experience then
        return experience.Name, experience.Status
    end

    return nil, "Unknown"
end

return Registry
