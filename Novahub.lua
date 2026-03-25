--// NOVA HUB (COMPETITION BUILD)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- ================= LOADING SCREEN =================
local gui = Instance.new("ScreenGui", game.CoreGui)

local loadFrame = Instance.new("Frame", gui)
loadFrame.Size = UDim2.new(1,0,1,0)
loadFrame.BackgroundColor3 = Color3.fromRGB(10,10,10)

local title = Instance.new("TextLabel", loadFrame)
title.Size = UDim2.new(1,0,0,50)
title.Position = UDim2.new(0,0,0.5,-25)
title.Text = "NOVA HUB"
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1

wait(1.5)
loadFrame:Destroy()

-- ================= MAIN UI =================
local Main = Instance.new("Frame", gui)
Main.Size = UDim2.new(0,520,0,340)
Main.Position = UDim2.new(0.5,-260,0.5,-170)
Main.BackgroundColor3 = Color3.fromRGB(18,18,18)

-- Shadow
local stroke = Instance.new("UIStroke", Main)
stroke.Color = Color3.fromRGB(0,170,255)
stroke.Thickness = 1.5

-- Title
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1,0,0,40)
Title.Text = "NOVA HUB ✨"
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1

-- ================= TAB =================
local Tabs = Instance.new("Frame", Main)
Tabs.Size = UDim2.new(0,120,1,-40)
Tabs.Position = UDim2.new(0,0,0,40)
Tabs.BackgroundColor3 = Color3.fromRGB(22,22,22)

local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1,-120,1,-40)
Content.Position = UDim2.new(0,120,0,40)
Content.BackgroundTransparency = 1

local pages = {}

local function createTab(name, order)
    local btn = Instance.new("TextButton", Tabs)
    btn.Size = UDim2.new(1,0,0,40)
    btn.Position = UDim2.new(0,0,0,(order-1)*40)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(30,30,30)
    btn.TextColor3 = Color3.new(1,1,1)

    local page = Instance.new("Frame", Content)
    page.Size = UDim2.new(1,0,1,0)
    page.Visible = false

    pages[name] = page

    btn.MouseButton1Click:Connect(function()
        for _,p in pairs(pages) do p.Visible = false end
        page.Visible = true
    end)

    return page
end

local MainTab = createTab("Main",1)
local PlayerTab = createTab("Player",2)
local SettingsTab = createTab("Settings",3)

MainTab.Visible = true

-- ================= TOGGLE =================
local function Toggle(parent, text, y, callback)
    local state = false

    local frame = Instance.new("Frame", parent)
    frame.Size = UDim2.new(0,260,0,40)
    frame.Position = UDim2.new(0,20,0,y)
    frame.BackgroundColor3 = Color3.fromRGB(30,30,30)

    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(0.7,0,1,0)
    label.Text = text
    label.TextColor3 = Color3.new(1,1,1)
    label.BackgroundTransparency = 1

    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0.3,0,1,0)
    btn.Position = UDim2.new(0.7,0,0,0)
    btn.Text = "OFF"
    btn.BackgroundColor3 = Color3.fromRGB(50,50,50)
    btn.TextColor3 = Color3.new(1,1,1)

    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = state and "ON" or "OFF"

        TweenService:Create(btn, TweenInfo.new(0.2), {
            BackgroundColor3 = state and Color3.fromRGB(0,170,255) or Color3.fromRGB(50,50,50)
        }):Play()

        callback(state)
    end)
end

-- ================= FEATURES =================

-- Player Speed Toggle
Toggle(PlayerTab, "Speed Boost", 20, function(state)
    local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then
        hum.WalkSpeed = state and 50 or 16
    end
end)

-- Jump Toggle
Toggle(PlayerTab, "High Jump", 80, function(state)
    local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then
        hum.JumpPower = state and 100 or 50
    end
end)

-- UI Toggle
Toggle(SettingsTab, "Hide UI (RightShift)", 20, function() end)

-- ================= KEYBIND =================
UIS.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)

-- ================= DRAG =================
local dragging, dragInput, dragStart, startPos

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
