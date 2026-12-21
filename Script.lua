if game.CoreGui:FindFirstChild("RLTeamHUB_Main") or _G.NXT_LOADED then
    local Sound = Instance.new("Sound")
    Sound.SoundId = "rbxassetid://122939576105354"
    Sound.Volume = 1
    Sound.Parent = game.CoreGui
    pcall(function() Sound:Play() end)
    game.Debris:AddItem(Sound, 2)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Luau Engine",
            Text = "السكربت شغال بالفعل، يرجى إعادة دخول السيرفر.",
            Duration = 6
        })
    end)
    return
end
_G.NXT_LOADED = true

local function DestroyAll()
    for _ = 1, 5 do
        pcall(function()
            for _, name in ipairs({ "fu8rj82n", "FloatButton", "GlowFrame", "RLTeamHUB_Main", "TablaTPGui" }) do
                local oldCore = game.CoreGui:FindFirstChild(name)
                if oldCore then oldCore:Destroy() end
            end
        end)
        task.wait(0.03)
    end
end
DestroyAll()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")
local MarketplaceService = game:GetService("MarketplaceService")

local VirtualInputManager = nil
pcall(function()
    VirtualInputManager = game:GetService("VirtualInputManager")
end)

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then return end

local PlaceId = game.PlaceId
local MapName = "غير معروف"
pcall(function()
    local info = MarketplaceService:GetProductInfo(PlaceId)
    if info and info.Name then MapName = info.Name end
end)

local ExecutorName = "غير معروف"
pcall(function()
    if type(identifyexecutor) == "function" then
        ExecutorName = identifyexecutor()
    elseif type(getexecutorname) == "function" then
        ExecutorName = getexecutorname()
    end
end)

local function notify(title, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title or "Luau Engine",
            Text = tostring(text or ""),
            Duration = duration or 3
        })
    end)
end

local function playPulseGradient(gradient, duration)
    if not gradient then return end
    task.spawn(function()
        local t = 0
        while gradient and gradient.Parent do
            local dt = RunService.Heartbeat:Wait()
            t = (t + dt / (duration or 4)) % 1
            gradient.Rotation = t * 360
        end
    end)
end

local function makeMonoGradient(parent)
    local grad = Instance.new("UIGradient")
    grad.Parent = parent
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.25, Color3.fromRGB(15, 15, 15)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(225, 225, 225)),
        ColorSequenceKeypoint.new(0.75, Color3.fromRGB(15, 15, 15)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 255, 255)),
    })
    playPulseGradient(grad, 4)
    return grad
end

local Coordenadas = {
    ["PrimerTP"] = CFrame.new(814.23, 254.37, -2143.20),
    ["106"] = CFrame.new(852.99, 274.25, -2146.08),
    ["105"] = CFrame.new(830.40, 274.25, -2146.64),
    ["104"] = CFrame.new(805.47, 274.25, -2146.47),
    ["103"] = CFrame.new(754.59, 274.25, -2147.06),
    ["102"] = CFrame.new(732.42, 274.25, -2146.94),
    ["101"] = CFrame.new(709.89, 274.25, -2146.45),
    ["204"] = CFrame.new(807.45, 289.25, -2148.21),
    ["205"] = CFrame.new(831.05, 289.25, -2146.72),
    ["206"] = CFrame.new(854.30, 289.25, -2147.10),
    ["203"] = CFrame.new(757.47, 289.25, -2146.70),
    ["202"] = CFrame.new(733.03, 289.25, -2147.75),
    ["201"] = CFrame.new(709.24, 289.25, -2146.94),
    ["306"] = CFrame.new(853.46, 304.25, -2147.70),
    ["307"] = CFrame.new(828.98, 304.25, -2148.29),
    ["304"] = CFrame.new(807.26, 304.25, -2147.60),
    ["303"] = CFrame.new(755.42, 304.25, -2146.17),
    ["302"] = CFrame.new(732.17, 304.25, -2147.14),
    ["301"] = CFrame.new(709.00, 304.25, -2147.14),
    ["406"] = CFrame.new(852.46, 319.81, -2148.46),
    ["405"] = CFrame.new(829.44, 319.25, -2147.59),
    ["404"] = CFrame.new(806.47, 319.25, -2147.36),
    ["403"] = CFrame.new(754.37, 319.25, -2148.59),
    ["402"] = CFrame.new(730.98, 319.25, -2147.64),
    ["401"] = CFrame.new(707.84, 319.83, -2147.85),
    ["506"] = CFrame.new(852.75, 334.25, -2148.13),
    ["505"] = CFrame.new(829.67, 334.25, -2147.94),
    ["504"] = CFrame.new(806.47, 334.25, -2148.31),
    ["503"] = CFrame.new(754.72, 334.25, -2148.96),
    ["502"] = CFrame.new(730.67, 334.25, -2148.30),
    ["501"] = CFrame.new(707.39, 334.45, -2148.23),
}

local OrdenPuntos = {
    "106", "105", "104", "103", "102", "101",
    "206", "205", "204", "203", "202", "201",
    "307", "306", "304", "303", "302", "301",
    "406", "405", "404", "403", "402", "401",
    "506", "505", "504", "503", "502", "501",
}

local ModosNivel = {
    { texto = "المستوى 1 (طلب واحد)", pedidos = 1 },
    { texto = "المستوى 10 (طلبان)", pedidos = 2 },
    { texto = "المستوى 60 (3 طلبات)", pedidos = 3 },
}

local tiempoEsperaEntrega = 0.08
local esperaEntreRecogidas = 0.08
local radioPunto = 20

local indiceModo = 2
local puntoActual = "106"
local autoActivo = false
local ocupado = false
local esperandoEntrega = false
local cicloId = 0
local antiSitConn = nil
local antiJumpConn = nil
local antiVoidConn = nil
local antiVoidEnabled = false

local MainIdentifier = Instance.new("Folder")
MainIdentifier.Name = "RLTeamHUB_Main"
MainIdentifier.Parent = game.CoreGui

local function logMsg(txt)
    pcall(function()
        print("[Luau Engine | العمل التلقائي] " .. tostring(txt))
    end)
end

local function obtenerPersonaje()
    local character = LocalPlayer.Character
    if not character or not character.Parent then
        character = LocalPlayer.CharacterAdded:Wait()
    end
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    return character, rootPart, humanoid
end

