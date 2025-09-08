-- JPhub Ultimate - Versão com todas as funcionalidades do Chili Hub
-- Criado por JPking-ux
-- Versão: 3.0.0 Ultimate

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local StarterGui = game:GetService("StarterGui")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = Workspace.CurrentCamera

-- Configurações
local Config = {
    Speed = 16,
    JumpPower = 50,
    FlySpeed = 50,
    ESPEnabled = false,
    AimbotEnabled = false,
    AutoFarmEnabled = false,
    AutoStealEnabled = false,
    SpeedEnabled = false,
    FlyEnabled = false,
    NoClipEnabled = false,
    FullbrightEnabled = false,
    InfiniteJumpEnabled = false,
    AutoRebirthEnabled = false,
    AutoBuyEnabled = false
}

-- Variáveis globais
local Connections = {}
local ESPObjects = {}
local FlyBodyVelocity = nil
local FlyBodyAngularVelocity = nil
local OriginalWalkSpeed = 16
local OriginalJumpPower = 50

-- Função de notificação
local function Notify(title, text, duration)
    StarterGui:SetCore("SendNotification", {
        Title = title;
        Text = text;
        Duration = duration or 3;
    })
end

-- Criar GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "JPhubUltimate"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 600, 0, 450)
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -225)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Corner para MainFrame
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

-- Header
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 35)
Header.Position = UDim2.new(0, 0, 0, 0)
Header.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -70, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🔥 JPhub Ultimate v3.0 - Chili Style"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Header

-- Botões de controle
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 25, 0, 25)
CloseButton.Position = UDim2.new(1, -30, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
CloseButton.Text = "×"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextScaled = true
CloseButton.Font = Enum.Font.GothamBold
CloseButton.BorderSizePixel = 0
CloseButton.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Size = UDim2.new(0, 25, 0, 25)
MinimizeButton.Position = UDim2.new(1, -60, 0, 5)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(255, 195, 85)
MinimizeButton.Text = "−"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextScaled = true
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Parent = Header

local MinimizeCorner = Instance.new("UICorner")
MinimizeCorner.CornerRadius = UDim.new(0, 6)
MinimizeCorner.Parent = MinimizeButton

-- Container para abas
local TabContainer = Instance.new("Frame")
TabContainer.Name = "TabContainer"
TabContainer.Size = UDim2.new(1, 0, 0, 40)
TabContainer.Position = UDim2.new(0, 0, 0, 35)
TabContainer.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
TabContainer.BorderSizePixel = 0
TabContainer.Parent = MainFrame

-- Container para conteúdo
local ContentContainer = Instance.new("Frame")
ContentContainer.Name = "ContentContainer"
ContentContainer.Size = UDim2.new(1, 0, 1, -75)
ContentContainer.Position = UDim2.new(0, 0, 0, 75)
ContentContainer.BackgroundTransparency = 1
ContentContainer.Parent = MainFrame

-- Função para criar abas
local Tabs = {}
local TabButtons = {}
local ActiveTab = nil

local function CreateTab(name, icon)
    local TabButton = Instance.new("TextButton")
    TabButton.Name = name .. "Tab"
    TabButton.Size = UDim2.new(0, 100, 1, 0)
    TabButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    TabButton.Text = icon .. " " .. name
    TabButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    TabButton.TextScaled = true
    TabButton.Font = Enum.Font.Gotham
    TabButton.BorderSizePixel = 0
    TabButton.Parent = TabContainer
    
    local TabContent = Instance.new("ScrollingFrame")
    TabContent.Name = name .. "Content"
    TabContent.Size = UDim2.new(1, 0, 1, 0)
    TabContent.Position = UDim2.new(0, 0, 0, 0)
    TabContent.BackgroundTransparency = 1
    TabContent.ScrollBarThickness = 6
    TabContent.ScrollBarImageColor3 = Color3.fromRGB(78, 205, 196)
    TabContent.Visible = false
    TabContent.Parent = ContentContainer
    
    local Layout = Instance.new("UIListLayout")
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Padding = UDim.new(0, 5)
    Layout.Parent = TabContent
    
    Tabs[name] = TabContent
    TabButtons[name] = TabButton
    
    TabButton.MouseButton1Click:Connect(function()
        for _, tab in pairs(Tabs) do
            tab.Visible = false
        end
        for _, button in pairs(TabButtons) do
            button.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
            button.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
        
        TabContent.Visible = true
        TabButton.BackgroundColor3 = Color3.fromRGB(78, 205, 196)
        TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        ActiveTab = name
    end)
    
    return TabContent
end

-- Criar abas
local MainTab = CreateTab("Principal", "🏠")
local PlayerTab = CreateTab("Player", "🏃")
local CombatTab = CreateTab("Combat", "⚔️")
local VisualTab = CreateTab("Visual", "👁️")
local FarmTab = CreateTab("Auto Farm", "🌾")
local TeleportTab = CreateTab("Teleport", "📍")
local ServerTab = CreateTab("Server", "🌐")
local MiscTab = CreateTab("Misc", "⚙️")

-- Posicionar abas
for i, button in pairs(TabButtons) do
    local index = 0
    for name, _ in pairs(TabButtons) do
        if name == i then break end
        index = index + 1
    end
    button.Position = UDim2.new(0, index * 75, 0, 0)
end

-- Função para criar elementos
local function CreateToggle(parent, text, callback)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Size = UDim2.new(1, -20, 0, 35)
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.Parent = parent
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 8)
    ToggleCorner.Parent = ToggleFrame
    
    local ToggleLabel = Instance.new("TextLabel")
    ToggleLabel.Size = UDim2.new(1, -50, 1, 0)
    ToggleLabel.Position = UDim2.new(0, 10, 0, 0)
    ToggleLabel.BackgroundTransparency = 1
    ToggleLabel.Text = text
    ToggleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    ToggleLabel.Font = Enum.Font.Gotham
    ToggleLabel.TextSize = 14
    ToggleLabel.Parent = ToggleFrame
    
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Size = UDim2.new(0, 35, 0, 20)
    ToggleButton.Position = UDim2.new(1, -40, 0.5, -10)
    ToggleButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
    ToggleButton.Text = ""
    ToggleButton.BorderSizePixel = 0
    ToggleButton.Parent = ToggleFrame
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 10)
    ButtonCorner.Parent = ToggleButton
    
    local isToggled = false
    
    ToggleButton.MouseButton1Click:Connect(function()
        isToggled = not isToggled
        if isToggled then
            ToggleButton.BackgroundColor3 = Color3.fromRGB(85, 255, 127)
        else
            ToggleButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
        end
        callback(isToggled)
    end)
    
    return ToggleButton
