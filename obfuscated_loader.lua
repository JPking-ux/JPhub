-- JPhub Pro - Obfuscated Loader
-- Este é um loader simples que carrega o script principal

local function loadJPhub()
    local success, result = pcall(function()
        return game:HttpGet("https://raw.githubusercontent.com/JPking-ux/JPhub/main/JPhub_Pro.lua")
    end)
    
    if success then
        local loadSuccess, loadResult = pcall(loadstring, result)
        if loadSuccess then
            loadResult()
        else
            game.StarterGui:SetCore("SendNotification", {
                Title = "JPhub Pro";
                Text = "Erro ao carregar script!";
                Duration = 3;
            })
        end
    else
        game.StarterGui:SetCore("SendNotification", {
            Title = "JPhub Pro";
            Text = "Erro de conexão!";
            Duration = 3;
        })
    end
end

-- Verificação de segurança básica
if game.PlaceId and game:GetService("Players").LocalPlayer then
    loadJPhub()
else
    warn("JPhub Pro: Ambiente inválido")
end
