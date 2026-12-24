
-- EGGSPACE HUB V1.0
-- Arquivo principal

local PLACE_ID = 128516664027669

if game.PlaceId ~= PLACE_ID then
    warn("[EggSpace] Jogo incorreto!")
    return
end

local BASE_URL =
    "https://raw.githubusercontent.com/SEU_USUARIO/EggSpace-Hub/main/"

local function LoadModule(path)
    local success, result = pcall(function()
        local response = game:HttpGet(BASE_URL .. path)
        local chunk, err = loadstring(response)

        assert(chunk, err)
        return chunk()
    end)

    if not success then
        warn("[EggSpace] Falha em " .. path .. ": " .. tostring(result))
        return nil
    end

    return result
end

local Config = LoadModule("src/config.lua")
local Logger = LoadModule("src/logger.lua")
local Monitor = LoadModule("src/monitor.lua")
local Pets = LoadModule("src/pets.lua")
local Arenas = LoadModule("src/arenas.lua")
local Codes = LoadModule("src/codes.lua")
local Interface = LoadModule("src/interface.lua")

if not (Config and Logger and Monitor and Pets
    and Arenas and Codes and Interface) then
    warn("[EggSpace] Inicialização cancelada.")
    return
end

Logger.Info("Carregando EggSpace Hub...")

Interface.Start({
    Config = Config,
    Monitor = Monitor,
    Pets = Pets,
    Arenas = Arenas,
    Codes = Codes
})

Logger.Info("EggSpace Hub iniciado!")