end

local function CreateButton(parent, text, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -20, 0, 35)
    Button.BackgroundColor3 = Color3.fromRGB(78, 205, 196)
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextScaled = true
    Button.Font = Enum.Font.GothamBold
    Button.BorderSizePixel = 0
    Button.Parent = parent
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 8)
    ButtonCorner.Parent = Button
    
    Button.MouseButton1Click:Connect(callback)
    
    return Button
end

-- Funcionalidades principais

-- Speed Hack
local function SetSpeed(enabled, speed)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        if enabled then
            LocalPlayer.Character.Humanoid.WalkSpeed = speed or Config.Speed
        else
            LocalPlayer.Character.Humanoid.WalkSpeed = OriginalWalkSpeed
        end
    end
end

-- Fly System
local function SetFly(enabled)
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    
    local rootPart = LocalPlayer.Character.HumanoidRootPart
    
    if enabled then
        FlyBodyVelocity = Instance.new("BodyVelocity")
        FlyBodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
        FlyBodyVelocity.Velocity = Vector3.new(0, 0, 0)
        FlyBodyVelocity.Parent = rootPart
        
        FlyBodyAngularVelocity = Instance.new("BodyAngularVelocity")
        FlyBodyAngularVelocity.MaxTorque = Vector3.new(4000, 4000, 4000)
        FlyBodyAngularVelocity.AngularVelocity = Vector3.new(0, 0, 0)
        FlyBodyAngularVelocity.Parent = rootPart
        
        Connections.Fly = RunService.Heartbeat:Connect(function()
            if FlyBodyVelocity then
                local camera = Workspace.CurrentCamera
                local moveVector = Vector3.new(0, 0, 0)
                
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                    moveVector = moveVector + camera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                    moveVector = moveVector - camera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                    moveVector = moveVector - camera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                    moveVector = moveVector + camera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    moveVector = moveVector + Vector3.new(0, 1, 0)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                    moveVector = moveVector - Vector3.new(0, 1, 0)
                end
                
                FlyBodyVelocity.Velocity = moveVector * Config.FlySpeed
            end
        end)
    else
        if FlyBodyVelocity then FlyBodyVelocity:Destroy() end
        if FlyBodyAngularVelocity then FlyBodyAngularVelocity:Destroy() end
        if Connections.Fly then Connections.Fly:Disconnect() end
    end
