-- CarbonWare | Main.lua

local CarbonWare = {}
CarbonWare.__index = CarbonWare

CarbonWare.Name = "CarbonWare"
CarbonWare.Version = "1.0.0"

CarbonWare.Theme = {
    Background = Color3.fromRGB(18, 14, 28),
    Secondary = Color3.fromRGB(27, 21, 41),
    Panel = Color3.fromRGB(35, 27, 51),
    Accent = Color3.fromRGB(160, 112, 255),
    Text = Color3.fromRGB(245, 240, 255),
    Muted = Color3.fromRGB(155, 145, 175)
}

function CarbonWare:Create()
    local Players = game:GetService("Players")
    local UserInputService = game:GetService("UserInputService")

    local Player = Players.LocalPlayer
    local Theme = self.Theme

    local Gui = Instance.new("ScreenGui")
    Gui.Name = "CarbonWare"
    Gui.ResetOnSpawn = false
    Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local Main = Instance.new("Frame")
    Main.Name = "Main"
    Main.Size = UDim2.fromOffset(650, 420)
    Main.Position = UDim2.new(0.5, -325, 0.5, -210)
    Main.BackgroundColor3 = Theme.Background
    Main.BorderSizePixel = 0
    Main.Parent = Gui

    Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Theme.Accent
    Stroke.Transparency = 0.55
    Stroke.Parent = Main

    local Sidebar = Instance.new("Frame")
    Sidebar.Size = UDim2.new(0, 155, 1, 0)
    Sidebar.BackgroundColor3 = Theme.Secondary
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = Main

    Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 12)

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -20, 0, 55)
    Title.Position = UDim2.fromOffset(15, 5)
    Title.BackgroundTransparency = 1
    Title.Text = "CARBONWARE"
    Title.TextColor3 = Theme.Text
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 17
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Sidebar

    local Version = Instance.new("TextLabel")
    Version.Size = UDim2.new(1, -20, 0, 20)
    Version.Position = UDim2.fromOffset(15, 35)
    Version.BackgroundTransparency = 1
    Version.Text = "VERSION 1.0"
    Version.TextColor3 = Theme.Muted
    Version.Font = Enum.Font.Gotham
    Version.TextSize = 9
    Version.TextXAlignment = Enum.TextXAlignment.Left
    Version.Parent = Sidebar

    local Content = Instance.new("Frame")
    Content.Size = UDim2.new(1, -175, 1, -25)
    Content.Position = UDim2.fromOffset(165, 15)
    Content.BackgroundTransparency = 1
    Content.Parent = Main

    local Header = Instance.new("TextLabel")
    Header.Size = UDim2.new(1, -20, 0, 35)
    Header.BackgroundTransparency = 1
    Header.Text = "Dashboard"
    Header.TextColor3 = Theme.Text
    Header.Font = Enum.Font.GothamBold
    Header.TextSize = 22
    Header.TextXAlignment = Enum.TextXAlignment.Left
    Header.Parent = Content

    local Search = Instance.new("TextBox")
    Search.Size = UDim2.new(1, -20, 0, 38)
    Search.Position = UDim2.fromOffset(0, 45)
    Search.BackgroundColor3 = Theme.Panel
    Search.PlaceholderText = "Search CarbonWare..."
    Search.PlaceholderColor3 = Theme.Muted
    Search.Text = ""
    Search.TextColor3 = Theme.Text
    Search.Font = Enum.Font.Gotham
    Search.TextSize = 12
    Search.ClearTextOnFocus = false
    Search.Parent = Content

    Instance.new("UICorner", Search).CornerRadius = UDim.new(0, 7)

    local Welcome = Instance.new("TextLabel")
    Welcome.Size = UDim2.new(1, -20, 0, 65)
    Welcome.Position = UDim2.fromOffset(0, 105)
    Welcome.BackgroundColor3 = Theme.Panel
    Welcome.Text = "Welcome to CarbonWare"
    Welcome.TextColor3 = Theme.Text
    Welcome.Font = Enum.Font.GothamSemibold
    Welcome.TextSize = 17
    Welcome.Parent = Content

    Instance.new("UICorner", Welcome).CornerRadius = UDim.new(0, 8)

    local Profile = Instance.new("TextLabel")
    Profile.Size = UDim2.new(1, -20, 0, 45)
    Profile.Position = UDim2.new(0, 10, 1, -55)
    Profile.BackgroundTransparency = 1
    Profile.Text = Player.DisplayName .. "\n@" .. Player.Name
    Profile.TextColor3 = Theme.Text
    Profile.Font = Enum.Font.Gotham
    Profile.TextSize = 11
    Profile.TextXAlignment = Enum.TextXAlignment.Left
    Profile.Parent = Sidebar

    local Close = Instance.new("TextButton")
    Close.Size = UDim2.fromOffset(30, 30)
    Close.Position = UDim2.new(1, -40, 0, 10)
    Close.BackgroundColor3 = Theme.Panel
    Close.Text = "×"
    Close.TextColor3 = Theme.Text
    Close.TextSize = 20
    Close.Font = Enum.Font.Gotham
    Close.Parent = Main

    Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 7)

    local Floating = Instance.new("TextButton")
    Floating.Size = UDim2.fromOffset(48, 48)
    Floating.Position = UDim2.new(0, 20, 0.5, 0)
    Floating.BackgroundColor3 = Theme.Secondary
    Floating.Text = "CW"
    Floating.TextColor3 = Theme.Text
    Floating.Font = Enum.Font.GothamBold
    Floating.TextSize = 15
    Floating.Visible = false
    Floating.Parent = Gui

    Instance.new("UICorner", Floating).CornerRadius = UDim.new(1, 0)

    local function Toggle()
        Main.Visible = not Main.Visible
        Floating.Visible = not Main.Visible
    end

    Close.MouseButton1Click:Connect(Toggle)
    Floating.MouseButton1Click:Connect(Toggle)

    UserInputService.InputBegan:Connect(function(Input, Processed)
        if not Processed and Input.KeyCode == Enum.KeyCode.RightShift then
            Toggle()
        end
    end)

    Main.Active = true
    Main.Draggable = true

    Gui.Parent = Player:WaitForChild("PlayerGui")

    return Gui
end

return CarbonWare
