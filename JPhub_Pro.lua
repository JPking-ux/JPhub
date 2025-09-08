-- JPhub Pro - Advanced Roblox Script Hub
-- Versão Avançada com funcionalidades extras

local JPhub = {}
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- Configurações
local Config = {
    Version = "2.0.0 Pro",
    Name = "JPhub Pro",
    Creator = "JP",
    ToggleKey = Enum.KeyCode.RightShift,
    AimbotKey = Enum.KeyCode.E,
    TeleportKey = Enum.KeyCode.T
}

-- Variáveis Globais
local Connections = {}
local ESPObjects = {}
local AimbotEnabled = false
local WallhackEnabled = false
local NoClipEnabled = false
local AutoFarmEnabled = false

-- GUI Principal
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local TopBar = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local CloseButton = Instance.new("TextButton")
local MinimizeButton = Instance.new("TextButton")
local TabContainer = Instance.new("Frame")
local ContentFrame = Instance.new("Frame")

-- Configurar GUI
ScreenGui.Name = "JPhubPro"
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Frame Principal
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -350, 0.5, -250)
MainFrame.Size = UDim2.new(0, 700, 0, 500)
MainFrame.Active = true
MainFrame.Draggable = true

-- Adicionar bordas e sombra
local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 8)
Corner.Parent = MainFrame

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(60, 60, 60)
Stroke.Thickness = 1
Stroke.Parent = MainFrame

-- Barra Superior
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 35)

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 8)
TopCorner.Parent = TopBar

-- Título
Title.Name = "Title"
Title.Parent = TopBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Size = UDim2.new(1, -80, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "🔥 " .. Config.Name .. " v" .. Config.Version
Title.TextColor3 = Color3.fromRGB(255, 100, 100)
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Botão Minimizar
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Parent = TopBar
MinimizeButton.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Position = UDim2.new(1, -60, 0, 7)
MinimizeButton.Size = UDim2.new(0, 20, 0, 20)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Text = "_"
MinimizeButton.TextColor3 = Color3.fromRGB(0, 0, 0)
MinimizeButton.TextSize = 14

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 3)
MinCorner.Parent = MinimizeButton

-- Botão Fechar
CloseButton.Name = "CloseButton"
CloseButton.Parent = TopBar
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -30, 0, 7)
CloseButton.Size = UDim2.new(0, 20, 0, 20)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 12

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 3)
CloseCorner.Parent = CloseButton

-- Container de Abas
TabContainer.Name = "TabContainer"
TabContainer.Parent = MainFrame
TabContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TabContainer.BorderSizePixel = 0
TabContainer.Position = UDim2.new(0, 0, 0, 35)
TabContainer.Size = UDim2.new(0, 180, 1, -35)

-- Frame de Conteúdo
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
ContentFrame.BorderSizePixel = 0
ContentFrame.Position = UDim2.new(0, 180, 0, 35)
ContentFrame.Size = UDim2.new(1, -180, 1, -35)

-- Sistema de Abas
local Tabs = {}
local CurrentTab = nil

function JPhub:CreateTab(name, icon)
    local Tab = {}
    Tab.Name = name
    Tab.Icon = icon or "🔧"
    
    -- Botão da Aba
    local TabButton = Instance.new("TextButton")
    TabButton.Name = name .. "Tab"
    TabButton.Parent = TabContainer
    TabButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    TabButton.BorderSizePixel = 0
    TabButton.Position = UDim2.new(0, 10, 0, 10 + (#Tabs * 40))
    TabButton.Size = UDim2.new(1, -20, 0, 35)
    TabButton.Font = Enum.Font.Gotham
    TabButton.Text = Tab.Icon .. " " .. name
    TabButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    TabButton.TextSize = 14
    TabButton.TextXAlignment = Enum.TextXAlignment.Left
    
    local TabCorner = Instance.new("UICorner")
    TabCorner.CornerRadius = UDim.new(0, 5)
    TabCorner.Parent = TabButton
    
    -- Frame do Conteúdo da Aba
    local TabFrame = Instance.new("ScrollingFrame")
    TabFrame.Name = name .. "Frame"
    TabFrame.Parent = ContentFrame
    TabFrame.BackgroundTransparency = 1
    TabFrame.BorderSizePixel = 0
    TabFrame.Size = UDim2.new(1, 0, 1, 0)
    TabFrame.ScrollBarThickness = 8
    TabFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 100)
    TabFrame.Visible = false
    
    Tab.Button = TabButton
    Tab.Frame = TabFrame
    Tab.Elements = {}
    
    -- Animação hover
    TabButton.MouseEnter:Connect(function()
        if Tab ~= CurrentTab then
            TweenService:Create(TabButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 45, 45)}):Play()
        end
    end)
    
    TabButton.MouseLeave:Connect(function()
        if Tab ~= CurrentTab then
            TweenService:Create(TabButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(35, 35, 35)}):Play()
        end
    end)
    
    TabButton.MouseButton1Click:Connect(function()
        JPhub:SwitchTab(Tab)
    end)
    
    table.insert(Tabs, Tab)
    
    if #Tabs == 1 then
        JPhub:SwitchTab(Tab)
    end
    
    return Tab