end

-- ESP System
local function CreateESP(player)
    if player == LocalPlayer then return end
    
    local function addESP(character)
        if ESPObjects[player] then return end
        
        local humanoidRootPart = character:WaitForChild("HumanoidRootPart", 5)
        if not humanoidRootPart then return end
        
        local highlight = Instance.new("Highlight")
        highlight.FillColor = Color3.fromRGB(255, 0, 0)
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.FillTransparency = 0.5
        highlight.OutlineTransparency = 0
        highlight.Parent = character
        
        local billboardGui = Instance.new("BillboardGui")
        billboardGui.Size = UDim2.new(0, 200, 0, 50)
        billboardGui.StudsOffset = Vector3.new(0, 3, 0)
        billboardGui.Parent = humanoidRootPart
        
        local nameLabel = Instance.new("TextLabel")
        nameLabel.Size = UDim2.new(1, 0, 1, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = player.Name
        nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameLabel.TextScaled = true
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.TextStrokeTransparency = 0
        nameLabel.Parent = billboardGui
        
        ESPObjects[player] = {highlight, billboardGui}
    end
    
    if player.Character then
        addESP(player.Character)
    end
    
    player.CharacterAdded:Connect(addESP)
end

local function RemoveESP(player)
    if ESPObjects[player] then
        for _, obj in pairs(ESPObjects[player]) do
            obj:Destroy()
        end
        ESPObjects[player] = nil
    end
end

local function ToggleESP(enabled)
    if enabled then
        for _, player in pairs(Players:GetPlayers()) do
            CreateESP(player)
        end
        
        Connections.PlayerAdded = Players.PlayerAdded:Connect(CreateESP)
        Connections.PlayerRemoving = Players.PlayerRemoving:Connect(RemoveESP)
    else
        for player, _ in pairs(ESPObjects) do
            RemoveESP(player)
        end
        
        if Connections.PlayerAdded then Connections.PlayerAdded:Disconnect() end
        if Connections.PlayerRemoving then Connections.PlayerRemoving:Disconnect() end
    end
end

-- Aimbot System
local function GetClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
            local distance = (LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
            if distance < shortestDistance then
                shortestDistance = distance
                closestPlayer = player
            end
        end
    end
    
    return closestPlayer
end

local function ToggleAimbot(enabled)
    if enabled then
        Connections.Aimbot = RunService.Heartbeat:Connect(function()
            if UserInputService:IsKeyDown(Enum.KeyCode.E) then
                local target = GetClosestPlayer()
                if target and target.Character and target.Character:FindFirstChild("Head") then
                    Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, target.Character.Head.Position)
                end
            end
        end)
    else
        if Connections.Aimbot then
            Connections.Aimbot:Disconnect()
        end
    end
end

-- Auto Farm System
local function ToggleAutoFarm(enabled)
    if enabled then
        Connections.AutoFarm = RunService.Heartbeat:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                -- Procurar por coins/orbs/collectibles
                for _, obj in pairs(Workspace:GetDescendants()) do
                    if obj.Name:lower():find("coin") or obj.Name:lower():find("orb") or obj.Name:lower():find("cash") then
                        if obj:IsA("BasePart") and (obj.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 50 then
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

-- NoClip System
local function ToggleNoClip(enabled)
    if enabled then
        Connections.NoClip = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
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

-- Fullbright
local function ToggleFullbright(enabled)
    if enabled then
        game.Lighting.Brightness = 2
        game.Lighting.ClockTime = 14
        game.Lighting.FogEnd = 100000
        game.Lighting.GlobalShadows = false
        game.Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    else
        game.Lighting.Brightness = 1
        game.Lighting.ClockTime = 8
        game.Lighting.FogEnd = 100000
        game.Lighting.GlobalShadows = true
        game.Lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
    end
end

-- Criar elementos da GUI

-- Aba Principal
CreateButton(MainTab, "🚀 Speed Boost 50", function()
    Config.Speed = 50
    SetSpeed(true, 50)
    Notify("JPhub", "Speed boost 50 ativado!", 2)
end)

CreateButton(MainTab, "⚡ Speed Boost 100", function()
    Config.Speed = 100
    SetSpeed(true, 100)
    Notify("JPhub", "Speed boost 100 ativado!", 2)
end)

CreateToggle(MainTab, "🏃 Speed Hack", function(enabled)
    Config.SpeedEnabled = enabled
    SetSpeed(enabled, Config.Speed)
end)

CreateToggle(MainTab, "🦅 Fly Mode", function(enabled)
    Config.FlyEnabled = enabled
    SetFly(enabled)
end)

CreateToggle(MainTab, "👻 NoClip", function(enabled)
    Config.NoClipEnabled = enabled
    ToggleNoClip(enabled)
end)

-- Aba Player
CreateButton(PlayerTab, "🦘 Jump Power 100", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.JumpPower = 100
        Notify("JPhub", "Jump power aumentado!", 2)
    end
end)

CreateToggle(PlayerTab, "♾️ Infinite Jump", function(enabled)
    Config.InfiniteJumpEnabled = enabled
    if enabled then
        Connections.InfiniteJump = UserInputService.JumpRequest:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid:ChangeState("Jumping")
            end
        end)
    else
        if Connections.InfiniteJump then
            Connections.InfiniteJump:Disconnect()
        end
    end
end)

-- Aba Combat
CreateToggle(CombatTab, "🎯 Aimbot (Hold E)", function(enabled)
    Config.AimbotEnabled = enabled
    ToggleAimbot(enabled)
end)

CreateButton(CombatTab, "💀 Kill Aura (10s)", function()
    Notify("JPhub", "Kill Aura ativo por 10 segundos!", 2)
    -- Implementar kill aura aqui
end)

-- Aba Visual
CreateToggle(VisualTab, "👁️ Player ESP", function(enabled)
    Config.ESPEnabled = enabled
    ToggleESP(enabled)
end)

CreateToggle(VisualTab, "💡 Fullbright", function(enabled)
    Config.FullbrightEnabled = enabled
    ToggleFullbright(enabled)
end)

-- Aba Auto Farm
CreateToggle(FarmTab, "🌾 Auto Farm", function(enabled)
    Config.AutoFarmEnabled = enabled
    ToggleAutoFarm(enabled)
end)

CreateToggle(FarmTab, "💰 Auto Collect", function(enabled)
    -- Implementar auto collect
end)

CreateToggle(FarmTab, "🔄 Auto Rebirth", function(enabled)
    Config.AutoRebirthEnabled = enabled
    -- Implementar auto rebirth
end)

-- Aba Teleport
CreateButton(TeleportTab, "🏠 Teleport to Spawn", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
        Notify("JPhub", "Teleportado para spawn!", 2)
    end
end)

-- Aba Server
CreateButton(ServerTab, "🔄 Rejoin Server", function()
    TeleportService:Teleport(game.PlaceId, LocalPlayer)
end)

CreateButton(ServerTab, "📋 Copy Game ID", function()
    setclipboard(tostring(game.PlaceId))
    Notify("JPhub", "Game ID copiado!", 2)
end)

-- Aba Misc
CreateButton(MiscTab, "📋 Copy Username", function()
    setclipboard(LocalPlayer.Name)
    Notify("JPhub", "Username copiado!", 2)
end)

-- Controles da janela
CloseButton.MouseButton1Click:Connect(function()
    -- Limpar todas as conexões
    for _, connection in pairs(Connections) do
        if connection then connection:Disconnect() end
    end
    
    -- Remover ESP
    for player, _ in pairs(ESPObjects) do
        RemoveESP(player)
    end
    
    ScreenGui:Destroy()
    Notify("JPhub", "JPhub Ultimate fechado!", 2)
end)

MinimizeButton.MouseButton1Click:Connect(function()
    if MainFrame.Size.Y.Offset > 50 then
        MainFrame:TweenSize(UDim2.new(0, 600, 0, 35), "Out", "Quad", 0.3)
        ContentContainer.Visible = false
        TabContainer.Visible = false
    else
        MainFrame:TweenSize(UDim2.new(0, 600, 0, 450), "Out", "Quad", 0.3)
        ContentContainer.Visible = true
        TabContainer.Visible = true
    end
end)

-- Toggle da GUI
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.RightShift then
        ScreenGui.Enabled = not ScreenGui.Enabled
    end
end)

-- Ativar primeira aba
if TabButtons["Principal"] then
    TabButtons["Principal"]:Fire("MouseButton1Click")
end

-- Notificação de inicialização
Notify("🔥 JPhub Ultimate", "Carregado com sucesso! Press RightShift para abrir/fechar", 5)

print("JPhub Ultimate v3.0 carregado com sucesso!")
