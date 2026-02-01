
game.Players.PlayerAdded:Connect(function(player)

	player.CharacterAdded:Connect(function(character)
	
		local humanoid = character:WaitForChild("Humanoid")


		humanoid.MaxHealth = 1e9
		humanoid.Health = humanoid.MaxHealth

		
		humanoid.HealthChanged:Connect(function()
			if humanoid.Health < humanoid.MaxHealth then
				humanoid.Health = humanoid.MaxHealth
			end
		end)

		
		humanoid.Died:Connect(function()
			humanoid.Health = humanoid.MaxHealth
		end)
	end)
end)