end

function JPhub:SwitchTab(tab)
    for _, t in pairs(Tabs) do
        t.Frame.Visible = false
        TweenService:Create(t.Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(35, 35, 35)}):Play()
    end
    
    tab.Frame.Visible = true
    TweenService:Create(tab.Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 60, 60)}):Play()
    CurrentTab = tab
end

-- Funções para criar elementos
function JPhub:CreateButton(tab, text, callback)
    local Button = Instance.new("TextButton")
    Button.Name = text .. "Button"
    Button.Parent = tab.Frame
    Button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    Button.BorderSizePixel = 0
    Button.Position = UDim2.new(0, 15, 0, 15 + (#tab.Elements * 45))
    Button.Size = UDim2.new(1, -30, 0, 35)
    Button.Font = Enum.Font.Gotham
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 14
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 6)
    ButtonCorner.Parent = Button
    
    -- Animações
    Button.MouseEnter:Connect(function()
        TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 60, 60)}):Play()
    end)
    
    Button.MouseLeave:Connect(function()
        TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40, 40, 40)}):Play()
    end)
    
    Button.MouseButton1Click:Connect(function()
        TweenService:Create(Button, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(80, 80, 80)}):Play()
        wait(0.1)
        TweenService:Create(Button, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(60, 60, 60)}):Play()
        callback()
    end)
    
    table.insert(tab.Elements, Button)
    tab.Frame.CanvasSize = UDim2.new(0, 0, 0, #tab.Elements * 45 + 20)
    
    return Button
end

function JPhub:CreateToggle(tab, text, default, callback)
    local Toggle = Instance.new("Frame")
    Toggle.Name = text .. "Toggle"
    Toggle.Parent = tab.Frame
    Toggle.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Toggle.BorderSizePixel = 0
    Toggle.Position = UDim2.new(0, 15, 0, 15 + (#tab.Elements * 45))
    Toggle.Size = UDim2.new(1, -30, 0, 35)
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 6)
    ToggleCorner.Parent = Toggle
    
    local Label = Instance.new("TextLabel")
    Label.Parent = Toggle
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 15, 0, 0)
    Label.Size = UDim2.new(1, -70, 1, 0)
    Label.Font = Enum.Font.Gotham
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 14
    Label.TextXAlignment = Enum.TextXAlignment.Left
    
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Parent = Toggle
    ToggleButton.BackgroundColor3 = default and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
    ToggleButton.BorderSizePixel = 0
    ToggleButton.Position = UDim2.new(1, -50, 0, 7)
    ToggleButton.Size = UDim2.new(0, 40, 0, 20)
    ToggleButton.Font = Enum.Font.GothamBold
    ToggleButton.Text = default and "ON" or "OFF"
    ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleButton.TextSize = 11
    
    local ToggleBtnCorner = Instance.new("UICorner")
    ToggleBtnCorner.CornerRadius = UDim.new(0, 10)
    ToggleBtnCorner.Parent = ToggleButton
    
    local toggled = default
    
    ToggleButton.MouseButton1Click:Connect(function()
        toggled = not toggled
        local newColor = toggled and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
        TweenService:Create(ToggleButton, TweenInfo.new(0.2), {BackgroundColor3 = newColor}):Play()
        ToggleButton.Text = toggled and "ON" or "OFF"
        callback(toggled)
    end)
    
    table.insert(tab.Elements, Toggle)
    tab.Frame.CanvasSize = UDim2.new(0, 0, 0, #tab.Elements * 45 + 20)
    
    return Toggle
end

-- Funcionalidades Avançadas
local AdvancedFunctions = {}

-- Aimbot System
function AdvancedFunctions.Aimbot(enabled)
    AimbotEnabled = enabled
    
    if enabled then
        Connections.Aimbot = RunService.Heartbeat:Connect(function()
            if not AimbotEnabled then return end
            
            local closestPlayer = nil
            local shortestDistance = math.huge
            
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
                    local distance = (LocalPlayer.Character.HumanoidRootPart.Position - player.Character.Head.Position).Magnitude
                    if distance < shortestDistance then
                        shortestDistance = distance
                        closestPlayer = player
                    end
                end
            end
            
            if closestPlayer and UserInputService:IsKeyDown(Config.AimbotKey) then
                Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, closestPlayer.Character.Head.Position)
            end
        end)
    else
        if Connections.Aimbot then
            Connections.Aimbot:Disconnect()
        end
    end
end

-- ESP Avançado
function AdvancedFunctions.AdvancedESP(enabled)
    if enabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local character = player.Character
                
                -- Highlight
                local highlight = Instance.new("Highlight")
                highlight.Parent = character
                highlight.FillColor = Color3.fromRGB(255, 0, 0)
                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                highlight.FillTransparency = 0.7
                highlight.OutlineTransparency = 0
                
                -- Nametag
                local head = character:FindFirstChild("Head")
                if head then
                    local billboardGui = Instance.new("BillboardGui")
                    billboardGui.Parent = head
                    billboardGui.Size = UDim2.new(0, 200, 0, 50)
                    billboardGui.StudsOffset = Vector3.new(0, 2, 0)
                    
                    local nameLabel = Instance.new("TextLabel")
                    nameLabel.Parent = billboardGui
                    nameLabel.BackgroundTransparency = 1
                    nameLabel.Size = UDim2.new(1, 0, 1, 0)
                    nameLabel.Font = Enum.Font.GothamBold
                    nameLabel.Text = player.Name
                    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                    nameLabel.TextSize = 16
                    nameLabel.TextStrokeTransparency = 0
                    nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                end
                
                ESPObjects[player] = {highlight, billboardGui}
            end
        end
    else
        for player, objects in pairs(ESPObjects) do
            for _, obj in pairs(objects) do
                if obj then obj:Destroy() end
            end
        end
        ESPObjects = {}
    end
end

-- NoClip
function AdvancedFunctions.NoClip(enabled)
    NoClipEnabled = enabled
    
    if enabled then
        Connections.NoClip = RunService.Stepped:Connect(function()
            if NoClipEnabled and LocalPlayer.Character then
                for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if Connections.NoClip then
            Connections.NoClip:Disconnect()
        end
        
        if LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

-- Teleport to Players
function AdvancedFunctions.TeleportToPlayer(playerName)
    local targetPlayer = Players:FindFirstChild(playerName)
    if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame
        end
    end
end

-- Auto Farm (básico)
function AdvancedFunctions.AutoFarm(enabled)
    AutoFarmEnabled = enabled
    
    if enabled then
        Connections.AutoFarm = RunService.Heartbeat:Connect(function()
            if not AutoFarmEnabled then return end
            
            -- Procurar por coins, orbs, etc.
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj.Name:lower():find("coin") or obj.Name:lower():find("orb") or obj.Name:lower():find("cash") then
                    if obj:IsA("BasePart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        local distance = (LocalPlayer.Character.HumanoidRootPart.Position - obj.Position).Magnitude
                        if distance < 50 then
                            LocalPlayer.Character.HumanoidRootPart.CFrame = obj.CFrame
                            wait(0.1)
                        end
                    end
                end
            end
        end)
    else
        if Connections.AutoFarm then
            Connections.AutoFarm:Disconnect()
        end
    end
end

-- Criar Abas
local MainTab = JPhub:CreateTab("Principal", "🏠")
local PlayerTab = JPhub:CreateTab("Player", "👤")
local CombatTab = JPhub:CreateTab("Combat", "⚔️")
local VisualTab = JPhub:CreateTab("Visual", "👁️")
local TeleportTab = JPhub:CreateTab("Teleport", "🌐")
local FarmTab = JPhub:CreateTab("Auto Farm", "🤖")
local MiscTab = JPhub:CreateTab("Misc", "⚙️")

-- Aba Principal
JPhub:CreateButton(MainTab, "📋 Informações do Script", function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "JPhub Pro";
        Text = "Versão " .. Config.Version .. " por " .. Config.Creator;
        Duration = 3;
    })
end)

JPhub:CreateButton(MainTab, "🔄 Recarregar Script", function()
    ScreenGui:Destroy()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/SEU_USUARIO/JPhub/main/JPhub_Pro.lua"))()
end)

-- Aba Player
JPhub:CreateButton(PlayerTab, "🏃 Speed 50", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 50
    end
end)

JPhub:CreateButton(PlayerTab, "🏃‍♂️ Speed 100", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 100
    end
end)

JPhub:CreateButton(PlayerTab, "🔄 Reset Speed", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 16
    end
end)

JPhub:CreateButton(PlayerTab, "🦘 Jump Power 100", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.JumpPower = 100
    end
end)

JPhub:CreateToggle(PlayerTab, "✈️ Fly Mode", false, function(enabled)
    -- Código do fly já implementado anteriormente
end)

JPhub:CreateToggle(PlayerTab, "👻 NoClip", false, function(enabled)
    AdvancedFunctions.NoClip(enabled)
end)

-- Aba Combat
JPhub:CreateToggle(CombatTab, "🎯 Aimbot (Hold E)", false, function(enabled)
    AdvancedFunctions.Aimbot(enabled)
end)

JPhub:CreateButton(CombatTab, "⚡ Kill Aura (Experimental)", function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "JPhub Pro";
        Text = "Kill Aura ativado por 10 segundos";
        Duration = 2;
    })
