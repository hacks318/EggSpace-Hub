
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Interface = {}

function Interface.Start(Modules)
    local Player = Players.LocalPlayer
    local Config = Modules.Config

    local Gui = Instance.new("ScreenGui")
    Gui.Name = "EggSpaceHub"
    Gui.ResetOnSpawn = false

    local Main = Instance.new("Frame")
    Main.Size = UDim2.fromOffset(310, 390)
    Main.Position = UDim2.new(0.5, -155, 0.5, -195)
    Main.BackgroundColor3 = Config.Theme.Background
    Main.BorderSizePixel = 0
    Main.Active = true
    Main.Parent = Gui

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 14)
    Corner.Parent = Main

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Config.Theme.Accent
    Stroke.Thickness = 2
    Stroke.Parent = Main

    local Header = Instance.new("TextLabel")
    Header.Size = UDim2.new(1, 0, 0, 50)
    Header.BackgroundColor3 = Config.Theme.Panel
    Header.Text = "EGGSPACE HUB"
    Header.TextColor3 = Config.Theme.Text
    Header.Font = Enum.Font.GothamBold
    Header.TextSize = 18
    Header.Parent = Main

    local Info = Instance.new("TextLabel")
    Info.Size = UDim2.new(1, -20, 0, 185)
    Info.Position = UDim2.fromOffset(10, 65)
    Info.BackgroundColor3 = Config.Theme.Panel
    Info.TextColor3 = Config.Theme.Text
    Info.TextSize = 12
    Info.Font = Enum.Font.Gotham
    Info.TextWrapped = true
    Info.Parent = Main

    local function Button(text, y, callback)
        local B = Instance.new("TextButton")
        B.Size = UDim2.new(1, -20, 0, 38)
        B.Position = UDim2.fromOffset(10, y)
        B.BackgroundColor3 = Config.Theme.Accent
        B.TextColor3 = Config.Theme.Text
        B.Text = text
        B.Font = Enum.Font.GothamBold
        B.TextSize = 12
        B.Parent = Main

        local C = Instance.new("UICorner")
        C.CornerRadius = UDim.new(0, 8)
        C.Parent = B

        B.MouseButton1Click:Connect(callback)
        return B
    end

    Button("ATUALIZAR JOGADOR", 260, function()
        local Data = Modules.Monitor.GetInfo()

        Info.Text = string.format(
            "JOGADOR: %s\nVIDA: %.0f\nVELOCIDADE: %.0f\nPOSIÇÃO: %s\n\nARENAS: %s",
            Data.Name,
            Data.Health,
            Data.Speed,
            Data.Position,
            table.concat(Modules.Arenas.GetList(), ", ")
        )
    end)

    Button("VER CÓDIGOS CONHECIDOS", 305, function()
        Info.Text = "CÓDIGOS:\n" ..
            table.concat(Modules.Codes.GetList(), "\n")
    end)

    Button("FECHAR HUB", 350, function()
        Gui:Destroy()
    end)

    -- Arrastar com mouse ou toque
    local dragging = false
    local dragStart
    local startPosition

    Header.Active = true

    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            dragStart = input.Position
            startPosition = Main.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - dragStart

            Main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    Gui.Parent = Player:WaitForChild("PlayerGui")

    return Gui
end

return Interface
