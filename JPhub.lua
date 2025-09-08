-- JPhub - Roblox Script Hub
-- Criado por JP

local JPhub = {}
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

-- Configurações
local Config = {
    Version = "1.0.0",
    Name = "JPhub",
    Creator = "JP",
    ToggleKey = Enum.KeyCode.RightShift
}

-- GUI Principal
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local TopBar = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local CloseButton = Instance.new("TextButton")
local TabContainer = Instance.new("Frame")
local ContentFrame = Instance.new("Frame")

-- Configurar GUI
ScreenGui.Name = "JPhub"
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Frame Principal
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
MainFrame.Size = UDim2.new(0, 600, 0, 400)
MainFrame.Active = true
MainFrame.Draggable = true

-- Barra Superior
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 30)

-- Título
Title.Name = "Title"
Title.Parent = TopBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 10, 0, 0)
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "JPhub v" .. Config.Version
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Botão Fechar
CloseButton.Name = "CloseButton"
CloseButton.Parent = TopBar
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -25, 0, 5)
CloseButton.Size = UDim2.new(0, 20, 0, 20)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 12

-- Container de Abas
TabContainer.Name = "TabContainer"
TabContainer.Parent = MainFrame
TabContainer.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TabContainer.BorderSizePixel = 0
TabContainer.Position = UDim2.new(0, 0, 0, 30)
TabContainer.Size = UDim2.new(0, 150, 1, -30)

