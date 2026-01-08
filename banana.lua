local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("BANANA HUB (NO KEY)", "Midnight")
local Tab = Window:NewTab("Auto Farm")
local Section = Tab:NewSection("Farm Level")

Section:NewToggle("Auto Farm [Fast]", "វាយបិសាចលឿន x10", function(state)
    _G.AutoFarm = state
    while _G.AutoFarm do
        task.wait()
        pcall(function()
            -- មុខងារស្វែងរកបិសាច និងវាយស្វ័យប្រវត្តិ
            local enemy = workspace.Enemies:FindFirstChildOfClass("Model")
            if enemy and enemy:FindFirstChild("HumanoidRootPart") then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0)
                local tool = game.Players.LocalPlayer.Backpack:FindFirstChildOfClass("Tool") or game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, true, game, 0)
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, false, game, 0)
            end
        end)
    end
end)