local function obtenerPosicion(inst)
    if not inst then return nil end
    if inst:IsA("BasePart") then
        return inst.Position
    elseif inst:IsA("Attachment") then
        return inst.WorldPosition
    elseif inst:IsA("Model") then
        local hrp = inst:FindFirstChild("HumanoidRootPart") or inst.PrimaryPart
        if hrp and hrp:IsA("BasePart") then
            return hrp.Position
        end
        local parte = inst:FindFirstChildWhichIsA("BasePart", true)
        if parte then
            return parte.Position
        end
    end
    return nil
end

local function puntoMasCercano(pos)
    local mejorNombre = nil
    local mejorDist = math.huge
    for nombre, cf in pairs(Coordenadas) do
        if nombre ~= "PrimerTP" then
            local d = (cf.Position - pos).Magnitude
            if d < mejorDist then
                mejorDist = d
                mejorNombre = nombre
            end
        end
    end
    return mejorNombre, mejorDist
end

local function detectarPuntosObjetivo(cantidad, excluidosRondaMap)
    cantidad = cantidad or 1
    excluidosRondaMap = excluidosRondaMap or {}
    local mejoresScores = {}

    local okScan = pcall(function()
        for _, desc in ipairs(workspace:GetDescendants()) do
            local pos = nil
            if desc:IsA("ProximityPrompt") and desc.Enabled then
                pos = obtenerPosicion(desc.Parent)
            elseif desc:IsA("Model") and desc ~= LocalPlayer.Character and desc:FindFirstChildOfClass("Humanoid") then
                pos = obtenerPosicion(desc)
            end

            if pos then
                local nombre, dist = puntoMasCercano(pos)
                if nombre and dist <= radioPunto then
                    local yaUsadoEnRonda = excluidosRondaMap[nombre] and 40 or 0
                    local score = dist + yaUsadoEnRonda
                    if not mejoresScores[nombre] or score < mejoresScores[nombre] then
                        mejoresScores[nombre] = score
                    end
                end
            end
        end
    end)

    if not okScan then
        return {}
    end

    local candidatos = {}
    for nombre, score in pairs(mejoresScores) do
        table.insert(candidatos, { nombre = nombre, score = score })
    end

    table.sort(candidatos, function(a, b)
        return a.score < b.score
    end)

    local resultado = {}
    for i = 1, math.min(cantidad, #candidatos) do
        table.insert(resultado, candidatos[i].nombre)
    end

    return resultado
end

local function resolverSiguienteNumero(excluidosRondaMap, respaldo)
    local encontrados = detectarPuntosObjetivo(1, excluidosRondaMap)
    if encontrados[1] then
        return encontrados[1]
    end
    local sinExcluir = detectarPuntosObjetivo(1, {})
    return sinExcluir[1] or respaldo
end

local function pulsarE(veces, pausa)
    veces = veces or 1
    pausa = pausa or 0.05
    local _, rootPart = obtenerPersonaje()

    for _ = 1, veces do
        if rootPart and type(fireproximityprompt) == "function" then
            pcall(function()
                for _, desc in ipairs(workspace:GetDescendants()) do
                    if desc:IsA("ProximityPrompt") and desc.Enabled then
                        local pos = obtenerPosicion(desc.Parent)
                        if pos and (pos - rootPart.Position).Magnitude <= (desc.MaxActivationDistance + 8) then
                            fireproximityprompt(desc)
                        end
                    end
                end
            end)
        end

        if VirtualInputManager then
            pcall(function() VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game) end)
            task.wait(0.03)
            pcall(function() VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game) end)
        else
            task.wait(0.03)
        end

        task.wait(pausa)
    end
end

local function tpSentarSaltarE(cframeDestino, hacerE)
    if not cframeDestino then return end
    local _, rootPart, humanoid = obtenerPersonaje()
    if not rootPart then return end

    pcall(function()
        rootPart.AssemblyLinearVelocity = Vector3.zero
        rootPart.AssemblyAngularVelocity = Vector3.zero
        rootPart.CFrame = cframeDestino + Vector3.new(0, 1.2, 0)
        if humanoid then
            humanoid.Sit = true
        end
    end)

    task.wait(0.05)

    pcall(function()
        if humanoid and humanoid.Parent then
            humanoid.Sit = false
        end
    end)

    pcall(function()
        RunService.Heartbeat:Wait()
    end)

    pcall(function()
        if humanoid and humanoid.Parent then
            humanoid.Jump = true
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)

    task.wait(0.05)

    if hacerE then
        pulsarE(2, 0.05)
    end
end

local UIHidden = false
local currentTab = nil
local currentPage = nil
local Library = {}

