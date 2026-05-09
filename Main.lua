-- ==========================================
-- 1. ANA AYARLAR & SERVİSLER
-- ==========================================
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local UiName = "PIOP-System-V5"
if CoreGui:FindFirstChild(UiName) then CoreGui[UiName]:Destroy() end

local ClickSound = Instance.new("Sound")
ClickSound.SoundId = "rbxassetid://6895079853" 
ClickSound.Volume = 1
ClickSound.Parent = CoreGui

-- ==========================================
-- 2. GUI OLUŞTURMA (BUILDER)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = UiName
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame")
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.Size = UDim2.new(0, 280, 0, 200) 
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 20, 25) 
MainFrame.BackgroundTransparency = 0.35 
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 15)

local IceTexture = Instance.new("ImageLabel")
IceTexture.Size = UDim2.new(1, 0, 1, 0)
IceTexture.BackgroundTransparency = 1
IceTexture.Image = "rbxassetid://2837262005" 
IceTexture.ImageColor3 = Color3.fromRGB(180, 230, 255)
IceTexture.ImageTransparency = 0.55 
IceTexture.ScaleType = Enum.ScaleType.Tile 
IceTexture.TileSize = UDim2.new(0, 200, 0, 200) 
IceTexture.ZIndex = 0 
IceTexture.Parent = MainFrame

local DynamicStroke = Instance.new("UIStroke")
DynamicStroke.Thickness = 2
DynamicStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
DynamicStroke.Transparency = 0.15
DynamicStroke.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.AnchorPoint = Vector2.new(0.5, 0)
Title.Position = UDim2.new(0.5, 0, 0, 15)
Title.Size = UDim2.new(1, 0, 0, 25)
Title.BackgroundTransparency = 1
Title.Text = "•PIOP•"
Title.Font = Enum.Font.Montserrat
Title.TextSize = 24
Title.Parent = MainFrame

local StatusLabel = Instance.new("TextLabel")
StatusLabel.AnchorPoint = Vector2.new(0.5, 0)
StatusLabel.Position = UDim2.new(0.5, 0, 0, 45)
StatusLabel.Size = UDim2.new(0.9, 0, 0, 20)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Optimization waiting..."
StatusLabel.TextColor3 = Color3.fromRGB(150, 160, 170)
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.TextSize = 12
StatusLabel.Parent = MainFrame

local BarBG = Instance.new("Frame")
BarBG.AnchorPoint = Vector2.new(0.5, 0)
BarBG.Position = UDim2.new(0.5, 0, 0, 80)
BarBG.Size = UDim2.new(0, 220, 0, 6)
BarBG.BackgroundColor3 = Color3.fromRGB(10, 15, 20)
BarBG.BackgroundTransparency = 1
BarBG.Parent = MainFrame
Instance.new("UICorner", BarBG).CornerRadius = UDim.new(1, 0)

local BarStroke = Instance.new("UIStroke")
BarStroke.Color = Color3.fromRGB(0, 255, 150)
BarStroke.Thickness = 1
BarStroke.Transparency = 1
BarStroke.Parent = BarBG

local BarFill = Instance.new("Frame")
BarFill.AnchorPoint = Vector2.new(0.5, 0.5)
BarFill.Position = UDim2.new(0.5, 0, 0.5, 0) 
BarFill.Size = UDim2.new(0, 0, 1, 0) 
BarFill.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBG
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

local FillGlow = Instance.new("UIStroke")
FillGlow.Color = Color3.fromRGB(0, 255, 120)
FillGlow.Thickness = 2
FillGlow.Transparency = 0.8
FillGlow.Parent = BarFill

local OptimizeBtn = Instance.new("TextButton")
OptimizeBtn.AnchorPoint = Vector2.new(0.5, 0)
OptimizeBtn.Position = UDim2.new(0.5, 0, 0, 110)
OptimizeBtn.Size = UDim2.new(0, 180, 0, 45)
OptimizeBtn.BackgroundColor3 = Color3.fromRGB(20, 30, 40)
OptimizeBtn.BackgroundTransparency = 0.1
OptimizeBtn.Text = "•PING OPTIMIZATION•"
OptimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OptimizeBtn.Font = Enum.Font.GothamBold
OptimizeBtn.TextSize = 11
OptimizeBtn.AutoButtonColor = false 
OptimizeBtn.Parent = MainFrame
Instance.new("UICorner", OptimizeBtn).CornerRadius = UDim.new(0, 8)