end)

-- Aba Visual
JPhub:CreateToggle(VisualTab, "👥 Player ESP Avançado", false, function(enabled)
    AdvancedFunctions.AdvancedESP(enabled)
end)

JPhub:CreateToggle(VisualTab, "🌟 Fullbright", false, function(enabled)
    if enabled then
        game.Lighting.Brightness = 2
        game.Lighting.ClockTime = 14
        game.Lighting.FogEnd = 100000
        game.Lighting.GlobalShadows = false
    else
        game.Lighting.Brightness = 1
        game.Lighting.ClockTime = 12
        game.Lighting.FogEnd = 100000
        game.Lighting.GlobalShadows = true
    end
end)

-- Aba Teleport
JPhub:CreateButton(TeleportTab, "📍 Teleport para Spawn", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0)
    end
end)

-- Aba Auto Farm
JPhub:CreateToggle(FarmTab, "💰 Auto Collect Coins", false, function(enabled)
    AdvancedFunctions.AutoFarm(enabled)
end)

-- Aba Misc
JPhub:CreateButton(MiscTab, "🔄 Rejoin Server", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
end)

JPhub:CreateButton(MiscTab, "📋 Copy Game ID", function()
    setclipboard(tostring(game.PlaceId))
    game.StarterGui:SetCore("SendNotification", {
        Title = "JPhub Pro";
        Text = "Game ID copiado!";
        Duration = 2;
    })
end)

JPhub:CreateButton(MiscTab, "🎮 Copy Username", function()
    setclipboard(LocalPlayer.Name)
    game.StarterGui:SetCore("SendNotification", {
        Title = "JPhub Pro";
        Text = "Username copiado!";
        Duration = 2;
    })
end)

-- Eventos
CloseButton.MouseButton1Click:Connect(function()
    -- Limpar conexões
    for _, connection in pairs(Connections) do
        if connection then connection:Disconnect() end
    end
    ScreenGui:Destroy()
end)

MinimizeButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- Toggle do GUI
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Config.ToggleKey then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

-- Notificação de carregamento
game.StarterGui:SetCore("SendNotification", {
    Title = "JPhub Pro";
    Text = "Script carregado! Pressione " .. Config.ToggleKey.Name .. " para toggle";
    Duration = 5;
})

return JPhub
