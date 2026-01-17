-- BOTÓN MP40

local jugador = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Parent = jugador.PlayerGui

local boton = Instance.new("TextButton")
boton.Parent = gui
boton.Size = UDim2.new(0,180,0,40)
boton.Position = UDim2.new(0,20,0,200)
boton.BackgroundColor3 = Color3.fromRGB(0,0,0)
boton.BorderColor3 = Color3.fromRGB(255,0,0)
boton.BorderSizePixel = 2
boton.Text = "mp40"
boton.TextColor3 = Color3.fromRGB(255,255,255)
boton.Font = Enum.Font.SourceSansBold
boton.TextSize = 18

-- CUANDO PRESIONAS EL BOTÓN
boton.MouseButton1Click:Connect(function()

    -- evitar duplicados
    if jugador.Backpack:FindFirstChild("MP40") then
        return
    end

    -- crear el arma visual
    local tool = Instance.new("Tool")
    tool.Name = "MP40"
    tool.RequiresHandle = true
    tool.CanBeDropped = false

    local handle = Instance.new("Part")
    handle.Name = "Handle"
    handle.Size = Vector3.new(1,1,3)
    handle.Color = Color3.fromRGB(30,30,30)
    handle.CanCollide = false
    handle.Parent = tool

    -- MESH (MODELO VISUAL DEL SUBFUSIL)
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.FileMesh
    mesh.MeshId = "rbxassetid://123456789" -- AQUÍ VA EL ID DE UNA MP40
    mesh.Scale = Vector3.new(1.5,1.5,1.5)
    mesh.Parent = handle

    -- sonido visual (fake)
    local sonido = Instance.new("Sound")
    sonido.SoundId = "rbxassetid://131072214" -- sonido tipo disparo
    sonido.Volume = 1
    sonido.Parent = handle

    -- animación visual al click
    tool.Activated:Connect(function()
        sonido:Play()
        handle.CFrame = handle.CFrame * CFrame.new(0,0,-0.2)
        task.wait(0.05)
        handle.CFrame = handle.CFrame * CFrame.new(0,0,0.2)
    end)

    -- poner en mochila
    tool.Parent = jugador.Backpack
end)
