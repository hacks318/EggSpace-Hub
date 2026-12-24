
local Pets = {}

function Pets.GetInfo()
    return {
        Status = "Monitoramento não conectado",
        Available = false,
        Message = "Aguardando dados públicos do jogo."
    }
end

return Pets
