-- // KING V14 - TOXIC SECURED (ESP ORIGINAL RESTAURADO) //
-- Key: KING999

local CorrectKey = "KING999"
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local L_Plr = Players.LocalPlayer

-- Seguridad de Identidad
local G_ID = HttpService:GenerateGUID(false)
local ScreenGui = Instance.new("ScreenGui")
local Success_P = pcall(function()
    ScreenGui.Parent = game:GetService("CoreGui")
end)
if not Success_P then ScreenGui.Parent = L_Plr:WaitForChild("PlayerGui") end
ScreenGui.Name = G_ID

-- ================= KEY SYSTEM =================
local KeyFrame = Instance.new("Frame", ScreenGui)
KeyFrame.Size = UDim2.new(0, 320, 0, 200)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -100)
KeyFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
Instance.new("UICorner", KeyFrame)

local K_Stroke = Instance.new("UIStroke", KeyFrame)
K_Stroke.Color = Color3.fromRGB(0, 255, 0)

local KeyTitle = Instance.new("TextLabel", KeyFrame)
KeyTitle.Size = UDim2.new(1, 0, 0, 50)
KeyTitle.Text = "KING"
KeyTitle.TextColor3 = Color3.fromRGB(255, 0, 0)
KeyTitle.TextSize = 22
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.BackgroundTransparency = 1

local KeyInput = Instance.new("TextBox", KeyFrame)
KeyInput.Size = UDim2.new(0.8, 0, 0, 40)
KeyInput.Position = UDim2.new(0.1, 0, 0.35, 0)
KeyInput.PlaceholderText = "INGRESA LA KEY..."
KeyInput.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
KeyInput.TextColor3 = Color3.fromRGB(0, 255, 0)
KeyInput.Text = ""
Instance.new("UICorner", KeyInput)

local KeyBtn = Instance.new("TextButton", KeyFrame)
KeyBtn.Size = UDim2.new(0.8, 0, 0, 40)
KeyBtn.Position = UDim2.new(0.1, 0, 0.65, 0)
KeyBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
KeyBtn.Text = "ENTRAR"
KeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", KeyBtn)

-- ================= MAIN GUI =================
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 520, 0, 380)
MainFrame.Position = UDim2.new(0.5, -260, 0.5, -190)
MainFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame)

local M_Stroke = Instance.new("UIStroke", MainFrame)
M_Stroke.Color = Color3.fromRGB(0, 255, 0)

local Banner = Instance.new("TextLabel", MainFrame)
Banner.Size = UDim2.new(1, 0, 0, 40)
Banner.Text = "KING (TOXIC SECURED)"
Banner.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Banner.TextColor3 = Color3.fromRGB(255, 0, 0)
Banner.TextSize = 20
Banner.Font = Enum.Font.GothamBold
Instance.new("UICorner", Banner)

local CloseBtn = Instance.new("TextButton", MainFrame)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 5)
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", CloseBtn)

local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.Size = UDim2.new(0, 50, 0, 50)
OpenBtn.Position = UDim2.new(0, 10, 0.4, 0)
OpenBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
OpenBtn.Text = "ON"
OpenBtn.Visible = false
Instance.new("UICorner", OpenBtn)

-- ================= SIDEBAR =================
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Size = UDim2.new(0, 130, 1, -40)
Sidebar.Position = UDim2.new(0, 0, 0, 40)
Sidebar.BackgroundColor3 = Color3.fromRGB(10, 10, 10)

local Container = Instance.new("Frame", MainFrame)
Container.Position = UDim2.new(0, 140, 0, 50)
Container.Size = UDim2.new(1, -150, 1, -60)
Container.BackgroundTransparency = 1

local Tabs = {
    Combat = Instance.new("ScrollingFrame"),
    Visuals = Instance.new("ScrollingFrame"),
    Misc = Instance.new("ScrollingFrame")
}

for _, frame in pairs(Tabs) do
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundTransparency = 1
    frame.Visible = false
    frame.Parent = Container
    frame.CanvasSize = UDim2.new(0, 0, 2, 0)
    frame.ScrollBarThickness = 2
    Instance.new("UIListLayout", frame).Padding = UDim.new(0, 8)
end
Tabs.Combat.Visible = true

