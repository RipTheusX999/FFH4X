-- FFH4X ROBLOX FIRE 🤣 | DEFINITIVE EDITION
-- BY: CAUA.XITER77
-- Versão Final: Aimbot + ESP + Team Check + FPS Boost + Name VIP Refinado

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "FFH4X ROBLOX FIRE 🤣 | BY: CAUA.XITER77",
   LoadingTitle = "Carregando Versão Definitiva...",
   LoadingSubtitle = "by CAUA.XITER77",
   ConfigurationSaving = { Enabled = true, FolderName = "FFH4X_Definitive", FileName = "Config" },
   KeySystem = false
})

-- Configurações
local Settings = {
    Aimbot = false,
    TeamCheck = true,
    AimMode = "Na Visão",
    AimbotFOV = 150,
    ShowFOV = true,
    
    ESP = false,
    ESP_Box = false,
    ESP_Line = false,
    ESP_Skeleton = false,
    ESP_NameVIP = false,
    
    FPS_Boost = false,
    Minecraft_Mode = false,
    FPS_Counter = false,
    BlackSky = false,
    
    Color_Box = Color3.fromRGB(255, 255, 0),
    Color_Line = Color3.fromRGB(255, 255, 255),
    Color_FOV = Color3.fromRGB(255, 255, 255),
    Color_Skeleton = Color3.fromRGB(255, 255, 255)
}

-- Variáveis
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- Abas
local AimTab = Window:CreateTab("🎯 AIMBOT", 4483362458)
local EspTab = Window:CreateTab("👁️ ESP", 4483362458)
local FpsTab = Window:CreateTab("⚡ FPS/WORLD", 4483362458)
local MenuTab = Window:CreateTab("🎨 MENU", 4483362458)

-- ABA AIMBOT
AimTab:CreateToggle({
   Name = "ATIVAR AIMBOT",
   CurrentValue = false,
   Flag = "AimToggle",
   Callback = function(v) Settings.Aimbot = v end,
})

AimTab:CreateToggle({
   Name = "TEAM CHECK (IGNORAR TIME)",
   CurrentValue = true,
   Flag = "TeamCheck",
   Callback = function(v) Settings.TeamCheck = v end,
})

AimTab:CreateDropdown({
   Name = "MODO DE MIRA",
   Options = {"Atrás da Parede", "Na Visão"},
   CurrentOption = "Na Visão",
   Flag = "AimMode",
   Callback = function(v) Settings.AimMode = v[1] end,
})

AimTab:CreateSlider({
   Name = "AIM FOV",
   Range = {0, 600},
   Increment = 10,
   CurrentValue = 150,
   Flag = "AimFOV",
   Callback = function(v) Settings.AimbotFOV = v end,
})

-- ABA ESP
EspTab:CreateToggle({
   Name = "ATIVAR ESP",
   CurrentValue = false,
   Flag = "ESPToggle",
   Callback = function(v) Settings.ESP = v end,
})

EspTab:CreateToggle({
   Name = "ESP BOX",
   CurrentValue = false,
   Flag = "ESPBox",
   Callback = function(v) Settings.ESP_Box = v end,
})

EspTab:CreateToggle({
   Name = "ESP LINE",
   CurrentValue = false,
   Flag = "ESPLine",
   Callback = function(v) Settings.ESP_Line = v end,
})

EspTab:CreateToggle({
   Name = "ESP ESQUELETO",
   CurrentValue = false,
   Flag = "ESPSkeleton",
   Callback = function(v) Settings.ESP_Skeleton = v end,
})

EspTab:CreateToggle({
   Name = "ESP NAME VIP",
   CurrentValue = false,
   Flag = "ESPNameVIP",
   Callback = function(v) Settings.ESP_NameVIP = v end,
})

-- ABA FPS/WORLD
FpsTab:CreateToggle({
   Name = "+ FPS (OTIMIZADOR)",
   CurrentValue = false,
   Flag = "FpsBoost",
   Callback = function(v) 
       Settings.FPS_Boost = v
       if v then
           for _, v in pairs(game:GetDescendants()) do
               if v:IsA("DataModelMesh") or v:IsA("SpecialMesh") or v:IsA("Decal") or v:IsA("Texture") then
                   v:Destroy()
               end
           end
       end
   end,
})

FpsTab:CreateToggle({
   Name = "MINECRAFT MODE",
   CurrentValue = false,
   Flag = "Minecraft",
   Callback = function(v)
       Settings.Minecraft_Mode = v
       if v then
           settings().Rendering.QualityLevel = 1
           for _, v in pairs(workspace:GetDescendants()) do
               if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic end
           end
       end
   end,
})

FpsTab:CreateToggle({
   Name = "MOSTRAR FPS",
   CurrentValue = false,
   Flag = "ShowFPS",
   Callback = function(v) Settings.FPS_Counter = v end,
})

FpsTab:CreateToggle({
   Name = "BLACK SKY",
   CurrentValue = false,
   Flag = "BlackSky",
   Callback = function(v)
       Settings.BlackSky = v
       if v then
           Lighting.TimeOfDay = "00:00:00"
           Lighting.Brightness = 0
       else
           Lighting.TimeOfDay = "12:00:00"
           Lighting.Brightness = 2
       end
   end,
})

-- ABA MENU (CORES)
MenuTab:CreateColorPicker({
    Name = "COR DA BOX",
    Color = Color3.fromRGB(255, 255, 0),
    Flag = "ColorBox",
    Callback = function(v) Settings.Color_Box = v end
})

MenuTab:CreateColorPicker({
    Name = "COR DO FOV",
    Color = Color3.fromRGB(255, 255, 255),
    Flag = "ColorFOV",
    Callback = function(v) Settings.Color_FOV = v end
})

