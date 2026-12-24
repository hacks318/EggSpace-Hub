local Interface = {}

function Interface.Start(Data)
    local Players = game:GetService("Players")
    local player = Players.LocalPlayer

    local Config = Data.Config
    local Theme = Config.Theme

    local Gui = Instance.new("ScreenGui")
    Gui.Name = "EggSpaceHub"
    Gui.ResetOnSpawn = false

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.fromOffset(320, 350)
    Frame.Position = UDim2.new(0.5, -160, 0.5, -175)
    Frame.BackgroundColor3 = Theme.Background
    Frame.Parent = Gui

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 12)
    Corner.Parent = Frame

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 45)
    Title.BackgroundColor3 = Theme.Panel
    Title.Text = Config.Name .. " v" .. Config.Version
    Title.TextColor3 = Theme.Text
    Title.TextSize = 17
    Title.Font = Enum.Font.GothamBold
    Title.Parent = Frame

    local Output = Instance.new("TextLabel")
    Output.Position = UDim2.fromOffset(12, 58)
    Output.Size = UDim2.new(1, -24, 0, 125)
    Output.BackgroundColor3 = Theme.Panel
    Output.TextColor3 = Theme.Text
    Output.TextSize = 13
    Output.Font = Enum.Font.Gotham
    Output.TextWrapped = true
    Output.TextXAlignment = Enum.TextXAlignment.Left
    Output.TextYAlignment = Enum.TextYAlignment.Top
    Output.Text = "EggSpace Hub iniciado!"
    Output.Parent = Frame

    local function CreateButton(text, y, callback)
        local Button = Instance.new("TextButton")

        Button.Position = UDim2.fromOffset(12, y)
        Button.Size = UDim2.new(1, -24, 0, 38)
        Button.BackgroundColor3 = Theme.Accent
        Button.TextColor3 = Theme.Text
        Button.TextSize = 14
        Button.Font = Enum.Font.GothamBold
        Button.Text = text
        Button.Parent = Frame

        local ButtonCorner = Instance.new("UICorner")
        ButtonCorner.CornerRadius = UDim.new(0, 8)
        ButtonCorner.Parent = Button

        Button.Activated:Connect(callback)

        return Button
    end

    CreateButton("Monitorar jogador", 195, function()
        local Info = Data.Monitor.GetInfo()

        if not Info then
            Output.Text = "Informações indisponíveis."
            return
        end

        Output.Text =
            "Jogador: " .. Info.Name ..
            "\nVida: " .. math.floor(Info.Health) ..
            "/" .. math.floor(Info.MaxHealth) ..
            "\nVelocidade: " .. Info.Speed ..
            "\nPosição: " .. Info.Position
    end)

    CreateButton("Ver arenas", 240, function()
        Output.Text = "Arenas cadastradas:\n"

        for _, Arena in ipairs(Data.Arenas.GetList()) do
            Output.Text ..= "\n- " .. Arena
        end
    end)

    CreateButton("Ver códigos", 285, function()
        Output.Text = "Códigos cadastrados:\n"

        for _, Code in ipairs(Data.Codes.GetList()) do
            Output.Text ..= "\n- " .. Code
        end
    end)

    local Close = Instance.new("TextButton")
    Close.Size = UDim2.fromOffset(30, 30)
    Close.Position = UDim2.new(1, -35, 0, 7)
    Close.BackgroundColor3 = Color3.fromRGB(180, 50, 65)
    Close.Text = "X"
    Close.TextColor3 = Theme.Text
    Close.Parent = Frame

    Close.Activated:Connect(function()
        Gui:Destroy()
    end)

    Gui.Parent = player:WaitForChild("PlayerGui")
end

return Interface
