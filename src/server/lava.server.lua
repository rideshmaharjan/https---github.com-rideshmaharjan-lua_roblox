local lava = game.Workspace:WaitForChild("Lava"):GetChildren()

for _, lavaPart in pairs(lava) do
	lavaPart.Touched:Connect(function(hit)
		local character = hit.Parent
		local humanoid = character:FindFirstChild("Humanoid")
		if humanoid then
			humanoid.Health = 0
			print("Player died to lava!")
		end
	end)
end
