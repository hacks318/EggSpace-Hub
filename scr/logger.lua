
local Logger = {}

function Logger.Info(message)
    print("[EggSpace] " .. tostring(message))
end

function Logger.Warn(message)
    warn("[EggSpace] " .. tostring(message))
end

function Logger.Error(message)
    warn("[EggSpace ERROR] " .. tostring(message))
end

return Logger
