-- CarbonWare | Theme.lua

local Themes = {
    Original = {
        Background = Color3.fromRGB(18, 14, 28),
        Secondary = Color3.fromRGB(27, 21, 41),
        Panel = Color3.fromRGB(35, 27, 51),
        Accent = Color3.fromRGB(160, 112, 255),
        Text = Color3.fromRGB(245, 240, 255),
        Muted = Color3.fromRGB(155, 145, 175)
    },

    Emerald = {
        Background = Color3.fromRGB(12, 24, 19),
        Secondary = Color3.fromRGB(19, 36, 28),
        Panel = Color3.fromRGB(27, 49, 37),
        Accent = Color3.fromRGB(65, 210, 135),
        Text = Color3.fromRGB(235, 255, 242),
        Muted = Color3.fromRGB(145, 175, 155)
    },

    Abyss = {
        Background = Color3.fromRGB(12, 18, 30),
        Secondary = Color3.fromRGB(19, 28, 44),
        Panel = Color3.fromRGB(27, 40, 61),
        Accent = Color3.fromRGB(75, 155, 255),
        Text = Color3.fromRGB(235, 245, 255),
        Muted = Color3.fromRGB(145, 165, 190)
    },

    Crimson = {
        Background = Color3.fromRGB(27, 13, 17),
        Secondary = Color3.fromRGB(42, 19, 25),
        Panel = Color3.fromRGB(57, 25, 33),
        Accent = Color3.fromRGB(235, 75, 100),
        Text = Color3.fromRGB(255, 240, 242),
        Muted = Color3.fromRGB(180, 145, 150)
    },

    Obsidian = {
        Background = Color3.fromRGB(12, 12, 14),
        Secondary = Color3.fromRGB(21, 21, 24),
        Panel = Color3.fromRGB(31, 31, 35),
        Accent = Color3.fromRGB(175, 175, 190),
        Text = Color3.fromRGB(245, 245, 248),
        Muted = Color3.fromRGB(150, 150, 160)
    },

    Snowfall = {
        Background = Color3.fromRGB(235, 235, 242),
        Secondary = Color3.fromRGB(220, 220, 230),
        Panel = Color3.fromRGB(250, 250, 255),
        Accent = Color3.fromRGB(130, 95, 210),
        Text = Color3.fromRGB(35, 30, 45),
        Muted = Color3.fromRGB(105, 100, 120)
    },

    Amethyst = {
        Background = Color3.fromRGB(25, 12, 40),
        Secondary = Color3.fromRGB(39, 19, 59),
        Panel = Color3.fromRGB(53, 27, 78),
        Accent = Color3.fromRGB(195, 115, 255),
        Text = Color3.fromRGB(250, 240, 255),
        Muted = Color3.fromRGB(175, 145, 195)
    }
}

local Theme = {}

function Theme:Get(name)
    return Themes[name] or Themes.Original
end

function Theme:GetNames()
    local names = {}

    for name in pairs(Themes) do
        table.insert(names, name)
    end

    table.sort(names)

    return names
end

function Theme:GetDefault()
    return "Original"
end

return Theme
