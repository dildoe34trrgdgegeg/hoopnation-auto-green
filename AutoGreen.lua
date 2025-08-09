-- Hoop Nation Auto Green Trainer v1.2 (GitHub Version)
-- For testing/anti-cheat use only (Solara or Studio environments)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

_G.showGreenWindow = false
_G.autoGreen = false

local function createUI()
    local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
    gui.Name = "HN_AutoGreen"

    local function addButton(text, order, callback)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 180, 0, 40)
        btn.Position = UDim2.new(0, 20, 0, 80 + (order * 50))
        btn.Text = text
        btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 16
        btn.Parent = gui
        btn.MouseButton1Click:Connect(callback)
    end

    addButton("Toggle Green Window", 0, function()
        _G.showGreenWindow = not _G.showGreenWindow
        print("[Trainer] Green Window: " .. tostring(_G.showGreenWindow))
    end)

    addButton("Toggle Auto Green (E)", 1, function()
        _G.autoGreen = not _G.autoGreen
        print("[Trainer] Auto Green: " .. tostring(_G.autoGreen))
    end)

    addButton("Spawn Defender Bot", 2, function()
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            local bot = Instance.new("Part", workspace)
            bot.Name = "DefenderBot"
            bot.Size = Vector3.new(2, 5, 2)
            bot.Position = char.HumanoidRootPart.Position + Vector3.new(3, 0, 0)
            bot.Anchored = true
            bot.BrickColor = BrickColor.new("Bright red")
            print("[Trainer] Defender spawned.")
        end
    end)
end

local function setupGreenWindow()
    local circle = Drawing.new("Circle")
    circle.Radius = 25
    circle.Thickness = 3
    circle.Transparency = 1
    circle.Color = Color3.fromRGB(0, 255, 0)
    circle.Visible = false

    RunService.RenderStepped:Connect(function()
        if _G.showGreenWindow then
            circle.Position = Vector2.new(mouse.X, mouse.Y - 50)
            circle.Visible = true
        else
            circle.Visible = false
        end
    end)
end

local function setupAutoGreen()
    UIS.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed and input.KeyCode == Enum.KeyCode.E and _G.autoGreen then
            print("[Trainer] Auto Green triggered at: " .. tick())

            -- Optional: Trigger server shot (customize for actual game)
            -- local shotEvent = ReplicatedStorage:FindFirstChild("ShootEvent")
            -- if shotEvent then
            --     shotEvent:FireServer("PerfectRelease")
            -- end

            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = char.HumanoidRootPart.CFrame * CFrame.new(0, 0.2, 0)
            end
        end
    end)
end

createUI()
setupGreenWindow()
setupAutoGreen()

return true