-- Frame de Conteúdo
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ContentFrame.BorderSizePixel = 0
ContentFrame.Position = UDim2.new(0, 150, 0, 30)
ContentFrame.Size = UDim2.new(1, -150, 1, -30)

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
    TabButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    TabButton.BorderSizePixel = 0
    TabButton.Position = UDim2.new(0, 5, 0, 5 + (#Tabs * 35))
    TabButton.Size = UDim2.new(1, -10, 0, 30)
    TabButton.Font = Enum.Font.SourceSans
    TabButton.Text = Tab.Icon .. " " .. name
    TabButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    TabButton.TextSize = 14
    TabButton.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Frame do Conteúdo da Aba
    local TabFrame = Instance.new("ScrollingFrame")
    TabFrame.Name = name .. "Frame"
    TabFrame.Parent = ContentFrame
    TabFrame.BackgroundTransparency = 1
    TabFrame.BorderSizePixel = 0
    TabFrame.Size = UDim2.new(1, 0, 1, 0)
    TabFrame.ScrollBarThickness = 6
    TabFrame.Visible = false
    
    Tab.Button = TabButton
    Tab.Frame = TabFrame
    Tab.Elements = {}
    
    -- Função para alternar aba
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
        t.Button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    end
    
    tab.Frame.Visible = true
    tab.Button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    CurrentTab = tab
end

-- Funções para criar elementos
function JPhub:CreateButton(tab, text, callback)
    local Button = Instance.new("TextButton")
    Button.Name = text .. "Button"
    Button.Parent = tab.Frame
    Button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Button.BorderSizePixel = 0
    Button.Position = UDim2.new(0, 10, 0, 10 + (#tab.Elements * 40))
    Button.Size = UDim2.new(1, -20, 0, 30)
    Button.Font = Enum.Font.SourceSans
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 14
    
    Button.MouseButton1Click:Connect(callback)
    
    table.insert(tab.Elements, Button)
    tab.Frame.CanvasSize = UDim2.new(0, 0, 0, #tab.Elements * 40 + 10)
    
    return Button
end

function JPhub:CreateToggle(tab, text, default, callback)
    local Toggle = Instance.new("Frame")
    Toggle.Name = text .. "Toggle"
    Toggle.Parent = tab.Frame
    Toggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    Toggle.BorderSizePixel = 0
    Toggle.Position = UDim2.new(0, 10, 0, 10 + (#tab.Elements * 40))
    Toggle.Size = UDim2.new(1, -20, 0, 30)
    
    local Label = Instance.new("TextLabel")
    Label.Parent = Toggle
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.Size = UDim2.new(1, -50, 1, 0)
    Label.Font = Enum.Font.SourceSans
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 14
    Label.TextXAlignment = Enum.TextXAlignment.Left
    
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Parent = Toggle
    ToggleButton.BackgroundColor3 = default and Color3.fromRGB(85, 170, 85) or Color3.fromRGB(170, 85, 85)
    ToggleButton.BorderSizePixel = 0
    ToggleButton.Position = UDim2.new(1, -35, 0, 5)
    ToggleButton.Size = UDim2.new(0, 30, 0, 20)
    ToggleButton.Font = Enum.Font.SourceSans
    ToggleButton.Text = default and "ON" or "OFF"
    ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleButton.TextSize = 12
    
    local toggled = default
    
    ToggleButton.MouseButton1Click:Connect(function()
        toggled = not toggled
        ToggleButton.BackgroundColor3 = toggled and Color3.fromRGB(85, 170, 85) or Color3.fromRGB(170, 85, 85)
        ToggleButton.Text = toggled and "ON" or "OFF"
        callback(toggled)
    end)
    
    table.insert(tab.Elements, Toggle)
    tab.Frame.CanvasSize = UDim2.new(0, 0, 0, #tab.Elements * 40 + 10)
    
    return Toggle
end

-- Funcionalidades do Script
local ScriptFunctions = {}

-- ESP Functions
function ScriptFunctions.PlayerESP(enabled)
    if enabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Players.LocalPlayer and player.Character then
                local highlight = Instance.new("Highlight")
                highlight.Parent = player.Character
                highlight.FillColor = Color3.fromRGB(255, 0, 0)
                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                highlight.FillTransparency = 0.5
            end
        end
    else
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character then
                local highlight = player.Character:FindFirstChild("Highlight")
                if highlight then
                    highlight:Destroy()
                end
            end
        end
    end
end

-- Speed Functions
function ScriptFunctions.SetSpeed(speed)
    local character = Players.LocalPlayer.Character
    if character and character:FindFirstChild("Humanoid") then
        character.Humanoid.WalkSpeed = speed
    end
end

-- Jump Functions
function ScriptFunctions.SetJumpPower(power)
    local character = Players.LocalPlayer.Character
    if character and character:FindFirstChild("Humanoid") then
        character.Humanoid.JumpPower = power
    end
end

-- Fly Functions
local flying = false
local flySpeed = 50
local bodyVelocity = nil
local bodyAngularVelocity = nil

function ScriptFunctions.ToggleFly(enabled)
    local character = Players.LocalPlayer.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    
    flying = enabled
    
    if flying then
        local rootPart = character.HumanoidRootPart
        
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = rootPart
        
        bodyAngularVelocity = Instance.new("BodyAngularVelocity")
        bodyAngularVelocity.MaxTorque = Vector3.new(4000, 4000, 4000)
        bodyAngularVelocity.AngularVelocity = Vector3.new(0, 0, 0)
        bodyAngularVelocity.Parent = rootPart
        
        -- Controles de voo
        local connection
        connection = RunService.Heartbeat:Connect(function()
            if not flying then
                connection:Disconnect()
                return
            end
            
            local camera = workspace.CurrentCamera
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
            
            bodyVelocity.Velocity = moveVector * flySpeed
        end)
    else
        if bodyVelocity then bodyVelocity:Destroy() end
        if bodyAngularVelocity then bodyAngularVelocity:Destroy() end
    end
end

-- Criar Abas
local MainTab = JPhub:CreateTab("Principal", "🏠")
local PlayerTab = JPhub:CreateTab("Player", "👤")
local VisualTab = JPhub:CreateTab("Visual", "👁️")
local MiscTab = JPhub:CreateTab("Misc", "⚙️")

-- Aba Principal
JPhub:CreateButton(MainTab, "Informações do Script", function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "JPhub";
        Text = "Versão " .. Config.Version .. " por " .. Config.Creator;
        Duration = 3;
    })
end)

-- Aba Player
JPhub:CreateButton(PlayerTab, "Speed 50", function()
    ScriptFunctions.SetSpeed(50)
end)

JPhub:CreateButton(PlayerTab, "Speed 100", function()
    ScriptFunctions.SetSpeed(100)
end)

JPhub:CreateButton(PlayerTab, "Reset Speed", function()
    ScriptFunctions.SetSpeed(16)
end)

JPhub:CreateButton(PlayerTab, "Jump Power 100", function()
    ScriptFunctions.SetJumpPower(100)
end)

JPhub:CreateButton(PlayerTab, "Reset Jump", function()
    ScriptFunctions.SetJumpPower(50)
end)

JPhub:CreateToggle(PlayerTab, "Fly", false, function(enabled)
    ScriptFunctions.ToggleFly(enabled)
end)

-- Aba Visual
JPhub:CreateToggle(VisualTab, "Player ESP", false, function(enabled)
    ScriptFunctions.PlayerESP(enabled)
end)

-- Aba Misc
JPhub:CreateButton(MiscTab, "Rejoin Server", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, Players.LocalPlayer)
end)

JPhub:CreateButton(MiscTab, "Copy Game ID", function()
    setclipboard(tostring(game.PlaceId))
    game.StarterGui:SetCore("SendNotification", {
        Title = "JPhub";
        Text = "Game ID copiado!";
        Duration = 2;
    })
end)

-- Eventos
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Toggle do GUI
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Config.ToggleKey then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

-- Notificação de carregamento
game.StarterGui:SetCore("SendNotification", {
    Title = "JPhub";
    Text = "Script carregado com sucesso! Pressione " .. Config.ToggleKey.Name .. " para abrir/fechar";
    Duration = 5;
})

return JPhub
