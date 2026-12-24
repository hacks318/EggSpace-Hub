local Players = game:GetService("Players")

local Monitor = {}

function Monitor.GetInfo()
    local player = Players.LocalPlayer

    if not player then
        return nil
    end

    local character = player.Character
    local humanoid = character
        and character:FindFirstChildOfClass("Humanoid")

    local root = character
        and character:FindFirstChild("HumanoidRootPart")

    return {
        Name = player.Name,
        Health = humanoid and humanoid.Health or 0,
        MaxHealth = humanoid and humanoid.MaxHealth or 0,
        Speed = humanoid and humanoid.WalkSpeed or 0,
        Position = root and tostring(root.Position) or "Indisponível"
    }
end

return Monitor