function Library:CreateWindow(windowname)
    local fu8rj82n = Instance.new("ScreenGui")
    local GlowFrame = Instance.new("Frame")
    local GlowStroke = Instance.new("UIStroke")
    local GlowGradient = Instance.new("UIGradient")
    local GlowHaloFrame = Instance.new("Frame")
    local GlowHaloStroke = Instance.new("UIStroke")
    local Frame = Instance.new("Frame")
    local FrameCorner = Instance.new("UICorner")
    local FrameScale = Instance.new("UIScale")
    local DashBoard = Instance.new("Frame")
    local DashBoardCorner = Instance.new("UICorner")
    local DashBoardStroke = Instance.new("UIStroke")
    local TabScroll = Instance.new("ScrollingFrame")
    local TabListLayout = Instance.new("UIListLayout")
    local TabPadding = Instance.new("UIPadding")
    local PageContainer = Instance.new("Frame")
    local PageContainerCorner = Instance.new("UICorner")
    local PageContainerStroke = Instance.new("UIStroke")
    local PageFolder = Instance.new("Folder")
    local Title = Instance.new("TextLabel")
    local CloseWindowBtn = Instance.new("TextButton")
    local ExpandWindowBtn = Instance.new("TextButton")

    fu8rj82n.Name = "fu8rj82n"
    fu8rj82n.Parent = game.CoreGui
    fu8rj82n.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    fu8rj82n.ResetOnSpawn = false

    local baseSize = UDim2.new(0, 470, 0, 335)
    local expandedSize = UDim2.new(0, 600, 0, 415)
    local isExpanded = false

    GlowFrame.Name = "GlowFrame"
    GlowFrame.Parent = fu8rj82n
    GlowFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
    GlowFrame.BorderSizePixel = 0
    GlowFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    GlowFrame.Size = baseSize
    GlowFrame.BackgroundTransparency = 0.25
    GlowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    GlowFrame.ZIndex = 0
    Instance.new("UICorner", GlowFrame).CornerRadius = UDim.new(0, 8)

    GlowStroke.Name = "GlowStroke"
    GlowStroke.Parent = GlowFrame
    GlowStroke.Color = Color3.fromRGB(255, 255, 255)
    GlowStroke.Thickness = 2
    GlowStroke.LineJoinMode = Enum.LineJoinMode.Round
    GlowStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    GlowGradient.Name = "GlowGradient"
    GlowGradient.Parent = GlowStroke
    GlowGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.25, Color3.fromRGB(10, 10, 10)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(210, 210, 210)),
        ColorSequenceKeypoint.new(0.75, Color3.fromRGB(10, 10, 10)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 255, 255)),
    })
    playPulseGradient(GlowGradient, 4)

    GlowHaloFrame.Name = "GlowHaloFrame"
    GlowHaloFrame.Parent = GlowFrame
    GlowHaloFrame.BackgroundTransparency = 1
    GlowHaloFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    GlowHaloFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    GlowHaloFrame.Size = UDim2.new(1, 10, 1, 10)
    GlowHaloFrame.ZIndex = 0
    Instance.new("UICorner", GlowHaloFrame).CornerRadius = UDim.new(0, 12)

    GlowHaloStroke.Parent = GlowHaloFrame
    GlowHaloStroke.Color = Color3.fromRGB(255, 255, 255)
    GlowHaloStroke.Thickness = 1.5
    GlowHaloStroke.Transparency = 0.72
    GlowHaloStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    task.spawn(function()
        while GlowHaloStroke and GlowHaloStroke.Parent do
            local tw1 = TweenService:Create(GlowHaloStroke, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Transparency = 0.42 })
            tw1:Play()
            tw1.Completed:Wait()
            if not GlowHaloStroke or not GlowHaloStroke.Parent then break end
            local tw2 = TweenService:Create(GlowHaloStroke, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Transparency = 0.85 })
            tw2:Play()
            tw2.Completed:Wait()
        end
    end)

    Frame.Name = "Frame"
    Frame.Parent = fu8rj82n
    Frame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    Frame.Size = baseSize
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.ZIndex = 1

    FrameScale.Scale = 1
    FrameScale.Parent = Frame

    FrameCorner.CornerRadius = UDim.new(0, 8)
    FrameCorner.Name = "FrameCorner"
    FrameCorner.Parent = Frame

    local TopBarDivider = Instance.new("Frame")
    TopBarDivider.Name = "TopBarDivider"
    TopBarDivider.Parent = Frame
    TopBarDivider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    TopBarDivider.BackgroundTransparency = 0.85
    TopBarDivider.BorderSizePixel = 0
    TopBarDivider.Position = UDim2.new(0.02, 0, 0, 42)
    TopBarDivider.Size = UDim2.new(0.96, 0, 0, 1)
    TopBarDivider.ZIndex = 2

    DashBoard.Name = "DashBoard"
    DashBoard.Parent = Frame
    DashBoard.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    DashBoard.BorderSizePixel = 0
    DashBoard.Position = UDim2.new(0.02, 0, 0, 50)
    DashBoard.Size = UDim2.new(0.25, 0, 1, -60)
    DashBoard.ZIndex = 2

    DashBoardCorner.CornerRadius = UDim.new(0, 6)
    DashBoardCorner.Parent = DashBoard

    DashBoardStroke.Parent = DashBoard
    DashBoardStroke.Color = Color3.fromRGB(255, 255, 255)
    DashBoardStroke.Thickness = 1
    DashBoardStroke.Transparency = 0.78
    DashBoardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    TabScroll.Name = "TabContainer"
    TabScroll.Parent = DashBoard
    TabScroll.BackgroundTransparency = 1
    TabScroll.BorderSizePixel = 0
    TabScroll.Position = UDim2.new(0, 0, 0, 0)
    TabScroll.Size = UDim2.new(1, 0, 1, 0)
    TabScroll.ScrollBarThickness = 2
    TabScroll.ScrollBarImageColor3 = Color3.fromRGB(220, 220, 220)
    TabScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    TabScroll.ZIndex = 3

    TabListLayout.Parent = TabScroll
    TabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    TabListLayout.Padding = UDim.new(0, 6)

    TabPadding.Parent = TabScroll
    TabPadding.PaddingTop = UDim.new(0, 6)
    TabPadding.PaddingBottom = UDim.new(0, 6)

    TabListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        TabScroll.CanvasSize = UDim2.new(0, 0, 0, TabListLayout.AbsoluteContentSize.Y + 12)
    end)

    PageContainer.Name = "PageContainer"
    PageContainer.Parent = Frame
    PageContainer.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    PageContainer.BorderSizePixel = 0
    PageContainer.Position = UDim2.new(0.285, 0, 0, 50)
    PageContainer.Size = UDim2.new(0.695, 0, 1, -60)
    PageContainer.ZIndex = 2

    PageContainerCorner.CornerRadius = UDim.new(0, 6)
    PageContainerCorner.Parent = PageContainer

    PageContainerStroke.Parent = PageContainer
    PageContainerStroke.Color = Color3.fromRGB(255, 255, 255)
    PageContainerStroke.Thickness = 1
    PageContainerStroke.Transparency = 0.78
    PageContainerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    PageFolder.Name = "PageFolder"
    PageFolder.Parent = PageContainer

    Title.Name = "Title"
    Title.Parent = Frame
    Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0.03, 0, 0, 5)
    Title.Size = UDim2.new(0.72, 0, 0, 32)
    Title.Font = Enum.Font.GothamBold
    Title.Text = windowname or "Luau Engine"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 13
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.ZIndex = 3

    ExpandWindowBtn.Name = "ExpandWindowBtn"
    ExpandWindowBtn.Parent = Frame
    ExpandWindowBtn.AnchorPoint = Vector2.new(1, 0)
    ExpandWindowBtn.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
    ExpandWindowBtn.BorderSizePixel = 0
    ExpandWindowBtn.Position = UDim2.new(1, -44, 0, 8)
    ExpandWindowBtn.Size = UDim2.new(0, 26, 0, 26)
    ExpandWindowBtn.Font = Enum.Font.GothamBold
    ExpandWindowBtn.Text = "+"
    ExpandWindowBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ExpandWindowBtn.TextSize = 14
    ExpandWindowBtn.AutoButtonColor = false
    ExpandWindowBtn.ZIndex = 4
    Instance.new("UICorner", ExpandWindowBtn).CornerRadius = UDim.new(0, 5)
    local ExpandStroke = Instance.new("UIStroke")
    ExpandStroke.Parent = ExpandWindowBtn
    ExpandStroke.Color = Color3.fromRGB(255, 255, 255)
    ExpandStroke.Thickness = 1
    ExpandStroke.Transparency = 0.55

    CloseWindowBtn.Name = "CloseWindowBtn"
    CloseWindowBtn.Parent = Frame
    CloseWindowBtn.AnchorPoint = Vector2.new(1, 0)
    CloseWindowBtn.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
    CloseWindowBtn.BorderSizePixel = 0
    CloseWindowBtn.Position = UDim2.new(1, -12, 0, 8)
    CloseWindowBtn.Size = UDim2.new(0, 26, 0, 26)
    CloseWindowBtn.Font = Enum.Font.GothamBold
    CloseWindowBtn.Text = "X"
    CloseWindowBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseWindowBtn.TextSize = 12
    CloseWindowBtn.AutoButtonColor = false
    CloseWindowBtn.ZIndex = 4
    Instance.new("UICorner", CloseWindowBtn).CornerRadius = UDim.new(0, 5)
    local CloseStroke = Instance.new("UIStroke")
    CloseStroke.Parent = CloseWindowBtn
    CloseStroke.Color = Color3.fromRGB(255, 255, 255)
    CloseStroke.Thickness = 1
    CloseStroke.Transparency = 0.55

    local function bindBtnAnim(btn, stroke)
        btn.MouseEnter:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.18), { BackgroundColor3 = Color3.fromRGB(255, 255, 255), TextColor3 = Color3.fromRGB(0, 0, 0) }):Play()
            if stroke then TweenService:Create(stroke, TweenInfo.new(0.18), { Transparency = 0 }):Play() end
        end)
        btn.MouseLeave:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.18), { BackgroundColor3 = Color3.fromRGB(14, 14, 14), TextColor3 = Color3.fromRGB(255, 255, 255) }):Play()
            if stroke then TweenService:Create(stroke, TweenInfo.new(0.18), { Transparency = 0.55 }):Play() end
        end)
    end
    bindBtnAnim(ExpandWindowBtn, ExpandStroke)
    bindBtnAnim(CloseWindowBtn, CloseStroke)

    local function setWindowVisibility(hidden)
        UIHidden = hidden
        if hidden then
            TweenService:Create(FrameScale, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Scale = 0.94 }):Play()
            task.delay(0.2, function()
                if UIHidden then
                    fu8rj82n.Enabled = false
                    GlowFrame.Visible = false
                end
            end)
        else
            fu8rj82n.Enabled = true
            GlowFrame.Visible = true
            FrameScale.Scale = 0.94
            TweenService:Create(FrameScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
        end
    end

    CloseWindowBtn.MouseButton1Click:Connect(function()
        setWindowVisibility(true)
    end)

    ExpandWindowBtn.MouseButton1Click:Connect(function()
        isExpanded = not isExpanded
        local nextSize = isExpanded and expandedSize or baseSize
        ExpandWindowBtn.Text = isExpanded and "-" or "+"
        TweenService:Create(Frame, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Size = nextSize }):Play()
        TweenService:Create(GlowFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Size = nextSize }):Play()
    end)

    local dragging, dragInput, dragStart, startPos
    local function update(input)
        local delta = input.Position - dragStart
        local pos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        Frame.Position = pos
        GlowFrame.Position = pos
    end
    Frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    Frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            update(input)
        end
    end)

    local FloatButton = Instance.new("ScreenGui")
    FloatButton.Name = "FloatButton"
    FloatButton.Parent = game.CoreGui
    FloatButton.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    FloatButton.ResetOnSpawn = false

    local FloatMain = Instance.new("ImageButton")
    FloatMain.Name = "FloatMain"
    FloatMain.Parent = FloatButton
    FloatMain.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
    FloatMain.Position = UDim2.new(0.015, 0, 0.5, -22)
    FloatMain.Size = UDim2.new(0, 44, 0, 44)
    FloatMain.Image = "rbxassetid://104430657984183"
    FloatMain.ScaleType = Enum.ScaleType.Fit
    FloatMain.ZIndex = 10
    FloatMain.Active = true
    Instance.new("UICorner", FloatMain).CornerRadius = UDim.new(0.28, 0)

    local FloatStroke = Instance.new("UIStroke")
    FloatStroke.Parent = FloatMain
    FloatStroke.Color = Color3.fromRGB(255, 255, 255)
    FloatStroke.Thickness = 1.4
    makeMonoGradient(FloatStroke)

    local floatScale = Instance.new("UIScale")
    floatScale.Parent = FloatMain

    local floatDragging, floatDragInput, floatDragStart, floatStartPos
    local floatMoved = false
    FloatMain.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            floatDragging = true
            floatMoved = false
            floatDragStart = input.Position
            floatStartPos = FloatMain.Position
            TweenService:Create(floatScale, TweenInfo.new(0.1), { Scale = 0.92 }):Play()
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    floatDragging = false
                    TweenService:Create(floatScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
                end
            end)
        end
    end)
    FloatMain.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            floatDragInput = input
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if input == floatDragInput and floatDragging then
            local delta = input.Position - floatDragStart
            if delta.Magnitude > 5 then floatMoved = true end
            FloatMain.Position = UDim2.new(floatStartPos.X.Scale, floatStartPos.X.Offset + delta.X, floatStartPos.Y.Scale, floatStartPos.Y.Offset + delta.Y)
        end
    end)

    FloatMain.MouseButton1Click:Connect(function()
        if not floatMoved then
            setWindowVisibility(not UIHidden)
        end
    end)

    UIS.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == Enum.KeyCode.B then
            setWindowVisibility(not UIHidden)
        end
    end)

    local PageYep = {}

    local function selectTab(tab, page)
        for _, v in ipairs(PageFolder:GetChildren()) do
            if v:IsA("ScrollingFrame") then
                v.Visible = (v == page)
            end
        end
        if currentTab and currentTab ~= tab then
            TweenService:Create(currentTab, TweenInfo.new(0.18), { TextTransparency = 0.4, BackgroundColor3 = Color3.fromRGB(16, 16, 16) }):Play()
            local prevInd = currentTab:FindFirstChild("TabIndicator")
            if prevInd then TweenService:Create(prevInd, TweenInfo.new(0.18), { Size = UDim2.new(0, 3, 0, 0) }):Play() end
        end
        TweenService:Create(tab, TweenInfo.new(0.18), { TextTransparency = 0, BackgroundColor3 = Color3.fromRGB(30, 30, 30) }):Play()
        local ind = tab:FindFirstChild("TabIndicator")
        if ind then TweenService:Create(ind, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 3, 0.65, 0) }):Play() end
        currentTab = tab
        currentPage = page
        page.CanvasPosition = Vector2.new(0, 0)
    end

    function PageYep:addPage(pagename, elementspacing, isDefault)
        local Tab = Instance.new("TextButton")
        local TabIndicator = Instance.new("Frame")
        local Page = Instance.new("ScrollingFrame")
        local PageLayout = Instance.new("UIListLayout")
        local PagePadding = Instance.new("UIPadding")

        Tab.Name = pagename .. "_Tab"
        Tab.Parent = TabScroll
        Tab.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
        Tab.BorderSizePixel = 0
        Tab.Size = UDim2.new(1, -10, 0, 30)
        Tab.AutoButtonColor = false
        Tab.Font = Enum.Font.GothamSemibold
        Tab.Text = pagename
        Tab.TextColor3 = Color3.fromRGB(255, 255, 255)
        Tab.TextSize = 11
        Tab.TextTransparency = 0.4
        Tab.ZIndex = 4
        Instance.new("UICorner", Tab).CornerRadius = UDim.new(0, 6)

        local tabStroke = Instance.new("UIStroke", Tab)
        tabStroke.Color = Color3.fromRGB(255, 255, 255)
        tabStroke.Thickness = 0.8
        tabStroke.Transparency = 0.78

        TabIndicator.Name = "TabIndicator"
        TabIndicator.Parent = Tab
        TabIndicator.AnchorPoint = Vector2.new(0, 0.5)
        TabIndicator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TabIndicator.BorderSizePixel = 0
        TabIndicator.Position = UDim2.new(0, 4, 0.5, 0)
        TabIndicator.Size = UDim2.new(0, 3, 0, 0)
        TabIndicator.ZIndex = 5
        Instance.new("UICorner", TabIndicator).CornerRadius = UDim.new(1, 0)

        Page.Name = pagename .. "_Page"
        Page.Parent = PageFolder
        Page.Active = true
        Page.BackgroundTransparency = 1
        Page.BorderSizePixel = 0
        Page.Size = UDim2.new(1, 0, 1, 0)
        Page.ScrollBarThickness = 3
        Page.ScrollBarImageColor3 = Color3.fromRGB(220, 220, 220)
        Page.ScrollBarImageTransparency = 0.55
        Page.CanvasSize = UDim2.new(0, 0, 0, 0)
        Page.Visible = false

        PageLayout.Parent = Page
        PageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
        PageLayout.Padding = UDim.new(0, elementspacing or 6)

        PagePadding.Parent = Page
        PagePadding.PaddingTop = UDim.new(0, 6)
        PagePadding.PaddingBottom = UDim.new(0, 8)

        PageLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            Page.CanvasSize = UDim2.new(0, 0, 0, PageLayout.AbsoluteContentSize.Y + 16)
        end)

        Tab.MouseButton1Click:Connect(function()
            selectTab(Tab, Page)
        end)

        if isDefault or currentTab == nil then
            selectTab(Tab, Page)
        end

        local Elements = {}

        function Elements:addSection(sectionName)
            local SectionFrame = Instance.new("Frame")
            SectionFrame.Parent = Page
            SectionFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
            SectionFrame.BackgroundTransparency = 0.4
            SectionFrame.BorderSizePixel = 0
            SectionFrame.Size = UDim2.new(0.96, 0, 0, 22)
            Instance.new("UICorner", SectionFrame).CornerRadius = UDim.new(0, 4)

            local SectionStroke = Instance.new("UIStroke", SectionFrame)
            SectionStroke.Color = Color3.fromRGB(255, 255, 255)
            SectionStroke.Transparency = 0.7
            SectionStroke.Thickness = 0.9

            local SideLine = Instance.new("Frame")
            SideLine.Parent = SectionFrame
            SideLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            SideLine.BorderSizePixel = 0
            SideLine.Position = UDim2.new(0, 4, 0.25, 0)
            SideLine.Size = UDim2.new(0, 3, 0.5, 0)
            Instance.new("UICorner", SideLine).CornerRadius = UDim.new(0, 2)

            local SectionTitle = Instance.new("TextLabel")
            SectionTitle.Parent = SectionFrame
            SectionTitle.BackgroundTransparency = 1
            SectionTitle.Position = UDim2.new(0, 13, 0, 0)
            SectionTitle.Size = UDim2.new(1, -18, 1, 0)
            SectionTitle.Font = Enum.Font.GothamBold
            SectionTitle.Text = sectionName or "قسم"
            SectionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
            SectionTitle.TextSize = 10
            SectionTitle.TextXAlignment = Enum.TextXAlignment.Left
        end

        function Elements:addStatusBox(initialText)
            local Holder = Instance.new("Frame")
            Holder.Parent = Page
            Holder.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
            Holder.BorderSizePixel = 0
            Holder.Size = UDim2.new(0.96, 0, 0, 44)
            Instance.new("UICorner", Holder).CornerRadius = UDim.new(0, 5)

            local stroke = Instance.new("UIStroke", Holder)
            stroke.Color = Color3.fromRGB(255, 255, 255)
            stroke.Thickness = 0.9
            stroke.Transparency = 0.65

            local lbl = Instance.new("TextLabel")
            lbl.Parent = Holder
            lbl.BackgroundTransparency = 1
            lbl.Position = UDim2.new(0, 8, 0, 4)
            lbl.Size = UDim2.new(1, -16, 1, -8)
            lbl.Font = Enum.Font.GothamSemibold
            lbl.Text = initialText or ""
            lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
            lbl.TextSize = 10
            lbl.TextWrapped = true
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextYAlignment = Enum.TextYAlignment.Center

            return {
                SetText = function(txt)
                    if lbl and lbl.Parent then
                        lbl.Text = tostring(txt)
                    end
                end
            }
        end

        function Elements:addButton(buttonName, callback)
            local Holder = Instance.new("Frame")
            Holder.Parent = Page
            Holder.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
            Holder.BorderSizePixel = 0
            Holder.Size = UDim2.new(0.96, 0, 0, 28)
            Instance.new("UICorner", Holder).CornerRadius = UDim.new(0, 5)

            local stroke = Instance.new("UIStroke", Holder)
            stroke.Color = Color3.fromRGB(255, 255, 255)
            stroke.Thickness = 0.85
            stroke.Transparency = 0.75

            local btn = Instance.new("TextButton")
            btn.Parent = Holder
            btn.BackgroundTransparency = 1
            btn.Size = UDim2.new(1, 0, 1, 0)
            btn.AutoButtonColor = false
            btn.Font = Enum.Font.GothamSemibold
            btn.Text = buttonName
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.TextSize = 11

            btn.MouseEnter:Connect(function()
                TweenService:Create(Holder, TweenInfo.new(0.18), { BackgroundColor3 = Color3.fromRGB(28, 28, 28) }):Play()
                TweenService:Create(stroke, TweenInfo.new(0.18), { Transparency = 0.3 }):Play()
            end)
            btn.MouseLeave:Connect(function()
                TweenService:Create(Holder, TweenInfo.new(0.18), { BackgroundColor3 = Color3.fromRGB(18, 18, 18) }):Play()
                TweenService:Create(stroke, TweenInfo.new(0.18), { Transparency = 0.75 }):Play()
            end)
            btn.MouseButton1Click:Connect(function()
                pcall(callback or function() end)
            end)

            return {
                SetText = function(txt)
                    btn.Text = tostring(txt)
                end,
                SetActiveVisual = function(active)
                    Holder.BackgroundColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(18, 18, 18)
                    btn.TextColor3 = active and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
                end
            }
        end

        function Elements:addToggle(toggleName, defaultState, callback)
            local enabled = defaultState and true or false
            local Holder = Instance.new("Frame")
            Holder.Parent = Page
            Holder.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
            Holder.BorderSizePixel = 0
            Holder.Size = UDim2.new(0.96, 0, 0, 28)
            Instance.new("UICorner", Holder).CornerRadius = UDim.new(0, 5)

            local stroke = Instance.new("UIStroke", Holder)
            stroke.Color = Color3.fromRGB(255, 255, 255)
            stroke.Thickness = 0.8
            stroke.Transparency = 0.8

            local title = Instance.new("TextLabel")
            title.Parent = Holder
            title.BackgroundTransparency = 1
            title.Position = UDim2.new(0.03, 0, 0, 0)
            title.Size = UDim2.new(0.72, 0, 1, 0)
            title.Font = Enum.Font.GothamSemibold
            title.Text = toggleName
            title.TextColor3 = Color3.fromRGB(255, 255, 255)
            title.TextSize = 11
            title.TextXAlignment = Enum.TextXAlignment.Left

            local track = Instance.new("Frame")
            track.Parent = Holder
            track.AnchorPoint = Vector2.new(1, 0.5)
            track.Position = UDim2.new(0.97, 0, 0.5, 0)
            track.Size = UDim2.new(0, 36, 0, 18)
            track.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
            Instance.new("UICorner", track).CornerRadius = UDim.new(0.5, 0)

            local tStroke = Instance.new("UIStroke", track)
            tStroke.Color = Color3.fromRGB(255, 255, 255)
            tStroke.Thickness = 1.2
            tStroke.Transparency = 0.55

            local ball = Instance.new("Frame")
            ball.Parent = track
            ball.AnchorPoint = Vector2.new(0, 0.5)
            ball.Position = UDim2.new(0.1, 0, 0.5, 0)
            ball.Size = UDim2.new(0, 12, 0, 12)
            ball.BackgroundColor3 = Color3.fromRGB(160, 160, 160)
            Instance.new("UICorner", ball).CornerRadius = UDim.new(0.5, 0)

            local btn = Instance.new("TextButton")
            btn.Parent = Holder
            btn.BackgroundTransparency = 1
            btn.Size = UDim2.new(1, 0, 1, 0)
            btn.Text = ""

            local function applyVisual(state)
                enabled = state
                if state then
                    TweenService:Create(ball, TweenInfo.new(0.18), { Position = UDim2.new(0.56, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(0, 0, 0) }):Play()
                    TweenService:Create(track, TweenInfo.new(0.18), { BackgroundColor3 = Color3.fromRGB(255, 255, 255) }):Play()
                    TweenService:Create(tStroke, TweenInfo.new(0.18), { Transparency = 0 }):Play()
                else
                    TweenService:Create(ball, TweenInfo.new(0.18), { Position = UDim2.new(0.1, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(160, 160, 160) }):Play()
                    TweenService:Create(track, TweenInfo.new(0.18), { BackgroundColor3 = Color3.fromRGB(12, 12, 12) }):Play()
                    TweenService:Create(tStroke, TweenInfo.new(0.18), { Transparency = 0.55 }):Play()
                end
            end

            applyVisual(enabled)

            btn.MouseButton1Click:Connect(function()
                enabled = not enabled
                applyVisual(enabled)
                pcall(callback or function() end, enabled)
            end)

            return {
                SetState = function(state)
                    applyVisual(state and true or false)
                end,
                GetState = function()
                    return enabled
                end
            }
        end

        function Elements:addTextBox(labelText, placeholder, initialValue, onFocusLost)
            local Holder = Instance.new("Frame")
            Holder.Parent = Page
            Holder.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
            Holder.BorderSizePixel = 0
            Holder.Size = UDim2.new(0.96, 0, 0, 28)
            Instance.new("UICorner", Holder).CornerRadius = UDim.new(0, 5)

            local title = Instance.new("TextLabel")
            title.Parent = Holder
            title.BackgroundTransparency = 1
            title.Position = UDim2.new(0.03, 0, 0, 0)
            title.Size = UDim2.new(0.56, 0, 1, 0)
            title.Font = Enum.Font.GothamSemibold
            title.Text = labelText
            title.TextColor3 = Color3.fromRGB(255, 255, 255)
            title.TextSize = 11
            title.TextXAlignment = Enum.TextXAlignment.Left

            local box = Instance.new("TextBox")
            box.Parent = Holder
            box.AnchorPoint = Vector2.new(1, 0.5)
            box.Position = UDim2.new(0.97, 0, 0.5, 0)
            box.Size = UDim2.new(0.36, 0, 0, 20)
            box.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
            box.Font = Enum.Font.GothamSemibold
            box.PlaceholderText = placeholder or ""
            box.Text = tostring(initialValue or "")
            box.TextColor3 = Color3.fromRGB(255, 255, 255)
            box.TextSize = 10
            box.ClearTextOnFocus = false
            Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)

            local bStroke = Instance.new("UIStroke", box)
            bStroke.Color = Color3.fromRGB(255, 255, 255)
            bStroke.Thickness = 0.85
            bStroke.Transparency = 0.55

            box.FocusLost:Connect(function()
                pcall(onFocusLost or function() end, box.Text, box)
            end)

            return {
                SetText = function(txt)
                    if box and box.Parent and not box:IsFocused() then
                        box.Text = tostring(txt)
                    end
                end,
                GetText = function()
                    return box.Text
                end
            }
        end

        function Elements:addPointRow(nombrePunto, onFix, onTp)
            local row = Instance.new("Frame")
            row.Parent = Page
            row.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
            row.BorderSizePixel = 0
            row.Size = UDim2.new(0.96, 0, 0, 30)
            Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

            local stroke = Instance.new("UIStroke", row)
            stroke.Color = Color3.fromRGB(255, 255, 255)
            stroke.Thickness = 0.75
            stroke.Transparency = 0.8

            local lbl = Instance.new("TextLabel")
            lbl.Parent = row
            lbl.BackgroundTransparency = 1
            lbl.Position = UDim2.new(0.03, 0, 0, 0)
            lbl.Size = UDim2.new(0.42, 0, 1, 0)
            lbl.Font = Enum.Font.GothamSemibold
            lbl.Text = "نقطة " .. nombrePunto
            lbl.TextColor3 = Color3.fromRGB(240, 240, 240)
            lbl.TextSize = 11
            lbl.TextXAlignment = Enum.TextXAlignment.Left

            local function makeMiniBtn(text, posX, width, cb)
                local b = Instance.new("TextButton")
                b.Parent = row
                b.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
                b.Position = UDim2.new(posX, 0, 0.5, -10)
                b.Size = UDim2.new(width, 0, 0, 20)
                b.Font = Enum.Font.GothamBold
                b.Text = text
                b.TextColor3 = Color3.fromRGB(255, 255, 255)
                b.TextSize = 9
                b.AutoButtonColor = false
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)

                local s = Instance.new("UIStroke", b)
                s.Color = Color3.fromRGB(255, 255, 255)
                s.Thickness = 0.85
                s.Transparency = 0.55

                b.MouseButton1Click:Connect(function()
                    pcall(cb)
                end)
                return b
            end

            makeMiniBtn("تثبيت", 0.48, 0.21, onFix)
            makeMiniBtn("انتقال + E", 0.72, 0.25, onTp)
        end

        return Elements
    end

    return PageYep, setWindowVisibility
