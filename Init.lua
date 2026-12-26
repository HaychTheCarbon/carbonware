-- CarbonWare | init.lua

local CarbonWare = {}

CarbonWare.Name = "CarbonWare"
CarbonWare.Version = "1.0.0"

local function LoadModule(path)
    local success, result = pcall(require, path)

    if not success then
        warn("[CarbonWare] Failed to load module:", result)
        return nil
    end

    return result
end

function CarbonWare:Start(MainModule, ThemeModule, ExperienceModule)
    assert(MainModule, "Main.lua missing")
    assert(ThemeModule, "Theme.lua missing")
    assert(ExperienceModule, "Experiences.lua missing")

    self.Themes = ThemeModule
    self.Experiences = ExperienceModule

    local interface = MainModule.new and MainModule.new()
        or MainModule

    if interface.Create then
        self.Interface = interface:Create()
    end

    print("[CarbonWare] Loaded successfully.")
    print("[CarbonWare] Version:", self.Version)

    return self
end

function CarbonWare:GetTheme(name)
    return self.Themes:Get(name)
end

function CarbonWare:GetExperiences()
    return self.Experiences:GetAll()
end

function CarbonWare:DetectExperience(placeId)
    return self.Experiences:Detect(placeId)
end

return CarbonWare