local BtnStroke = Instance.new("UIStroke")
BtnStroke.Thickness = 1
BtnStroke.Color = Color3.fromRGB(0, 150, 255)
BtnStroke.Transparency = 0.4
BtnStroke.Parent = OptimizeBtn

local BtnGradient = Instance.new("UIGradient")
BtnGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 45, 80)), 
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 80, 60))  
})
BtnGradient.Rotation = 45
BtnGradient.Parent = OptimizeBtn

local DragPill = Instance.new("Frame")
DragPill.AnchorPoint = Vector2.new(0.5, 1)
DragPill.Position = UDim2.new(0.5, 0, 1, -10)
DragPill.Size = UDim2.new(0, 80, 0, 6) 
DragPill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
DragPill.BackgroundTransparency = 0.4
DragPill.BorderSizePixel = 0
DragPill.Active = true
DragPill.Parent = MainFrame
Instance.new("UICorner", DragPill).CornerRadius = UDim.new(1, 0)

-- ==========================================
-- 3. RENK MANTIĞI
-- ==========================================
RunService.Heartbeat:Connect(function()
    local t = tick()
    local r = (math.sin(t * 0.5) + 1) / 4 
    local g = (math.sin(t * 0.8) + 1) / 2 
    local b = (math.cos(t * 0.6) + 1) / 2 
    local finalColor = Color3.new(r * 0.2, g * 0.7, b)
    DynamicStroke.Color = finalColor
    Title.TextColor3 = finalColor 
end)

-- ==========================================
-- 4. KUSURSUZ KÜÇÜLTME SİSTEMİ
-- ==========================================
local dragging, dragInput, mousePos, framePos = false, nil, nil, nil
local isMoved, isMinimized = false, false