end

local GUI, setWindowVisibility = Library:CreateWindow("Luau Engine | " .. MapName)

local tabAuto = GUI:addPage("العمل التلقائي", 6, true)
local tabPoints = GUI:addPage("النقاط", 5, false)
local tabSettings = GUI:addPage("الإعدادات", 6, false)

tabAuto:addSection("التحكم")
local statusBox = tabAuto:addStatusBox("النقطة: " .. puntoActual .. " | " .. ModosNivel[indiceModo].texto .. " (متاح)\nجاهز")

local function actualizarEstado(msg)
    local modoTxt = ModosNivel[indiceModo].texto
    local tpEstado = esperandoEntrega and "مقفل" or "متاح"
    statusBox.SetText("النقطة: " .. puntoActual .. " | " .. modoTxt .. " (" .. tpEstado .. ")\n" .. tostring(msg))
end

local puntoBoxApi = nil

local function setPunto(nuevo, msg)
    if Coordenadas[nuevo] and nuevo ~= "PrimerTP" then
        puntoActual = nuevo
        if puntoBoxApi then puntoBoxApi.SetText(nuevo) end
        actualizarEstado(msg or ("النقطة: " .. nuevo))
        return true
    end
    return false
end

local autoBtnApi = nil

local function resetearEstadoUI()
    autoActivo = false
    esperandoEntrega = false
    ocupado = false
    if autoBtnApi then
        autoBtnApi.SetText("بدء العمل التلقائي")
        autoBtnApi.SetActiveVisual(false)
    end
    actualizarEstado("متوقف")
