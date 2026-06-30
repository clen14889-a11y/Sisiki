-- [[ STEAL BRAIN ROT MOBILE SCRIPT - FULL WORKING ]]
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

repeat wait() until LocalPlayer.Character
local Character = LocalPlayer.Character
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

-- ============ ФУНКЦИИ ============
local Noclip = false
local HighJump = false
local SpeedHack = false
local FlyMode = false
local GodMode = false
local InfJump = false
local NoclipConnection

-- 1. NOCLIP РАБОЧИЙ
local function EnableNoclip()
    if NoclipConnection then NoclipConnection:Disconnect() end
    NoclipConnection = RunService.Stepped:Connect(function()
        if Character and HumanoidRootPart then
            for _, v in ipairs(Character:GetDescendants()) do
                if v:IsA("BasePart") and v.CanCollide then
                    v.CanCollide = false
                end
            end
        end
    end)
end

local function DisableNoclip()
    if NoclipConnection then
        NoclipConnection:Disconnect()
        NoclipConnection = nil
    end
    if Character then
        for _, v in ipairs(Character:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = true
            end
        end
    end
end

-- 2. HIGH JUMP
local function SetHighJump(state)
    HighJump = state
    if Humanoid then
        Humanoid.JumpPower = state and 200 or 50
    end
end

-- 3. SPEED HACK
local function SetSpeed(state)
    SpeedHack = state
    if Humanoid then
        Humanoid.WalkSpeed = state and 70 or 16
    end
end

-- 4. FLY
local flyLoop
local function SetFly(state)
    FlyMode = state
    if state then
        flyLoop = RunService.RenderStepped:Connect(function()
            if Character and HumanoidRootPart then
                Humanoid.PlatformStand = true
                local vel = Vector3.zero
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then vel += workspace.CurrentCamera.CFrame.LookVector * 60 end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then vel -= workspace.CurrentCamera.CFrame.LookVector * 60 end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then vel -= workspace.CurrentCamera.CFrame.RightVector * 60 end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then vel += workspace.CurrentCamera.CFrame.RightVector * 60 end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then vel += Vector3.new(0, 60, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then vel -= Vector3.new(0, 60, 0) end
                HumanoidRootPart.Velocity = vel
            end
        end)
    else
        if flyLoop then flyLoop:Disconnect(); flyLoop = nil end
        if Humanoid then Humanoid.PlatformStand = false end
    end
end

-- 5. GOD MODE
local function SetGod(state)
    GodMode = state
    if Humanoid then
        Humanoid.MaxHealth = state and 999999 or 100
        Humanoid.Health = state and 999999 or Humanoid.Health
    end
end

-- 6. INFINITE JUMP
local function SetInfJump(state)
    InfJump = state
end

UserInputService.JumpRequest:Connect(function()
    if InfJump and Character and Humanoid then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- ============ КНОПКИ ДЛЯ ТЕЛЕФОНА ============
local MobileGui = Instance.new("ScreenGui")
MobileGui.Parent = game.CoreGui
MobileGui.Name = "MobileHack"

local function CreateMobileButton(text, position, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = MobileGui
    btn.Position = position
    btn.Size = UDim2.new(0, 70, 0, 40)
    btn.Text = text
    btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.BorderSizePixel = 0
    btn.BackgroundTransparency = 0.5
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- NOCLIP
local noclipBtn = CreateMobileButton("WALK", UDim2.new(0.01, 0, 0.85, 0), function()
    Noclip = not Noclip
    if Noclip then
        EnableNoclip()
        noclipBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        noclipBtn.Text = "WALK:ON"
    else
        DisableNoclip()
        noclipBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        noclipBtn.Text = "WALK"
    end
end)

-- HIGH JUMP
local jumpBtn = CreateMobileButton("JUMP", UDim2.new(0.01, 0, 0.78, 0), function()
    SetHighJump(not HighJump)
    jumpBtn.BackgroundColor3 = HighJump and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(20, 20, 20)
    jumpBtn.Text = HighJump and "JUMP:ON" or "JUMP"
end)

-- SPEED
local speedBtn = CreateMobileButton("SPEED", UDim2.new(0.01, 0, 0.71, 0), function()
    SetSpeed(not SpeedHack)
    speedBtn.BackgroundColor3 = SpeedHack and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(20, 20, 20)
    speedBtn.Text = SpeedHack and "SPEED:ON" or "SPEED"
end)

-- FLY
local flyBtn = CreateMobileButton("FLY", UDim2.new(0.01, 0, 0.64, 0), function()
    SetFly(not FlyMode)
    flyBtn.BackgroundColor3 = FlyMode and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(20, 20, 20)
    flyBtn.Text = FlyMode and "FLY:ON" or "FLY"
end)

-- GOD
local godBtn = CreateMobileButton("GOD", UDim2.new(0.01, 0, 0.57, 0), function()
    SetGod(not GodMode)
    godBtn.BackgroundColor3 = GodMode and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(20, 20, 20)
    godBtn.Text = GodMode and "GOD:ON" or "GOD"
end)

-- INF JUMP
local infBtn = CreateMobileButton("INF-J", UDim2.new(0.01, 0, 0.50, 0), function()
    SetInfJump(not InfJump)
    infBtn.BackgroundColor3 = InfJump and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(20, 20, 20)
    infBtn.Text = InfJump and "INF:ON" or "INF-J"
end)

-- ============ ЧАТ КОМАНДЫ ============
LocalPlayer.Chatted:Connect(function(msg)
    local cmd = msg:lower()
    if cmd == "/noclip" or cmd == "/walk" then
        Noclip = not Noclip
        if Noclip then EnableNoclip() else DisableNoclip() end
    elseif cmd == "/jump" then SetHighJump(not HighJump)
    elseif cmd == "/speed" then SetSpeed(not SpeedHack)
    elseif cmd == "/fly" then SetFly(not FlyMode)
    elseif cmd == "/god" then SetGod(not GodMode)
    elseif cmd == "/infjump" then SetInfJump(not InfJump)
    elseif cmd == "/allon" then
        Noclip = true; EnableNoclip()
        SetHighJump(true); SetSpeed(true); SetFly(true)
        SetGod(true); SetInfJump(true)
    elseif cmd == "/alloff" then
        Noclip = false; DisableNoclip()
        SetHighJump(false); SetSpeed(false); SetFly(false)
        SetGod(false); SetInfJump(false)
    end
end)

-- Анти-АФК
game:GetService("Players").LocalPlayer.Idled:Connect(function()
    game:GetService("VirtualUser"):CaptureController()
    game:GetService("VirtualUser"):ClickButton2(Vector2.new())
end)

-- Респавн поддержка
LocalPlayer.CharacterAdded:Connect(function(newChar)
    Character = newChar
    Humanoid = newChar:WaitForChild("Humanoid")
    HumanoidRootPart = newChar:WaitForChild("HumanoidRootPart")
    if Noclip then EnableNoclip() end
    if HighJump then SetHighJump(true) end
    if SpeedHack then SetSpeed(true) end
    if FlyMode then SetFly(true) end
    if GodMode then SetGod(true) end
end)
