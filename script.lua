---------------------------------------------------------
-- 0. Key Verification System (텔레포트 시 자동 유지 기능 추가)
---------------------------------------------------------
local CORRECT_KEY = "NELT1234!"

-- 전역 변수로 인증 상태 확인
if getgenv().NeltKeyVerified then
    if initializeMainScript then
        initializeMainScript()
    end
    return
end

-- 다른 게임이나 서버로 이동(텔레포트)할 때 인증 상태와 코드를 자동 실행하도록 큐에 등록
local teleportService = game:GetService("TeleportService")
local StarterGui = game:GetService("StarterGui")

if syn and syn.queue_on_teleport then
    syn.queue_on_teleport('getgenv().NeltKeyVerified = true; loadstring(game:HttpGet("당신의_스크립트_주소"))()')
elseif queue_on_teleport then
    queue_on_teleport('getgenv().NeltKeyVerified = true; loadstring(game:HttpGet("당신의_스크립트_주소"))()')
end

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

if CoreGui:FindFirstChild("KeySystem_Gui") then
    CoreGui.KeySystem_Gui:Destroy()
end

local keyGui = Instance.new("ScreenGui")
keyGui.Name = "KeySystem_Gui"
keyGui.ResetOnSpawn = false
keyGui.Parent = CoreGui

local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 320, 0, 180)
keyFrame.Position = UDim2.new(0.5, -160, 0.4, -90)
keyFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
keyFrame.BorderSizePixel = 0
keyFrame.Active = true
keyFrame.Parent = keyGui
Instance.new("UICorner", keyFrame).CornerRadius = UDim.new(0, 8)

-- Key UI 드래그 기능
local draggingKey, dragInputKey, dragStartKey, startPosKey
keyFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingKey = true
        dragStartKey = input.Position
        startPosKey = keyFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then draggingKey = false end
        end)
    end
end)
keyFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInputKey = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInputKey and draggingKey then
        local delta = input.Position - dragStartKey
        keyFrame.Position = UDim2.new(startPosKey.X.Scale, startPosKey.X.Offset + delta.X, startPosKey.Y.Scale, startPosKey.Y.Offset + delta.Y)
    end
end)

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, 0, 0, 40)
keyTitle.BackgroundTransparency = 1
keyTitle.Text = "Nelt PANEL - Key Verification"
keyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
keyTitle.TextSize = 16
keyTitle.Font = Enum.Font.SourceSansBold
keyTitle.Parent = keyFrame

local keyTextBox = Instance.new("TextBox")
keyTextBox.Size = UDim2.new(0.8, 0, 0, 35)
keyTextBox.Position = UDim2.new(0.1, 0, 0.3, 0)
keyTextBox.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
keyTextBox.Text = ""
keyTextBox.PlaceholderText = "Enter Key Here..."
keyTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyTextBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
keyTextBox.Font = Enum.Font.SourceSans
keyTextBox.TextSize = 14
keyTextBox.ClearTextOnFocus = false
keyTextBox.Parent = keyFrame
Instance.new("UICorner", keyTextBox).CornerRadius = UDim.new(0, 6)

local submitBtn = Instance.new("TextButton")
submitBtn.Size = UDim2.new(0.8, 0, 0, 35)
submitBtn.Position = UDim2.new(0.1, 0, 0.6, 0)
submitBtn.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
submitBtn.Text = "Confirm Key"
submitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
submitBtn.Font = Enum.Font.SourceSansBold
submitBtn.TextSize = 14
submitBtn.Parent = keyFrame
Instance.new("UICorner", submitBtn).CornerRadius = UDim.new(0, 6)

local closeKeyBtn = Instance.new("TextButton")
closeKeyBtn.Size = UDim2.new(0, 22, 0, 22)
closeKeyBtn.Position = UDim2.new(1, -27, 0, 5)
closeKeyBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
closeKeyBtn.Text = "X"
closeKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeKeyBtn.Font = Enum.Font.SourceSansBold
closeKeyBtn.TextSize = 14
closeKeyBtn.Parent = keyFrame
Instance.new("UICorner", closeKeyBtn).CornerRadius = UDim.new(0, 5)

closeKeyBtn.MouseButton1Click:Connect(function()
    keyGui:Destroy()
end)

submitBtn.MouseButton1Click:Connect(function()
    if keyTextBox.Text == CORRECT_KEY then
        getgenv().NeltKeyVerified = true
        keyGui:Destroy()
        initializeMainScript()
    else
        keyTextBox.Text = ""
        keyTextBox.PlaceholderText = "Wrong Key!"
    end
end)