end

local function detenerAuto()
    cicloId = cicloId + 1
    autoActivo = false
    esperandoEntrega = false
    ocupado = false
    resetearEstadoUI()
end

local function esperarEntrega(indicePedido, totalPedidos, idActual)
    esperandoEntrega = true
    local inicio = os.clock()
    while autoActivo and cicloId == idActual and (os.clock() - inicio) < tiempoEsperaEntrega do
        actualizarEstado("جاري التسليم [" .. indicePedido .. "/" .. totalPedidos .. "] في " .. puntoActual .. "...")
        pulsarE(1, 0.05)
        task.wait(0.05)
    end
    esperandoEntrega = false
end

local nivelBtnApi = nil
nivelBtnApi = tabAuto:addButton("الوضع: " .. ModosNivel[indiceModo].texto, function()
    indiceModo = (indiceModo % #ModosNivel) + 1
    nivelBtnApi.SetText("الوضع: " .. ModosNivel[indiceModo].texto)
    actualizarEstado("تم التغيير إلى " .. ModosNivel[indiceModo].texto)
end)

autoBtnApi = tabAuto:addButton("بدء العمل التلقائي", function()
    if autoActivo then
        detenerAuto()
        return
    end

    if puntoBoxApi then
        local limpio = puntoBoxApi.GetText():gsub("%s+", "")
        if Coordenadas[limpio] and limpio ~= "PrimerTP" then
            puntoActual = limpio
        end
    end

    cicloId = cicloId + 1
    local idActual = cicloId
    autoActivo = true
    esperandoEntrega = false
    autoBtnApi.SetText("إيقاف العمل التلقائي")
    autoBtnApi.SetActiveVisual(true)
    logMsg("بدء الدورة #" .. idActual)

    task.spawn(function()
        local okLoop, errLoop = pcall(function()
            while autoActivo and cicloId == idActual do
                local totalPedidos = ModosNivel[indiceModo].pedidos

                for p = 1, totalPedidos do
                    if not autoActivo or cicloId ~= idActual then break end
                    ocupado = true
                    actualizarEstado("جاري الاستلام [" .. p .. "/" .. totalPedidos .. "] من نقطة البداية...")
                    tpSentarSaltarE(Coordenadas["PrimerTP"], true)
                    ocupado = false
                    if p < totalPedidos and autoActivo and cicloId == idActual then
                        task.wait(esperaEntreRecogidas)
                    end
                end

                if not autoActivo or cicloId ~= idActual then break end
                task.wait(0.05)

                local excluidosRonda = {}
                local predetectados = detectarPuntosObjetivo(totalPedidos, excluidosRonda)

                for p = 1, totalPedidos do
                    if not autoActivo or cicloId ~= idActual then break end
                    local respaldo = predetectados[p] or puntoActual
                    local destino = resolverSiguienteNumero(excluidosRonda, respaldo)

                    if Coordenadas[destino] then
                        puntoActual = destino
                        if puntoBoxApi then puntoBoxApi.SetText(destino) end
                        excluidosRonda[destino] = true
                        logMsg("الوجهة #" .. tostring(destino))

                        ocupado = true
                        actualizarEstado("جاري التسليم [" .. p .. "/" .. totalPedidos .. "] -> #" .. destino)
                        tpSentarSaltarE(Coordenadas[destino], true)
                        ocupado = false

                        if autoActivo and cicloId == idActual then
                            esperarEntrega(p, totalPedidos, idActual)
                        end
                    else
                        actualizarEstado("إحداثية غير صالحة: " .. tostring(destino))
                        task.wait(0.05)
                    end
                end
            end
        end)

        if not okLoop then
            logMsg("خطأ في الحلقة: " .. tostring(errLoop))
        end

        if cicloId == idActual then
            resetearEstadoUI()
        end
    end)
end)

tabAuto:addSection("إجراءات سريعة")

tabAuto:addButton("انتقال البداية + E", function()
    if esperandoEntrega then
        actualizarEstado("مقفل: لا يمكن العودة لنقطة البداية قبل التسليم.")
        return
    end
    if ocupado then return end
    ocupado = true
    actualizarEstado("جاري الانتقال لنقطة البداية + E...")
    tpSentarSaltarE(Coordenadas["PrimerTP"], true)
    ocupado = false
    actualizarEstado("جاهز")
end)

tabAuto:addButton("ضغط زر E", function()
    pulsarE(2, 0.05)
end)

tabAuto:addButton("اكتشاف الموقع", function()
    local detectados = detectarPuntosObjetivo(1, {})
    if detectados[1] then
        setPunto(detectados[1], "تم اكتشاف النقطة " .. detectados[1])
    else
        actualizarEstado("لم يتم اكتشاف نقطة جديدة، البقاء على " .. puntoActual)
    end
end)

puntoBoxApi = tabAuto:addTextBox("النقطة الحالية", "مثال: 106", puntoActual, function(txt)
    local limpio = txt:gsub("%s+", "")
    if not setPunto(limpio, "تم تثبيت النقطة " .. limpio) then
        puntoBoxApi.SetText(puntoActual)
        actualizarEstado("نقطة غير صالحة، البقاء على " .. puntoActual)
    end
end)

tabPoints:addSection("الإحداثيات (" .. tostring(#OrdenPuntos) .. ")")
for _, nombrePunto in ipairs(OrdenPuntos) do
    tabPoints:addPointRow(
        nombrePunto,
        function()
            setPunto(nombrePunto, "تم التثبيت يدوياً على " .. nombrePunto)
        end,
        function()
            if ocupado then return end
            ocupado = true
            setPunto(nombrePunto, "جاري الانتقال إلى " .. nombrePunto .. "...")
            tpSentarSaltarE(Coordenadas[nombrePunto], true)
            ocupado = false
            actualizarEstado("جاهز في " .. nombrePunto)
        end
    )
end

tabSettings:addSection("الأوقات والكشف")

tabSettings:addTextBox("انتظار التسليم", "0.08", tostring(tiempoEsperaEntrega), function(txt)
    local v = tonumber(txt)
    if v and v >= 0 then
        tiempoEsperaEntrega = v
        actualizarEstado("انتظار التسليم: " .. tostring(v))
    end
end)

tabSettings:addTextBox("انتظار الاستلام", "0.08", tostring(esperaEntreRecogidas), function(txt)
    local v = tonumber(txt)
    if v and v >= 0 then
        esperaEntreRecogidas = v
        actualizarEstado("انتظار الاستلام: " .. tostring(v))
    end
end)

tabSettings:addTextBox("نطاق الكشف", "20", tostring(radioPunto), function(txt)
    local v = tonumber(txt)
    if v and v > 0 then
        radioPunto = v
        actualizarEstado("نطاق الكشف: " .. tostring(v))
    end
end)

tabSettings:addSection("الحماية")

tabSettings:addToggle("منع الجلوس", false, function(state)
    if antiSitConn then
        antiSitConn:Disconnect()
        antiSitConn = nil
    end
    if state then
        antiSitConn = RunService.Stepped:Connect(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and hum.Sit then
                hum.Sit = false
            end
        end)
    end
end)

tabSettings:addToggle("منع القفز", false, function(state)
    if antiJumpConn then
        antiJumpConn:Disconnect()
        antiJumpConn = nil
    end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if state then
        if hum then hum.JumpPower = 0 end
        antiJumpConn = LocalPlayer.CharacterAdded:Connect(function(c)
            local h = c:WaitForChild("Humanoid", 10)
            if h then h.JumpPower = 0 end
        end)
    else
        if hum then hum.JumpPower = 50 end
    end
end)

tabSettings:addToggle("منع السقوط", false, function(state)
    antiVoidEnabled = state
    if antiVoidConn then
        antiVoidConn:Disconnect()
        antiVoidConn = nil
    end
    if not state then return end
    local safeCF = nil
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    antiVoidConn = RunService.Heartbeat:Connect(function()
        if not antiVoidEnabled then return end
        local ch = LocalPlayer.Character
        local r = ch and ch:FindFirstChild("HumanoidRootPart")
        local h = ch and ch:FindFirstChildOfClass("Humanoid")
        if not r or not h or h.Health <= 0 then return end
        params.FilterDescendantsInstances = { ch }
        if workspace:Raycast(r.Position, Vector3.new(0, -9e9, 0), params) then
            if r.AssemblyLinearVelocity.Y > -30 then
                safeCF = r.CFrame
            end
        elseif r.AssemblyLinearVelocity.Y < -60 or r.Position.Y < -150 then
            r.AssemblyLinearVelocity = Vector3.zero
            r.CFrame = safeCF and (safeCF + Vector3.new(0, 4, 0)) or CFrame.new(r.Position.X, 150, r.Position.Z)
        end
    end)
end)

tabSettings:addSection("الواجهة")

tabSettings:addButton("إخفاء القائمة (B)", function()
    setWindowVisibility(not UIHidden)
end)

tabSettings:addButton("إزالة السكربت نهائياً", function()
    detenerAuto()
    if antiSitConn then antiSitConn:Disconnect() end
    if antiJumpConn then antiJumpConn:Disconnect() end
    if antiVoidConn then antiVoidConn:Disconnect() end
    DestroyAll()
end)

notify("Luau Engine", "تم تحميل العمل التلقائي للمستخدم " .. LocalPlayer.Name, 4)