-- ================= ESP =================
local function FullESP()
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= L_Plr then
            local Box = Drawing.new("Square")
            local Line = Drawing.new("Line")
            local Name = Drawing.new("Text")

            RunService.RenderStepped:Connect(function()
                if v.Character and v.Character:FindFirstChild("HumanoidRootPart")
                and v.Character:FindFirstChild("Humanoid")
                and v.Character.Humanoid.Health > 0 then

                    local hrp = v.Character.HumanoidRootPart
                    local pos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(hrp.Position)

                    if onScreen then
                        Box.Visible = true
                        Box.Size = Vector2.new(2000 / pos.Z, 2500 / pos.Z)
                        Box.Position = Vector2.new(pos.X - Box.Size.X/2, pos.Y - Box.Size.Y/2)
                        Box.Color = Color3.fromRGB(255, 0, 0)
                        Box.Thickness = 1
                        Box.Filled = false

                        Line.Visible = true
                        Line.From = Vector2.new(workspace.CurrentCamera.ViewportSize.X/2, workspace.CurrentCamera.ViewportSize.Y)
                        Line.To = Vector2.new(pos.X, pos.Y)
                        Line.Color = Color3.fromRGB(255, 0, 0)

                        Name.Visible = true
                        Name.Text = v.Name .. " [" .. math.floor(v.Character.Humanoid.Health) .. "]"
                        Name.Position = Vector2.new(pos.X, pos.Y - Box.Size.Y/2 - 15)
                        Name.Center = true
                        Name.Size = 14
                        Name.Color = Color3.fromRGB(255,255,255)
                    else
                        Box.Visible = false
                        Line.Visible = false
                        Name.Visible = false
                    end
                else
                    Box.Visible = false
                    Line.Visible = false
                    Name.Visible = false
                end
            end)
        end
    end
end

local function CreateBtn(parent, text, func)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(1, -10, 0, 35)
    b.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(0, 255, 0)
    b.Font = Enum.Font.Gotham
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(function()
        pcall(func)
    end)
end

-- ================= COMBAT =================
local HeadIn = Instance.new("TextBox", Tabs.Combat)
HeadIn.Size = UDim2.new(1, -10, 0, 35)
HeadIn.PlaceholderText = "Tamaño Cabeza (15)"
HeadIn.BackgroundColor3 = Color3.fromRGB(20,20,20)
HeadIn.TextColor3 = Color3.new(0,1,0)
Instance.new("UICorner", HeadIn)

CreateBtn(Tabs.Combat, "APLICAR HITBOX", function()
    _G.H = true
    local s = tonumber(HeadIn.Text) or 15
    task.spawn(function()
        while _G.H do
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= L_Plr and p.Character and p.Character:FindFirstChild("Head") then
                    pcall(function()
                        p.Character.Head.Size = Vector3.new(s,s,s)
                        p.Character.Head.Transparency = 1
                        p.Character.Head.Massless = true
                    end)
                end
            end
            task.wait(3)
        end
    end)
end)

-- ================= VISUALS =================
CreateBtn(Tabs.Visuals, "ACTIVAR ESP", FullESP)

-- ================= MISC =================
CreateBtn(Tabs.Misc, "DELETE TOOL", function()
    local Tool = Instance.new("Tool")
    Tool.Name = "KING DELETE"
    Tool.RequiresHandle = false
    Tool.Parent = L_Plr.Backpack
    Tool.Activated:Connect(function()
        local Mouse = L_Plr:GetMouse()
        if Mouse.Target then
            pcall(function()
                Mouse.Target:Destroy()
            end)
        end
    end)
end)

-- ================= NAV =================
local function AddNav(txt, target, y)
    local b = Instance.new("TextButton", Sidebar)
    b.Size = UDim2.new(1, 0, 0, 45)
    b.Position = UDim2.new(0, 0, 0, y)
    b.Text = txt
    b.BackgroundColor3 = Color3.fromRGB(30, 0, 0)
    b.TextColor3 = Color3.fromRGB(0, 255, 0)
    b.Font = Enum.Font.GothamBold
    b.MouseButton1Click:Connect(function()
        for _, t in pairs(Tabs) do t.Visible = false end
        Tabs[target].Visible = true
    end)
end

AddNav("COMBATE", "Combat", 10)
AddNav("VISUALES", "Visuals", 60)
AddNav("MISC", "Misc", 110)

-- ================= LOGIC =================
KeyBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == CorrectKey then
        KeyFrame:Destroy()
        MainFrame.Visible = true
    else
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "KEY INCORRECTA"
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenBtn.Visible = true
end)

OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenBtn.Visible = false
end)