local function toggleMinimize()
    isMinimized = not isMinimized
    if isMinimized then
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {Size = UDim2.new(0, 120, 0, 26), BackgroundTransparency = 1}):Play()
        TweenService:Create(DynamicStroke, TweenInfo.new(0.3), {Transparency = 0.8}):Play()
        TweenService:Create(Title, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
        TweenService:Create(StatusLabel, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
        TweenService:Create(OptimizeBtn, TweenInfo.new(0.3), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
        TweenService:Create(BtnStroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
        TweenService:Create(IceTexture, TweenInfo.new(0.3), {ImageTransparency = 1}):Play()
        TweenService:Create(BarBG, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        TweenService:Create(BarStroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
    else
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {Size = UDim2.new(0, 280, 0, 200), BackgroundTransparency = 0.35}):Play()
        TweenService:Create(DynamicStroke, TweenInfo.new(0.3), {Transparency = 0.15}):Play()
        TweenService:Create(Title, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
        TweenService:Create(StatusLabel, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
        TweenService:Create(OptimizeBtn, TweenInfo.new(0.3), {BackgroundTransparency = 0.1, TextTransparency = 0}):Play()
        TweenService:Create(BtnStroke, TweenInfo.new(0.3), {Transparency = 0.4}):Play()
        TweenService:Create(IceTexture, TweenInfo.new(0.3), {ImageTransparency = 0.55}):Play()
    end
end

DragPill.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; isMoved = false; mousePos = input.Position; framePos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                if not isMoved then toggleMinimize() end
            end
        end)
    end
end)
DragPill.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - mousePos
        if delta.Magnitude > 5 then isMoved = true end
        MainFrame.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
    end
end)

-- ==========================================
-- 5. YUMUŞATILMIŞ DENGELİ OPTİMİZASYON PROTOKOLÜ
-- ==========================================
local isOptimized = false

OptimizeBtn.MouseButton1Click:Connect(function()
    if isOptimized then return end
    isOptimized = true

    ClickSound:Play()
    local clickAnim = TweenService:Create(OptimizeBtn, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true), {Size = UDim2.new(0, 170, 0, 40)})
    clickAnim:Play()

    OptimizeBtn.Text = "PROTOKOL BAŞLATILDI"
    TweenService:Create(BarBG, TweenInfo.new(0.5), {BackgroundTransparency = 0.3}):Play()
    TweenService:Create(BarStroke, TweenInfo.new(0.5), {Transparency = 0.5}):Play()

    task.spawn(function()
        -- ADIM 1: Ağ Çekirdeği
        task.wait(0.5)
        StatusLabel.Text = "[%25] Network Optimizing..."
        StatusLabel.TextColor3 = Color3.fromRGB(200, 220, 255)
        TweenService:Create(BarFill, TweenInfo.new(0.8, Enum.EasingStyle.Quint), {Size = UDim2.new(0.25, 0, 1, 0)}):Play()
        pcall(function()
            settings().Network.IncomingReplicationLag = -1000 
            settings().Network.PhysicsSendRate = Enum.PhysicsSendRate.High 
        end)

        -- ADIM 2: Işık & Gölge (Kapatmak yerine YUMUŞATMA)
        task.wait(1.2)
        StatusLabel.Text = "[%50] Shadows ve Lights optimizing..."
        TweenService:Create(BarFill, TweenInfo.new(1.5, Enum.EasingStyle.Quint), {Size = UDim2.new(0.50, 0, 1, 0)}):Play()
        pcall(function()
            -- Gölgeleri kapatmıyoruz, sadece keskinliklerini azaltıp performansı dengeliyoruz
            game.Lighting.ShadowSoftness = 0.2
            -- Kaliteyi en dipe değil, orta seviyeye alıyoruz (Göz zevkini korur)
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level04
        end)

        -- ADIM 3: VFX ve Parçacıklar (Kapatmak yerine HAFİFLETME)
        task.wait(1.2)
        StatusLabel.Text = "[%75] Particles & VFX Optimizing..."
        TweenService:Create(BarFill, TweenInfo.new(1.2, Enum.EasingStyle.Quint), {Size = UDim2.new(0.75, 0, 1, 0)}):Play()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") then 
                -- Saniyede çıkan parçacık sayısını yarı yarıya azaltıyoruz (Yok etmiyoruz)
                v.Rate = math.clamp(v.Rate * 0.5, 0, 50)
            elseif v:IsA("Trail") then
                -- İzlerin ekranda kalma süresini kısaltıyoruz
                v.Lifetime = v.Lifetime * 0.5
            end
        end

        -- ADIM 4: Tamamlanma
        task.wait(1)
        StatusLabel.Text = "[%100] Optimization Completed!"
        StatusLabel.TextColor3 = Color3.fromRGB(50, 255, 150)
        TweenService:Create(BarFill, TweenInfo.new(0.8, Enum.EasingStyle.Quint), {Size = UDim2.new(1, 0, 1, 0)}):Play()
        
        TweenService:Create(BtnGradient, TweenInfo.new(0.5), {Color = ColorSequence.new(Color3.fromRGB(0, 120, 50), Color3.fromRGB(0, 50, 20))}):Play()
        TweenService:Create(BtnStroke, TweenInfo.new(0.5), {Color = Color3.fromRGB(0, 255, 100)}):Play()
        OptimizeBtn.Text = "SYSTEM OPTIMIZED"

        task.wait(1)
        TweenService:Create(FillGlow, TweenInfo.new(1), {Transparency = 1}):Play()
    end)
end)

-- AÇILIŞ ANİMASYONU
MainFrame.Position = UDim2.new(0.5, 0, 0.6, 0)
MainFrame.BackgroundTransparency = 1
Title.TextTransparency = 1
OptimizeBtn.TextTransparency = 1
DragPill.BackgroundTransparency = 1

TweenService:Create(MainFrame, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundTransparency = 0.35
}):Play()
TweenService:Create(Title, TweenInfo.new(0.8), {TextTransparency = 0}):Play()
TweenService:Create(OptimizeBtn, TweenInfo.new(0.8), {TextTransparency = 0}):Play()
TweenService:Create(DragPill, TweenInfo.new(0.8), {BackgroundTransparency = 0.4}):Play()