---------------------------------------------------------
-- 메인 메커니즘 함수 정의 (기능 동일)
---------------------------------------------------------
function initializeMainScript()
    getgenv().ESP_Enabled = getgenv().ESP_Enabled or false
    getgenv().ESP_Color = getgenv().ESP_Color or Color3.fromRGB(255, 60, 60)
    getgenv().ESP_Transparency = getgenv().ESP_Transparency or 0.5

    getgenv().Fly_Enabled = getgenv().Fly_Enabled or false
    getgenv().Fly_Speed = getgenv().Fly_Speed or 30

    getgenv().Aimbot_Enabled = getgenv().Aimbot_Enabled or false
    getgenv().Aimbot_FOV_Radius = getgenv().Aimbot_FOV_Radius or 180
    getgenv().Aimbot_Smoothness = getgenv().Aimbot_Smoothness or 1.0
    getgenv().Aimbot_TargetPart = getgenv().Aimbot_TargetPart or "Head"
    getgenv().Aimbot_TargetNPC = getgenv().Aimbot_TargetNPC or true

    getgenv().Hitbox_Enabled = getgenv().Hitbox_Enabled or false
    getgenv().Hitbox_Size = getgenv().Hitbox_Size or 5

    getgenv().Noclip_Enabled = getgenv().Noclip_Enabled or false
    getgenv().Speed_Enabled = getgenv().Speed_Enabled or false
    getgenv().WalkSpeed = getgenv().WalkSpeed or 16
    getgenv().Invis_Enabled = getgenv().Invis_Enabled or false
    
    getgenv().Jump_Enabled = getgenv().Jump_Enabled or false
    getgenv().JumpPower = getgenv().JumpPower or 50
    getgenv().InfJump_Enabled = getgenv().InfJump_Enabled or false

    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local Workspace = game:GetService("Workspace")
    local LocalPlayer = Players.LocalPlayer

    getgenv().ESP_Connections = getgenv().ESP_Connections or {}
    getgenv().ESP_Objects = getgenv().ESP_Objects or {}
    getgenv().Fly_Connections = getgenv().Fly_Connections or {}
    getgenv().Aimbot_Connections = getgenv().Aimbot_Connections or {}
    getgenv().Hitbox_Connections = getgenv().Hitbox_Connections or {}
    getgenv().Noclip_Connections = getgenv().Noclip_Connections or {}
    getgenv().Speed_Connections = getgenv().Speed_Connections or {}
    getgenv().Invis_Connections = getgenv().Invis_Connections or {}
    getgenv().Jump_Connections = getgenv().Jump_Connections or {}
    getgenv().InfJump_Connections = getgenv().InfJump_Connections or {}

    local function cleanupConnections(targetTable)
        for _, conn in pairs(targetTable) do
            if conn and typeof(conn) == "RBXScriptConnection" then 
                conn:Disconnect() 
            end
        end
        return {}
    end

    ---------------------------------------------------------
    -- 1. FOV Circle & Aimbot (Player + NPC)
    ---------------------------------------------------------
    getgenv().Aimbot_Connections = cleanupConnections(getgenv().Aimbot_Connections)

    local fovCircle = Drawing.new("Circle")
    fovCircle.Thickness = 2
    fovCircle.NumSides = 64
    fovCircle.Radius = getgenv().Aimbot_FOV_Radius
    fovCircle.Filled = false
    fovCircle.Visible = getgenv().Aimbot_Enabled
    fovCircle.Color = getgenv().ESP_Color

    local isAiming = false

    local function getTargetPart(character)
        if not character then return nil end
        if getgenv().Aimbot_TargetPart == "Head" then
            return character:FindFirstChild("Head")
        else
            return character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
        end
    end

    local function getClosestTargetInFOV()
        local camera = Workspace.CurrentCamera
        if not camera then return nil, nil end

        local screenCenter = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
        local closestTarget = nil
        local targetPartInst = nil
        local shortestDistance = getgenv().Aimbot_FOV_Radius

        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                if humanoid and humanoid.Health > 0 then
                    local part = getTargetPart(player.Character)
                    if part then
                        local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
                        if onScreen then
                            local distFromCenter = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
                            if distFromCenter < shortestDistance then
                                shortestDistance = distFromCenter
                                closestTarget = player.Character
                                targetPartInst = part
                            end
                        end
                    end
                end
            end
        end

        if getgenv().Aimbot_TargetNPC then
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Model") and obj ~= LocalPlayer.Character then
                    local humanoid = obj:FindFirstChildOfClass("Humanoid")
                    local isPlayerModel = Players:GetPlayerFromCharacter(obj)
                    
                    if humanoid and humanoid.Health > 0 and not isPlayerModel then
                        local part = getTargetPart(obj)
                        if part then
                            local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
                            if onScreen then
                                local distFromCenter = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
                                if distFromCenter < shortestDistance then
                                    shortestDistance = distFromCenter
                                    closestTarget = obj
                                    targetPartInst = part
                                end
                            end
                        end
                    end
                end
            end
        end

        return closestTarget, targetPartInst
    end

    local aimConn1 = UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.UserInputType == Enum.UserInputType.MouseButton2 then
            isAiming = true
        end
    end)

    local aimConn2 = UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton2 then
            isAiming = false
        end
    end)

    local aimRenderConn = RunService.RenderStepped:Connect(function()
        local camera = Workspace.CurrentCamera
        if not camera then return end

        local screenCenter = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
        
        fovCircle.Position = screenCenter
        fovCircle.Radius = getgenv().Aimbot_FOV_Radius
        fovCircle.Visible = getgenv().Aimbot_Enabled
        fovCircle.Color = getgenv().ESP_Color

        if getgenv().Aimbot_Enabled and isAiming then
            local targetChar, targetPart = getClosestTargetInFOV()
            if targetChar and targetPart then
                local screenPos, onScreen = camera:WorldToViewportPoint(targetPart.Position)
                if onScreen then
                    local smoothness = math.clamp(getgenv().Aimbot_Smoothness, 0.1, 10)
                    local targetCF = CFrame.new(camera.CFrame.Position, targetPart.Position)
                    local alpha = math.clamp(1 / smoothness, 0.05, 1)
                    camera.CFrame = camera.CFrame:Lerp(targetCF, alpha)
                end
            end
        end
    end)

    table.insert(getgenv().Aimbot_Connections, aimConn1)
    table.insert(getgenv().Aimbot_Connections, aimConn2)
    table.insert(getgenv().Aimbot_Connections, aimRenderConn)

    ---------------------------------------------------------
    -- 1.5. 히트박스 확장 (Hitbox Extender) 제어 로직
    ---------------------------------------------------------
    local originalSizes = {}

    local function stopHitbox()
        getgenv().Hitbox_Connections = cleanupConnections(getgenv().Hitbox_Connections)
        for _, player in ipairs(Players:GetPlayers()) do
            if player.Character then
                local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                if hrp and originalSizes[hrp] then
                    hrp.Size = originalSizes[hrp]
                    hrp.Transparency = 1
                    hrp.CanCollide = false
                end
            end
        end
        originalSizes = {}
    end

    local function startHitbox()
        stopHitbox()
        table.insert(getgenv().Hitbox_Connections, RunService.RenderStepped:Connect(function()
            if not getgenv().Hitbox_Enabled then stopHitbox() return end
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                    local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                    if hrp and humanoid and humanoid.Health > 0 then
                        if not originalSizes[hrp] then
                            originalSizes[hrp] = hrp.Size
                        end
                        hrp.Size = Vector3.new(getgenv().Hitbox_Size, getgenv().Hitbox_Size, getgenv().Hitbox_Size)
                        hrp.Transparency = 0.75
                        hrp.CanCollide = false
                    end
                end
            end
        end))
    end

    ---------------------------------------------------------
    -- 2. ESP 제어 로직
    ---------------------------------------------------------
    local function removePlayerESP(player)
        if getgenv().ESP_Objects[player] then
            local objs = getgenv().ESP_Objects[player]
            if objs.Highlight and objs.Highlight.Parent then objs.Highlight:Destroy() end
            if objs.Billboard and objs.Billboard.Parent then objs.Billboard:Destroy() end
            if objs.BoxGui and objs.BoxGui.Parent then objs.BoxGui:Destroy() end
            getgenv().ESP_Objects[player] = nil
        end
    end

    local function removeAllESP()
        getgenv().ESP_Connections = cleanupConnections(getgenv().ESP_Connections)
        for player in pairs(getgenv().ESP_Objects) do
            removePlayerESP(player)
        end
    end

    local function applyESP(player)
        if player == LocalPlayer then return end

        local function setupESP(char)
            if not char then return end
            removePlayerESP(player)

            local head = char:WaitForChild("Head", 5)
            local hrp = char:WaitForChild("HumanoidRootPart", 5)
            local humanoid = char:WaitForChild("Humanoid", 5)
            if not head or not hrp or not humanoid then return end

            local highlight = Instance.new("Highlight")
            highlight.Name = "ESP_Highlight"
            highlight.FillColor = getgenv().ESP_Color
            highlight.FillTransparency = getgenv().ESP_Transparency
            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
            highlight.OutlineTransparency = 0
            highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            highlight.Parent = char

            local bgui = Instance.new("BillboardGui")
            bgui.Name = "ESP_Billboard"
            bgui.Adornee = head
            bgui.Size = UDim2.new(0, 200, 0, 40)
            bgui.StudsOffset = Vector3.new(0, 2.5, 0)
            bgui.AlwaysOnTop = true
            bgui.Parent = head

            local textLabel = Instance.new("TextLabel")
            textLabel.Size = UDim2.new(1, 0, 1, 0)
            textLabel.BackgroundTransparency = 1
            textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            textLabel.TextStrokeTransparency = 0
            textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            textLabel.TextSize = 14
            textLabel.Font = Enum.Font.SourceSansBold
            textLabel.Text = player.DisplayName
            textLabel.Parent = bgui

            local boxGui = Instance.new("BillboardGui")
            boxGui.Name = "ESP_BoxGui"
            boxGui.Adornee = hrp
            boxGui.Size = UDim2.new(4.5, 0, 6, 0)
            boxGui.AlwaysOnTop = true
            boxGui.Parent = hrp

            local boxFrame = Instance.new("Frame")
            boxFrame.Size = UDim2.new(1, 0, 1, 0)
            boxFrame.BackgroundTransparency = 1
            boxFrame.BorderSizePixel = 4
            boxFrame.BorderColor3 = getgenv().ESP_Color
            boxFrame.Parent = boxGui

            local boxUIStroke = Instance.new("UIStroke")
            boxUIStroke.Color = Color3.fromRGB(0, 0, 0)
            boxUIStroke.Thickness = 1
            boxUIStroke.Parent = boxFrame

            getgenv().ESP_Objects[player] = {
                Highlight = highlight, Billboard = bgui, Label = textLabel,
                BoxGui = boxGui, BoxFrame = boxFrame, HRP = hrp, Humanoid = humanoid
            }

            humanoid.Died:Connect(function() removePlayerESP(player) end)
        end

        if player.Character then setupESP(player.Character) end
        table.insert(getgenv().ESP_Connections, player.CharacterAdded:Connect(setupESP))
        table.insert(getgenv().ESP_Connections, player.CharacterRemoving:Connect(function() removePlayerESP(player) end))
    end

    local function startESP()
        removeAllESP()
        for _, p in ipairs(Players:GetPlayers()) do applyESP(p) end
        table.insert(getgenv().ESP_Connections, Players.PlayerAdded:Connect(applyESP))
        table.insert(getgenv().ESP_Connections, Players.PlayerRemoving:Connect(removePlayerESP))

        local lastUpdate = 0
        table.insert(getgenv().ESP_Connections, RunService.RenderStepped:Connect(function()
            if tick() - lastUpdate < 0.05 then return end
            lastUpdate = tick()

            local myChar = LocalPlayer.Character
            local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")

            for player, objs in pairs(getgenv().ESP_Objects) do
                if objs.Highlight then objs.Highlight.FillColor = getgenv().ESP_Color end
                if objs.BoxFrame then objs.BoxFrame.BorderColor3 = getgenv().ESP_Color end
                if objs.Label and objs.HRP then
                    if objs.Humanoid and objs.Humanoid.Health <= 0 then
                        objs.Label.Text = ""
                        if objs.BoxGui then objs.BoxGui.Enabled = false end
                        continue
                    else
                        if objs.BoxGui then objs.BoxGui.Enabled = true end
                    end
                    if myHRP then
                        local dist = math.floor((myHRP.Position - objs.HRP.Position).Magnitude)
                        objs.Label.Text = string.format("%s\n[%d Studs]", player.DisplayName, dist)
                    else
                        objs.Label.Text = player.DisplayName
                    end
                end
            end
        end))
    end

    ---------------------------------------------------------
    -- 3. Fly 제어 로직
    ---------------------------------------------------------
    local bodyVelocity, bodyGyro

    local function stopFly()
        getgenv().Fly_Connections = cleanupConnections(getgenv().Fly_Connections)
        if bodyVelocity then bodyVelocity:Destroy() bodyVelocity = nil end
        if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then humanoid.PlatformStand = false end
        end
    end

    local function startFly()
        stopFly()
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not humanoid then return end

        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        bodyVelocity.Velocity = Vector3.zero
        bodyVelocity.Parent = hrp

        bodyGyro = Instance.new("BodyGyro")
        bodyGyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
        bodyGyro.CFrame = hrp.CFrame
        bodyGyro.Parent = hrp

        humanoid.PlatformStand = true

        table.insert(getgenv().Fly_Connections, RunService.Stepped:Connect(function()
            if not getgenv().Fly_Enabled or not char or not hrp or not humanoid or humanoid.Health <= 0 then
                stopFly() return
            end
            local camera = Workspace.CurrentCamera
            if not camera then return end

            local moveVector = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveVector = moveVector + camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveVector = moveVector - camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveVector = moveVector - camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveVector = moveVector + camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveVector = moveVector + Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveVector = moveVector - Vector3.new(0, 1, 0) end

            if moveVector.Magnitude > 0 then moveVector = moveVector.Unit end
            bodyVelocity.Velocity = moveVector * getgenv().Fly_Speed
            bodyGyro.CFrame = camera.CFrame
        end))
    end

    ---------------------------------------------------------
    -- 4. 벽뚫 (Noclip)
    ---------------------------------------------------------
    local function stopNoclip() getgenv().Noclip_Connections = cleanupConnections(getgenv().Noclip_Connections) end
    local function startNoclip()
        stopNoclip()
        table.insert(getgenv().Noclip_Connections, RunService.Stepped:Connect(function()
            if not getgenv().Noclip_Enabled then stopNoclip() return end
            local char = LocalPlayer.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
                end
            end
        end))
    end

    ---------------------------------------------------------
    -- 5. 스피드핵 (SpeedHack)
    ---------------------------------------------------------
    local function stopSpeed()
        getgenv().Speed_Connections = cleanupConnections(getgenv().Speed_Connections)
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then humanoid.WalkSpeed = 16 end
        end
    end
    local function startSpeed()
        stopSpeed()
        table.insert(getgenv().Speed_Connections, RunService.RenderStepped:Connect(function()
            if not getgenv().Speed_Enabled then stopSpeed() return end
            local char = LocalPlayer.Character
            if char then
                local humanoid = char:FindFirstChildOfClass("Humanoid")
                if humanoid then humanoid.WalkSpeed = getgenv().WalkSpeed end
            end
        end))
    end

    ---------------------------------------------------------
    -- 6. 점프력 조절 (JumpPower)
    ---------------------------------------------------------
    local function stopJump()
        getgenv().Jump_Connections = cleanupConnections(getgenv().Jump_Connections)
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.UseJumpPower = true
                humanoid.JumpPower = 50
            end
        end
    end
    local function startJump()
        stopJump()
        table.insert(getgenv().Jump_Connections, RunService.RenderStepped:Connect(function()
            if not getgenv().Jump_Enabled then stopJump() return end
            local char = LocalPlayer.Character
            if char then
                local humanoid = char:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid.UseJumpPower = true
                    humanoid.JumpPower = getgenv().JumpPower
                end
            end
        end))
    end

    ---------------------------------------------------------
    -- 7. 무한 점프 (Infinity Jump)
    ---------------------------------------------------------
    local function stopInfJump()
        getgenv().InfJump_Connections = cleanupConnections(getgenv().InfJump_Connections)
    end
    local function startInfJump()
        stopInfJump()
        table.insert(getgenv().InfJump_Connections, UserInputService.JumpRequest:Connect(function()
            if getgenv().InfJump_Enabled then
                local char = LocalPlayer.Character
                if char then
                    local humanoid = char:FindFirstChildOfClass("Humanoid")
                    if humanoid then
                        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                end
            end
        end))
    end

    ---------------------------------------------------------
    -- 8. 플레이어 투명화 (Invisibility)
    ---------------------------------------------------------
    local function stopInvis()
        getgenv().Invis_Connections = cleanupConnections(getgenv().Invis_Connections)
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.Transparency = 0
                elseif part:IsA("Decal") then part.Transparency = 0 end
            end
        end
    end
    local function startInvis()
        stopInvis()
        table.insert(getgenv().Invis_Connections, RunService.RenderStepped:Connect(function()
            if not getgenv().Invis_Enabled then stopInvis() return end
            local char = LocalPlayer.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.Transparency = 1
                    elseif part:IsA("Decal") then part.Transparency = 1 end
                end
            end
        end))
    end

    ---------------------------------------------------------
    -- 9. GUI 생성 로직
    ---------------------------------------------------------
    local function createUI()
        if CoreGui:FindFirstChild("ESP_Menu_Gui") then
            CoreGui.ESP_Menu_Gui:Destroy()
        end

        local gui = Instance.new("ScreenGui")
        gui.Name = "ESP_Menu_Gui"
        gui.ResetOnSpawn = false
        gui.Parent = CoreGui

        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(0, 240, 0, 480)
        frame.Position = UDim2.new(0, 20, 0.1, 0)
        frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        frame.BorderSizePixel = 0
        frame.Active = true
        frame.Parent = gui

        -- 드래그 기능
        local dragging, dragInput, dragStart, startPos
        frame.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = input.Position
                startPos = frame.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then dragging = false end
                end)
            end
        end)
        frame.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                dragInput = input
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if input == dragInput and dragging then
                local delta = input.Position - dragStart
                frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end)

        Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

        local title = Instance.new("TextLabel")
        title.Size = UDim2.new(1, -60, 0, 32)
        title.Position = UDim2.new(0, 10, 0, 0)
        title.BackgroundTransparency = 1
        title.Text = "Nelt PANEL"
        title.TextColor3 = Color3.fromRGB(255, 255, 255)
        title.TextSize = 15
        title.Font = Enum.Font.SourceSansBold
        title.TextXAlignment = Enum.TextXAlignment.Left
        title.Parent = frame

        local openBtn = Instance.new("TextButton")
        openBtn.Size = UDim2.new(0, 70, 0, 35)
        openBtn.Position = UDim2.new(1, -85, 1, -45)
        openBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
        openBtn.Text = "Nelt"
        openBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        openBtn.Font = Enum.Font.SourceSansBold
        openBtn.TextSize = 14
        openBtn.Visible = false
        openBtn.Parent = gui
        Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 8)
        Instance.new("UIStroke", openBtn).Color = Color3.fromRGB(80, 80, 90)

        local minBtn = Instance.new("TextButton")
        minBtn.Size = UDim2.new(0, 22, 0, 22)
        minBtn.Position = UDim2.new(1, -52, 0, 5)
        minBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        minBtn.Text = "-"
        minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        minBtn.Font = Enum.Font.SourceSansBold
        minBtn.TextSize = 16
        minBtn.Parent = frame
        Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 5)

        local closeBtn = Instance.new("TextButton")
        closeBtn.Size = UDim2.new(0, 22, 0, 22)
        closeBtn.Position = UDim2.new(1, -27, 0, 5)
        closeBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
        closeBtn.Text = "X"
        closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        closeBtn.Font = Enum.Font.SourceSansBold
        closeBtn.TextSize = 14
        closeBtn.Parent = frame
        Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)

        minBtn.MouseButton1Click:Connect(function() frame.Visible = false openBtn.Visible = true end)
        openBtn.MouseButton1Click:Connect(function() frame.Visible = true openBtn.Visible = false end)
        closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

        local tabMainBtn = Instance.new("TextButton")
        tabMainBtn.Size = UDim2.new(0.42, 0, 0, 32)
        tabMainBtn.Position = UDim2.new(0.075, 0, 0, 36)
        tabMainBtn.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
        tabMainBtn.Text = "Main (Visual)"
        tabMainBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        tabMainBtn.Font = Enum.Font.SourceSansBold
        tabMainBtn.TextSize = 13
        tabMainBtn.Parent = frame
        Instance.new("UICorner", tabMainBtn).CornerRadius = UDim.new(0, 6)

        local tabPlayerBtn = Instance.new("TextButton")
        tabPlayerBtn.Size = UDim2.new(0.42, 0, 0, 32)
        tabPlayerBtn.Position = UDim2.new(0.505, 0, 0, 36)
        tabPlayerBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        tabPlayerBtn.Text = "Player (Move)"
        tabPlayerBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        tabPlayerBtn.Font = Enum.Font.SourceSansBold
        tabPlayerBtn.TextSize = 13
        tabPlayerBtn.Parent = frame
        Instance.new("UICorner", tabPlayerBtn).CornerRadius = UDim.new(0, 6)

        local mainContainer = Instance.new("ScrollingFrame")
        mainContainer.Size = UDim2.new(1, 0, 1, -80)
        mainContainer.Position = UDim2.new(0, 0, 0, 75)
        mainContainer.BackgroundTransparency = 1
        mainContainer.CanvasSize = UDim2.new(0, 0, 0, 460)
        mainContainer.ScrollBarThickness = 4
        mainContainer.Visible = true
        mainContainer.Parent = frame

        local playerContainer = Instance.new("ScrollingFrame")
        playerContainer.Size = UDim2.new(1, 0, 1, -80)
        playerContainer.Position = UDim2.new(0, 0, 0, 75)
        playerContainer.BackgroundTransparency = 1
        playerContainer.CanvasSize = UDim2.new(0, 0, 0, 420)
        playerContainer.ScrollBarThickness = 4
        playerContainer.Visible = false
        playerContainer.Parent = frame

        tabMainBtn.MouseButton1Click:Connect(function()
            mainContainer.Visible = true
            playerContainer.Visible = false
            tabMainBtn.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
            tabMainBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            tabPlayerBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
            tabPlayerBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        end)

        tabPlayerBtn.MouseButton1Click:Connect(function()
            mainContainer.Visible = false
            playerContainer.Visible = true
            tabPlayerBtn.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
            tabPlayerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            tabMainBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
            tabMainBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        end)

        -- [Main 탭]
        local espBtn = Instance.new("TextButton")
        espBtn.Size = UDim2.new(0.85, 0, 0, 32)
        espBtn.Position = UDim2.new(0.075, 0, 0, 10)
        espBtn.BackgroundColor3 = getgenv().ESP_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        espBtn.Text = getgenv().ESP_Enabled and "ESP: ON" or "ESP: OFF"
        espBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        espBtn.Font = Enum.Font.SourceSansBold
        espBtn.TextSize = 13
        espBtn.Parent = mainContainer
        Instance.new("UICorner", espBtn).CornerRadius = UDim.new(0, 6)
        espBtn.MouseButton1Click:Connect(function()
            getgenv().ESP_Enabled = not getgenv().ESP_Enabled
            espBtn.Text = getgenv().ESP_Enabled and "ESP: ON" or "ESP: OFF"
            espBtn.BackgroundColor3 = getgenv().ESP_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
            if getgenv().ESP_Enabled then startESP() else removeAllESP() end
        end)

        local espColors = {
            {name = "Red", color = Color3.fromRGB(255, 60, 60)},
            {name = "Green", color = Color3.fromRGB(60, 255, 60)},
            {name = "Blue", color = Color3.fromRGB(60, 120, 255)},
            {name = "Yellow", color = Color3.fromRGB(255, 255, 60)},
            {name = "Purple", color = Color3.fromRGB(200, 60, 255)},
            {name = "White", color = Color3.fromRGB(255, 255, 255)}
        }
        local espColorBtn = Instance.new("TextButton")
        espColorBtn.Size = UDim2.new(0.85, 0, 0, 32)
        espColorBtn.Position = UDim2.new(0.075, 0, 0, 52)
        espColorBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        local currentName = "Red"
        for _, info in ipairs(espColors) do if info.color == getgenv().ESP_Color then currentName = info.name break end end
        espColorBtn.Text = "ESP Color: " .. currentName
        espColorBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        espColorBtn.Font = Enum.Font.SourceSans
        espColorBtn.TextSize = 13
        espColorBtn.Parent = mainContainer
        Instance.new("UICorner", espColorBtn).CornerRadius = UDim.new(0, 6)
        espColorBtn.MouseButton1Click:Connect(function()
            local idx = 1
            for i, info in ipairs(espColors) do if info.color == getgenv().ESP_Color then idx = i break end end
            local nextIdx = (idx % #espColors) + 1
            getgenv().ESP_Color = espColors[nextIdx].color
            espColorBtn.Text = "ESP Color: " .. espColors[nextIdx].name
        end)

        local aimBtn = Instance.new("TextButton")
        aimBtn.Size = UDim2.new(0.85, 0, 0, 32)
        aimBtn.Position = UDim2.new(0.075, 0, 0, 94)
        aimBtn.BackgroundColor3 = getgenv().Aimbot_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        aimBtn.Text = getgenv().Aimbot_Enabled and "Aimbot: ON (RMB)" or "Aimbot: OFF (RMB)"
        aimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        aimBtn.Font = Enum.Font.SourceSansBold
        aimBtn.TextSize = 13
        aimBtn.Parent = mainContainer
        Instance.new("UICorner", aimBtn).CornerRadius = UDim.new(0, 6)
        aimBtn.MouseButton1Click:Connect(function()
            getgenv().Aimbot_Enabled = not getgenv().Aimbot_Enabled
            aimBtn.Text = getgenv().Aimbot_Enabled and "Aimbot: ON (RMB)" or "Aimbot: OFF (RMB)"
            aimBtn.BackgroundColor3 = getgenv().Aimbot_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        end)

        local npcAimBtn = Instance.new("TextButton")
        npcAimBtn.Size = UDim2.new(0.85, 0, 0, 32)
        npcAimBtn.Position = UDim2.new(0.075, 0, 0, 136)
        npcAimBtn.BackgroundColor3 = getgenv().Aimbot_TargetNPC and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        npcAimBtn.Text = getgenv().Aimbot_TargetNPC and "Target NPC: ON" or "Target NPC: OFF"
        npcAimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        npcAimBtn.Font = Enum.Font.SourceSansBold
        npcAimBtn.TextSize = 13
        npcAimBtn.Parent = mainContainer
        Instance.new("UICorner", npcAimBtn).CornerRadius = UDim.new(0, 6)
        npcAimBtn.MouseButton1Click:Connect(function()
            getgenv().Aimbot_TargetNPC = not getgenv().Aimbot_TargetNPC
            npcAimBtn.Text = getgenv().Aimbot_TargetNPC and "Target NPC: ON" or "Target NPC: OFF"
            npcAimBtn.BackgroundColor3 = getgenv().Aimbot_TargetNPC and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        end)

        local fovControlFrame = Instance.new("Frame")
        fovControlFrame.Size = UDim2.new(0.85, 0, 0, 32)
        fovControlFrame.Position = UDim2.new(0.075, 0, 0, 178)
        fovControlFrame.BackgroundTransparency = 1
        fovControlFrame.Parent = mainContainer

        local subFovBtn = Instance.new("TextButton", fovControlFrame)
        subFovBtn.Size = UDim2.new(0, 32, 1, 0)
        subFovBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        subFovBtn.Text = "-"
        subFovBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        subFovBtn.Font = Enum.Font.SourceSansBold
        subFovBtn.TextSize = 14
        Instance.new("UICorner", subFovBtn).CornerRadius = UDim.new(0, 6)

        local fovSizeBox = Instance.new("TextBox", fovControlFrame)
        fovSizeBox.Size = UDim2.new(1, -72, 1, 0)
        fovSizeBox.Position = UDim2.new(0, 36, 0, 0)
        fovSizeBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        fovSizeBox.Text = "FOV Size: " .. tostring(getgenv().Aimbot_FOV_Radius)
        fovSizeBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        fovSizeBox.Font = Enum.Font.SourceSansBold
        fovSizeBox.TextSize = 13
        Instance.new("UICorner", fovSizeBox).CornerRadius = UDim.new(0, 6)

        local addFovBtn = Instance.new("TextButton", fovControlFrame)
        addFovBtn.Size = UDim2.new(0, 32, 1, 0)
        addFovBtn.Position = UDim2.new(1, -32, 0, 0)
        addFovBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        addFovBtn.Text = "+"
        addFovBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        addFovBtn.Font = Enum.Font.SourceSansBold
        addFovBtn.TextSize = 14
        Instance.new("UICorner", addFovBtn).CornerRadius = UDim.new(0, 6)

        local function updateFovRadius(val)
            local num = tonumber(val)
            if num then
                num = math.clamp(math.floor(num), 20, 500)
                getgenv().Aimbot_FOV_Radius = num
                fovSizeBox.Text = "FOV Size: " .. tostring(num)
            else
                local cleaned = tonumber(string.match(fovSizeBox.Text, "%d+"))
                if cleaned then
                    getgenv().Aimbot_FOV_Radius = math.clamp(cleaned, 20, 500)
                end
                fovSizeBox.Text = "FOV Size: " .. tostring(getgenv().Aimbot_FOV_Radius)
            end
        end
        fovSizeBox.FocusLost:Connect(function() updateFovRadius(fovSizeBox.Text) end)
        subFovBtn.MouseButton1Click:Connect(function() updateFovRadius(getgenv().Aimbot_FOV_Radius - 20) end)
        addFovBtn.MouseButton1Click:Connect(function() updateFovRadius(getgenv().Aimbot_FOV_Radius + 20) end)

        local hitboxBtn = Instance.new("TextButton")
        hitboxBtn.Size = UDim2.new(0.85, 0, 0, 32)
        hitboxBtn.Position = UDim2.new(0.075, 0, 0, 220)
        hitboxBtn.BackgroundColor3 = getgenv().Hitbox_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        hitboxBtn.Text = getgenv().Hitbox_Enabled and "Hitbox Extender: ON" or "Hitbox Extender: OFF"
        hitboxBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        hitboxBtn.Font = Enum.Font.SourceSansBold
        hitboxBtn.TextSize = 13
        hitboxBtn.Parent = mainContainer
        Instance.new("UICorner", hitboxBtn).CornerRadius = UDim.new(0, 6)
        hitboxBtn.MouseButton1Click:Connect(function()
            getgenv().Hitbox_Enabled = not getgenv().Hitbox_Enabled
            hitboxBtn.Text = getgenv().Hitbox_Enabled and "Hitbox Extender: ON" or "Hitbox Extender: OFF"
            hitboxBtn.BackgroundColor3 = getgenv().Hitbox_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
            if getgenv().Hitbox_Enabled then startHitbox() else stopHitbox() end
        end)

        local hitboxControlFrame = Instance.new("Frame")
        hitboxControlFrame.Size = UDim2.new(0.85, 0, 0, 32)
        hitboxControlFrame.Position = UDim2.new(0.075, 0, 0, 262)
        hitboxControlFrame.BackgroundTransparency = 1
        hitboxControlFrame.Parent = mainContainer

        local subHitboxBtn = Instance.new("TextButton", hitboxControlFrame)
        subHitboxBtn.Size = UDim2.new(0, 32, 1, 0)
        subHitboxBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        subHitboxBtn.Text = "-"
        subHitboxBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        subHitboxBtn.Font = Enum.Font.SourceSansBold
        subHitboxBtn.TextSize = 14
        Instance.new("UICorner", subHitboxBtn).CornerRadius = UDim.new(0, 6)

        local hitboxSizeBox = Instance.new("TextBox", hitboxControlFrame)
        hitboxSizeBox.Size = UDim2.new(1, -72, 1, 0)
        hitboxSizeBox.Position = UDim2.new(0, 36, 0, 0)
        hitboxSizeBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        hitboxSizeBox.Text = "Size: " .. tostring(getgenv().Hitbox_Size)
        hitboxSizeBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        hitboxSizeBox.Font = Enum.Font.SourceSansBold
        hitboxSizeBox.TextSize = 13
        Instance.new("UICorner", hitboxSizeBox).CornerRadius = UDim.new(0, 6)

        local addHitboxBtn = Instance.new("TextButton", hitboxControlFrame)
        addHitboxBtn.Size = UDim2.new(0, 32, 1, 0)
        addHitboxBtn.Position = UDim2.new(1, -32, 0, 0)
        addHitboxBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        addHitboxBtn.Text = "+"
        addHitboxBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        addHitboxBtn.Font = Enum.Font.SourceSansBold
        addHitboxBtn.TextSize = 14
        Instance.new("UICorner", addHitboxBtn).CornerRadius = UDim.new(0, 6)

        local function updateHitboxSize(val)
            local num = tonumber(val)
            if num then
                num = math.clamp(math.floor(num), 2, 50)
                getgenv().Hitbox_Size = num
                hitboxSizeBox.Text = "Size: " .. tostring(num)
            else
                local cleaned = tonumber(string.match(hitboxSizeBox.Text, "%d+"))
                if cleaned then
                    getgenv().Hitbox_Size = math.clamp(cleaned, 2, 50)
                end
                hitboxSizeBox.Text = "Size: " .. tostring(getgenv().Hitbox_Size)
            end
        end
        hitboxSizeBox.FocusLost:Connect(function() updateHitboxSize(hitboxSizeBox.Text) end)
        subHitboxBtn.MouseButton1Click:Connect(function() updateHitboxSize(getgenv().Hitbox_Size - 2) end)
        addHitboxBtn.MouseButton1Click:Connect(function() updateHitboxSize(getgenv().Hitbox_Size + 2) end)

        local aimSmoothFrame = Instance.new("Frame")
        aimSmoothFrame.Size = UDim2.new(0.85, 0, 0, 32)
        aimSmoothFrame.Position = UDim2.new(0.075, 0, 0, 304)
        aimSmoothFrame.BackgroundTransparency = 1
        aimSmoothFrame.Parent = mainContainer

        local subAimBtn = Instance.new("TextButton", aimSmoothFrame)
        subAimBtn.Size = UDim2.new(0, 32, 1, 0)
        subAimBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        subAimBtn.Text = "-"
        subAimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        subAimBtn.Font = Enum.Font.SourceSansBold
        subAimBtn.TextSize = 14
        Instance.new("UICorner", subAimBtn).CornerRadius = UDim.new(0, 6)

        local aimSmoothBox = Instance.new("TextBox", aimSmoothFrame)
        aimSmoothBox.Size = UDim2.new(1, -72, 1, 0)
        aimSmoothBox.Position = UDim2.new(0, 36, 0, 0)
        aimSmoothBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        aimSmoothBox.Text = tostring(getgenv().Aimbot_Smoothness)
        aimSmoothBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        aimSmoothBox.Font = Enum.Font.SourceSansBold
        aimSmoothBox.TextSize = 13
        Instance.new("UICorner", aimSmoothBox).CornerRadius = UDim.new(0, 6)

        local addAimBtn = Instance.new("TextButton", aimSmoothFrame)
        addAimBtn.Size = UDim2.new(0, 32, 1, 0)
        addAimBtn.Position = UDim2.new(1, -32, 0, 0)
        addAimBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        addAimBtn.Text = "+"
        addAimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        addAimBtn.Font = Enum.Font.SourceSansBold
        addAimBtn.TextSize = 14
        Instance.new("UICorner", addAimBtn).CornerRadius = UDim.new(0, 6)

        local function updateAimSmooth(val)
            local num = tonumber(val)
            if num then
                num = math.clamp(math.floor(num * 10 + 0.5) / 10, 0.1, 10.0)
                getgenv().Aimbot_Smoothness = num
                aimSmoothBox.Text = tostring(num)
            else
                aimSmoothBox.Text = tostring(getgenv().Aimbot_Smoothness)
            end
        end
        aimSmoothBox.FocusLost:Connect(function() updateAimSmooth(aimSmoothBox.Text) end)
        subAimBtn.MouseButton1Click:Connect(function() updateAimSmooth(getgenv().Aimbot_Smoothness - 0.2) end)
        addAimBtn.MouseButton1Click:Connect(function() updateAimSmooth(getgenv().Aimbot_Smoothness + 0.2) end)


        -- [Player 탭]
        local flyBtn = Instance.new("TextButton")
        flyBtn.Size = UDim2.new(0.85, 0, 0, 32)
        flyBtn.Position = UDim2.new(0.075, 0, 0, 10)
        flyBtn.BackgroundColor3 = getgenv().Fly_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        flyBtn.Text = getgenv().Fly_Enabled and "Fly: ON (Key: E)" or "Fly: OFF (Key: E)"
        flyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        flyBtn.Font = Enum.Font.SourceSansBold
        flyBtn.TextSize = 13
        flyBtn.Parent = playerContainer
        Instance.new("UICorner", flyBtn).CornerRadius = UDim.new(0, 6)
        local function toggleFlyState()
            getgenv().Fly_Enabled = not getgenv().Fly_Enabled
            flyBtn.Text = getgenv().Fly_Enabled and "Fly: ON (Key: E)" or "Fly: OFF (Key: E)"
            flyBtn.BackgroundColor3 = getgenv().Fly_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
            if getgenv().Fly_Enabled then startFly() else stopFly() end
        end
        flyBtn.MouseButton1Click:Connect(toggleFlyState)

        local flyControlFrame = Instance.new("Frame")
        flyControlFrame.Size = UDim2.new(0.85, 0, 0, 32)
        flyControlFrame.Position = UDim2.new(0.075, 0, 0, 52)
        flyControlFrame.BackgroundTransparency = 1
        flyControlFrame.Parent = playerContainer

        local subFlyBtn = Instance.new("TextButton", flyControlFrame)
        subFlyBtn.Size = UDim2.new(0, 32, 1, 0)
        subFlyBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        subFlyBtn.Text = "-"
        subFlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        subFlyBtn.Font = Enum.Font.SourceSansBold
        subFlyBtn.TextSize = 14
        Instance.new("UICorner", subFlyBtn).CornerRadius = UDim.new(0, 6)

        local flySpeedBox = Instance.new("TextBox", flyControlFrame)
        flySpeedBox.Size = UDim2.new(1, -72, 1, 0)
        flySpeedBox.Position = UDim2.new(0, 36, 0, 0)
        flySpeedBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        flySpeedBox.Text = tostring(getgenv().Fly_Speed)
        flySpeedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        flySpeedBox.Font = Enum.Font.SourceSansBold
        flySpeedBox.TextSize = 13
        Instance.new("UICorner", flySpeedBox).CornerRadius = UDim.new(0, 6)

        local addFlyBtn = Instance.new("TextButton", flyControlFrame)
        addFlyBtn.Size = UDim2.new(0, 32, 1, 0)
        addFlyBtn.Position = UDim2.new(1, -32, 0, 0)
        addFlyBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        addFlyBtn.Text = "+"
        addFlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        addFlyBtn.Font = Enum.Font.SourceSansBold
        addFlyBtn.TextSize = 14
        Instance.new("UICorner", addFlyBtn).CornerRadius = UDim.new(0, 6)

        local function updateFlySpeed(val)
            local num = tonumber(val)
            if num then
                num = math.clamp(math.floor(num), 5, 1000)
                getgenv().Fly_Speed = num
                flySpeedBox.Text = tostring(num)
            else
                flySpeedBox.Text = tostring(getgenv().Fly_Speed)
            end
        end
        flySpeedBox.FocusLost:Connect(function() updateFlySpeed(flySpeedBox.Text) end)
        subFlyBtn.MouseButton1Click:Connect(function() updateFlySpeed(getgenv().Fly_Speed - 10) end)
        addFlyBtn.MouseButton1Click:Connect(function() updateFlySpeed(getgenv().Fly_Speed + 10) end)

        local noclipBtn = Instance.new("TextButton")
        noclipBtn.Size = UDim2.new(0.85, 0, 0, 32)
        noclipBtn.Position = UDim2.new(0.075, 0, 0, 94)
        noclipBtn.BackgroundColor3 = getgenv().Noclip_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        noclipBtn.Text = getgenv().Noclip_Enabled and "Noclip: ON (Key: N)" or "Noclip: OFF (Key: N)"
        noclipBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        noclipBtn.Font = Enum.Font.SourceSansBold
        noclipBtn.TextSize = 13
        noclipBtn.Parent = playerContainer
        Instance.new("UICorner", noclipBtn).CornerRadius = UDim.new(0, 6)
        local function toggleNoclipState()
            getgenv().Noclip_Enabled = not getgenv().Noclip_Enabled
            noclipBtn.Text = getgenv().Noclip_Enabled and "Noclip: ON (Key: N)" or "Noclip: OFF (Key: N)"
            noclipBtn.BackgroundColor3 = getgenv().Noclip_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
            if getgenv().Noclip_Enabled then startNoclip() else stopNoclip() end
        end
        noclipBtn.MouseButton1Click:Connect(toggleNoclipState)

        local invisBtn = Instance.new("TextButton")
        invisBtn.Size = UDim2.new(0.85, 0, 0, 32)
        invisBtn.Position = UDim2.new(0.075, 0, 0, 136)
        invisBtn.BackgroundColor3 = getgenv().Invis_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        invisBtn.Text = getgenv().Invis_Enabled and "Invis: ON (Key: I)" or "Invis: OFF (Key: I)"
        invisBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        invisBtn.Font = Enum.Font.SourceSansBold
        invisBtn.TextSize = 13
        invisBtn.Parent = playerContainer
        Instance.new("UICorner", invisBtn).CornerRadius = UDim.new(0, 6)
        local function toggleInvisState()
            getgenv().Invis_Enabled = not getgenv().Invis_Enabled
            invisBtn.Text = getgenv().Invis_Enabled and "Invis: ON (Key: I)" or "Invis: OFF (Key: I)"
            invisBtn.BackgroundColor3 = getgenv().Invis_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
            if getgenv().Invis_Enabled then startInvis() else stopInvis() end
        end
        invisBtn.MouseButton1Click:Connect(toggleInvisState)

        local speedHackBtn = Instance.new("TextButton")
        speedHackBtn.Size = UDim2.new(0.85, 0, 0, 32)
        speedHackBtn.Position = UDim2.new(0.075, 0, 0, 178)
        speedHackBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113) -- 항상 켜두고 슬라이더/박스로 제어
        speedHackBtn.Text = "Speed: Active"
        speedHackBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        speedHackBtn.Font = Enum.Font.SourceSansBold
        speedHackBtn.TextSize = 13
        speedHackBtn.Parent = playerContainer
        Instance.new("UICorner", speedHackBtn).CornerRadius = UDim.new(0, 6)
        speedHackBtn.Visible = false -- 고정 적용이므로 버튼 숨김 처리

        local speedControlFrame = Instance.new("Frame")
        speedControlFrame.Size = UDim2.new(0.85, 0, 0, 32)
        speedControlFrame.Position = UDim2.new(0.075, 0, 0, 178)
        speedControlFrame.BackgroundTransparency = 1
        speedControlFrame.Parent = playerContainer

        local subSpeedBtn = Instance.new("TextButton", speedControlFrame)
        subSpeedBtn.Size = UDim2.new(0, 32, 1, 0)
        subSpeedBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        subSpeedBtn.Text = "-"
        subSpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        subSpeedBtn.Font = Enum.Font.SourceSansBold
        subSpeedBtn.TextSize = 14
        Instance.new("UICorner", subSpeedBtn).CornerRadius = UDim.new(0, 6)

        local walkSpeedBox = Instance.new("TextBox", speedControlFrame)
        walkSpeedBox.Size = UDim2.new(1, -72, 1, 0)
        walkSpeedBox.Position = UDim2.new(0, 36, 0, 0)
        walkSpeedBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        walkSpeedBox.Text = "Speed: " .. tostring(getgenv().WalkSpeed)
        walkSpeedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        walkSpeedBox.Font = Enum.Font.SourceSansBold
        walkSpeedBox.TextSize = 13
        Instance.new("UICorner", walkSpeedBox).CornerRadius = UDim.new(0, 6)

        local addSpeedBtn = Instance.new("TextButton", speedControlFrame)
        addSpeedBtn.Size = UDim2.new(0, 32, 1, 0)
        addSpeedBtn.Position = UDim2.new(1, -32, 0, 0)
        addSpeedBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        addSpeedBtn.Text = "+"
        addSpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        addSpeedBtn.Font = Enum.Font.SourceSansBold
        addSpeedBtn.TextSize = 14
        Instance.new("UICorner", addSpeedBtn).CornerRadius = UDim.new(0, 6)

        getgenv().Speed_Enabled = true
        startSpeed()

        local function updateWalkSpeed(val)
            local num = tonumber(val)
            if num then
                num = math.clamp(math.floor(num), 1, 1000)
                getgenv().WalkSpeed = num
                walkSpeedBox.Text = "Speed: " .. tostring(num)
            else
                local cleaned = tonumber(string.match(walkSpeedBox.Text, "%d+"))
                if cleaned then
                    getgenv().WalkSpeed = math.clamp(cleaned, 1, 1000)
                end
                walkSpeedBox.Text = "Speed: " .. tostring(getgenv().WalkSpeed)
            end
        end
        walkSpeedBox.FocusLost:Connect(function() updateWalkSpeed(walkSpeedBox.Text) end)
        subSpeedBtn.MouseButton1Click:Connect(function() updateWalkSpeed(getgenv().WalkSpeed - 10) end)
        addSpeedBtn.MouseButton1Click:Connect(function() updateWalkSpeed(getgenv().WalkSpeed + 10) end)

        local jumpBtn = Instance.new("TextButton")
        jumpBtn.Size = UDim2.new(0.85, 0, 0, 32)
        jumpBtn.Position = UDim2.new(0.075, 0, 0, 220)
        jumpBtn.BackgroundColor3 = getgenv().Jump_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        jumpBtn.Text = getgenv().Jump_Enabled and "JumpPower: ON" or "JumpPower: OFF"
        jumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        jumpBtn.Font = Enum.Font.SourceSansBold
        jumpBtn.TextSize = 13
        jumpBtn.Parent = playerContainer
        Instance.new("UICorner", jumpBtn).CornerRadius = UDim.new(0, 6)
        local function toggleJumpState()
            getgenv().Jump_Enabled = not getgenv().Jump_Enabled
            jumpBtn.Text = getgenv().Jump_Enabled and "JumpPower: ON" or "JumpPower: OFF"
            jumpBtn.BackgroundColor3 = getgenv().Jump_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
            if getgenv().Jump_Enabled then startJump() else stopJump() end
        end
        jumpBtn.MouseButton1Click:Connect(toggleJumpState)

        local jumpControlFrame = Instance.new("Frame")
        jumpControlFrame.Size = UDim2.new(0.85, 0, 0, 32)
        jumpControlFrame.Position = UDim2.new(0.075, 0, 0, 262)
        jumpControlFrame.BackgroundTransparency = 1
        jumpControlFrame.Parent = playerContainer

        local subJumpBtn = Instance.new("TextButton", jumpControlFrame)
        subJumpBtn.Size = UDim2.new(0, 32, 1, 0)
        subJumpBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        subJumpBtn.Text = "-"
        subJumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        subJumpBtn.Font = Enum.Font.SourceSansBold
        subJumpBtn.TextSize = 14
        Instance.new("UICorner", subJumpBtn).CornerRadius = UDim.new(0, 6)

        local jumpPowerBox = Instance.new("TextBox", jumpControlFrame)
        jumpPowerBox.Size = UDim2.new(1, -72, 1, 0)
        jumpPowerBox.Position = UDim2.new(0, 36, 0, 0)
        jumpPowerBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        jumpPowerBox.Text = tostring(getgenv().JumpPower)
        jumpPowerBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        jumpPowerBox.Font = Enum.Font.SourceSansBold
        jumpPowerBox.TextSize = 13
        Instance.new("UICorner", jumpPowerBox).CornerRadius = UDim.new(0, 6)

        local addJumpBtn = Instance.new("TextButton", jumpControlFile and jumpControlFrame or jumpControlFrame)
        addJumpBtn.Size = UDim2.new(0, 32, 1, 0)
        addJumpBtn.Position = UDim2.new(1, -32, 0, 0)
        addJumpBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        addJumpBtn.Text = "+"
        addJumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        addJumpBtn.Font = Enum.Font.SourceSansBold
        addJumpBtn.TextSize = 14
        Instance.new("UICorner", addJumpBtn).CornerRadius = UDim.new(0, 6)

        local function updateJumpPower(val)
            local num = tonumber(val)
            if num then
                num = math.clamp(math.floor(num), 0, 1000)
                getgenv().JumpPower = num
                jumpPowerBox.Text = tostring(num)
            else
                jumpPowerBox.Text = tostring(getgenv().JumpPower)
            end
        end
        jumpPowerBox.FocusLost:Connect(function() updateJumpPower(jumpPowerBox.Text) end)
        subJumpBtn.MouseButton1Click:Connect(function() updateJumpPower(getgenv().JumpPower - 10) end)
        addJumpBtn.MouseButton1Click:Connect(function() updateJumpPower(getgenv().JumpPower + 10) end)

        local infJumpBtn = Instance.new("TextButton")
        infJumpBtn.Size = UDim2.new(0.85, 0, 0, 32)
        infJumpBtn.Position = UDim2.new(0.075, 0, 0, 304)
        infJumpBtn.BackgroundColor3 = getgenv().InfJump_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
        infJumpBtn.Text = getgenv().InfJump_Enabled and "Inf Jump: ON (Key: J)" or "Inf Jump: OFF (Key: J)"
        infJumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        infJumpBtn.Font = Enum.Font.SourceSansBold
        infJumpBtn.TextSize = 13
        infJumpBtn.Parent = playerContainer
        Instance.new("UICorner", infJumpBtn).CornerRadius = UDim.new(0, 6)
        local function toggleInfJumpState()
            getgenv().InfJump_Enabled = not getgenv().InfJump_Enabled
            infJumpBtn.Text = getgenv().InfJump_Enabled and "Inf Jump: ON (Key: J)" or "Inf Jump: OFF (Key: J)"
            infJumpBtn.BackgroundColor3 = getgenv().InfJump_Enabled and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60)
            if getgenv().InfJump_Enabled then startInfJump() else stopInfJump() end
        end
        infJumpBtn.MouseButton1Click:Connect(toggleInfJumpState)

        UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            if input.KeyCode == Enum.KeyCode.E then toggleFlyState()
            elseif input.KeyCode == Enum.KeyCode.N then toggleNoclipState()
            elseif input.KeyCode == Enum.KeyCode.I then toggleInvisState()
            elseif input.KeyCode == Enum.KeyCode.J then toggleInfJumpState() end
        end)
    end

    createUI()
end
