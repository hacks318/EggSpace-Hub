
local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local Monitor = {}

function Monitor.GetInfo()
    local Character = Player.Character

    local Humanoid = Character and
        Character:FindFirstChildOfClass("Humanoid")

    local Root = Character and
        Character:FindFirstChild("HumanoidRootPart")

    return {
        Name = Player.Name,
        Health = Humanoid and Humanoid.Health or 0,
        Speed = Humanoid and Humanoid.WalkSpeed or 0,
        Position = Root and tostring(Root.Position) or "Carregando"
    }
end

return Monitor
