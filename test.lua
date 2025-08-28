print("Script admin chargé !")

-- Exemple: Hooker une remote
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local remote = ReplicatedStorage:WaitForChild("DamagePlayer")

local oldFireServer = remote.FireServer
remote.FireServer = function(self, ...)
    print("DamagePlayer appelé avec:", ...)
    return oldFireServer(self, ...)
end

-- GUI basique
local screenGui = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
local btn = Instance.new("TextButton", screenGui)
btn.Text = "Kill Joueur"
btn.Size = UDim2.new(0, 150, 0, 50)
btn.Position = UDim2.new(0, 10, 0, 10)
btn.MouseButton1Click:Connect(function()
    remote:FireServer("targetPlayerName") -- Exemple
end)
