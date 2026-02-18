local humFolder = workspace:WaitForChild("Hum")

local function destroyIfScream(obj)
	if obj:IsA("Model") and obj.Name:match("^Scream") then
		pcall(function()
			obj:Destroy()
		end)
	end
end

-- 🔥 Destruir los que ya existen
for _, obj in pairs(humFolder:GetChildren()) do
	destroyIfScream(obj)
end

-- 🔥 Destruir los nuevos que aparezcan
humFolder.ChildAdded:Connect(function(obj)
	destroyIfScream(obj)
end)