-- ==========================================
-- LÓGICA DEFINITIVA REFINADA
-- ==========================================

local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1
FOVCircle.Filled = false
FOVCircle.Visible = false
FOVCircle.NumSides = 100

local FPSLabel = Drawing.new("Text")
FPSLabel.Size = 20
FPSLabel.Color = Color3.fromRGB(0, 255, 0)
FPSLabel.Position = Vector2.new(50, 50)
FPSLabel.Visible = false

local ESP_Data = {}

local function IsVisible(part)
    local ignore = {LocalPlayer.Character, Camera}
    local ray = Ray.new(Camera.CFrame.Position, (part.Position - Camera.CFrame.Position).Unit * 1000)
    local hit = workspace:FindPartOnRayWithIgnoreList(ray, ignore)
    return hit and hit:IsDescendantOf(part.Parent)
end

local function CreateESP(player)
    local data = {
        Box = Drawing.new("Square"),
        Line = Drawing.new("Line"),
        NameTag = Drawing.new("Text"),
        NameBG = Drawing.new("Square"),
        Skeleton = {H_T = Drawing.new("Line"), T_LA = Drawing.new("Line"), T_RA = Drawing.new("Line"), T_LL = Drawing.new("Line"), T_RL = Drawing.new("Line")}
    }
    data.Box.Filled = false; data.Box.Thickness = 1
    data.Line.Thickness = 1
    
    -- REFINAMENTO NAME VIP (FUNDO PRETO / TEXTO BRANCO)
    data.NameBG.Filled = true
    data.NameBG.Color = Color3.fromRGB(0, 0, 0)
    data.NameBG.Transparency = 0.8 -- Preto sólido
    
    data.NameTag.Size = 14
    data.NameTag.Center = true
    data.NameTag.Color = Color3.fromRGB(255, 255, 255) -- Branco puro
    data.NameTag.Outline = true
    data.NameTag.OutlineColor = Color3.fromRGB(0, 0, 0)
    
    for _, l in pairs(data.Skeleton) do l.Thickness = 1.5 end
    ESP_Data[player] = data
end

RunService.RenderStepped:Connect(function(dt)
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    if Settings.FPS_Counter then
        FPSLabel.Visible = true
        FPSLabel.Text = "FPS: " .. math.floor(1/dt)
    else FPSLabel.Visible = false end
    
    FOVCircle.Visible = Settings.Aimbot and Settings.ShowFOV
    FOVCircle.Radius = Settings.AimbotFOV
    FOVCircle.Position = center
    FOVCircle.Color = Settings.Color_FOV
    
    if Settings.Aimbot then
        local target = nil
        local dist = math.huge
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                if not Settings.TeamCheck or p.Team ~= LocalPlayer.Team then
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 then
                        local pos, onScreen = Camera:WorldToViewportPoint(p.Character.Head.Position)
                        if onScreen then
                            local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                            if mag <= Settings.AimbotFOV and mag < dist then
                                if Settings.AimMode == "Atrás da Parede" or IsVisible(p.Character.Head) then
                                    target = p.Character.Head
                                    dist = mag
                                end
                            end
                        end
                    end
                end
            end
        end
        if target then Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position) end
    end
    
    for player, data in pairs(ESP_Data) do
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local canShow = Settings.ESP and char and root and (not Settings.TeamCheck or player.Team ~= LocalPlayer.Team)
        
        if canShow then
            local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
            if onScreen then
                local headPos = Camera:WorldToViewportPoint(char.Head.Position + Vector3.new(0, 0.5, 0))
                local legPos = Camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3, 0))
                local h = math.abs(headPos.Y - legPos.Y); local w = h / 1.5
                
                data.Box.Visible = Settings.ESP_Box; data.Box.Size = Vector2.new(w, h); data.Box.Position = Vector2.new(pos.X - w/2, pos.Y - h/2); data.Box.Color = Settings.Color_Box
                data.Line.Visible = Settings.ESP_Line; data.Line.From = Vector2.new(Camera.ViewportSize.X / 2, 0); data.Line.To = Vector2.new(pos.X, pos.Y); data.Line.Color = Settings.Color_Line
                
                -- NAME VIP REFINADO
                if Settings.ESP_NameVIP then
                    local d = math.floor((LocalPlayer.Character.HumanoidRootPart.Position - root.Position).Magnitude)
                    data.NameTag.Visible = true; data.NameBG.Visible = true
                    data.NameTag.Text = "[" .. d .. "m] " .. player.Name
                    data.NameTag.Position = Vector2.new(pos.X, pos.Y - 40)
                    
                    local textBounds = data.NameTag.TextBounds
                    data.NameBG.Size = Vector2.new(textBounds.X + 10, 20)
                    data.NameBG.Position = Vector2.new(pos.X - (textBounds.X + 10)/2, pos.Y - 50)
                else data.NameTag.Visible = false; data.NameBG.Visible = false end
            else for _, d in pairs(data) do if typeof(d) == "table" then for _, l in pairs(d) do l.Visible = false end else d.Visible = false end end end
        else for _, d in pairs(data) do if typeof(d) == "table" then for _, l in pairs(d) do l.Visible = false end else d.Visible = false end end end
    end
end)

for _, p in pairs(Players:GetPlayers()) do if p ~= LocalPlayer then CreateESP(p) end end
Players.PlayerAdded:Connect(CreateESP)

Rayfield:Notify({ Title = "FFH4X DEFINITIVE ATIVADO", Content = "By: CAUA.XITER77 | Name VIP Refinado!", Duration = 5 })
