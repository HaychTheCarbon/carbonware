-- CarbonWare | loader.lua

local CarbonWare = {
    Name = "CarbonWare",
    Version = "1.0.0"
}

local Modules = {
    "Main",
    "Theme",
    "Experiences"
}

function CarbonWare:GetInfo()
    return {
        Name = self.Name,
        Version = self.Version,
        Modules = Modules
    }
end

return CarbonWare
