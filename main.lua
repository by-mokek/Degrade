--[[ by mokek | DEGRADE | v17.0 ULTRA BLACK-RED ]]
local Players       = game:GetService("Players")
local RunService    = game:GetService("RunService")
local UIS           = game:GetService("UserInputService")
local Lighting      = game:GetService("Lighting")
local TweenService  = game:GetService("TweenService")

local LP            = Players.LocalPlayer
local Camera        = workspace.CurrentCamera

local CORRECT_KEY   = "1234%"
local unlocked      = false
local Lang          = "RU"

local Config = {
    -- AIM
    Aimbot = false,
    LockAim = true,
    SilentAim = false,
    WallCheck = false,
    TeamCheck = false,
    ShowFOV = true,
    ShowAimBtn = true,
    FOV = 250,
    Smoothness = 0.5,
    TargetPart = "Head",
    MaxDistance = 500,

    -- ESP
    ESP = false,
    ShowBox = true,
    ShowName = true,
    ShowDist = true,
    ShowHealth = true,
    ShowSkeleton = false,
    ShowArrows = false,

    -- WORLD ESP
    WorldESP = false,
    WorldOre = false,
    WorldFabric = false,
    WorldMaxDist = 400,

    -- WEAPON
    NoRecoil = false,
    NoSpread = false,

    -- OPTIMIZATION
    NoGrass = false,
    NoLeaves = false,
    NoEffects = false,
    NoParticles = false,
    NoShadows = false,

    -- MENU
    MenuSize = 1.0,
    MenuTransparency = 0,
}

local T = {
    RU = {
        keyTitle = "BY MOKEK",
        keySub = "Введите ключ для доступа",
        keyPh = "Ключ...",
        enter = "ВОЙТИ",
        wrong = "Неверный ключ!",
        aimTab = "АИМ",
        espTab = "ЕСП",
        worldTab = "МИР",
        wpnTab = "ОРУЖИЕ",
        optTab = "ОПТ",
        setTab = "НАСТР",
        aimbot = "Аимбот",
        lockAim = "Жёсткий лок",
        silentAim = "Магические пули",
        wallCheck = "Сквозь стены",
        teamCheck = "Проверка команды",
        showFOV = "FOV круг",
        showAimBtn = "Кнопка Аима на экране",
        fov = "FOV",
        smooth = "Плавность",
        target = "Часть тела",
        playerESP = "ЕСП игроков",
        showBox = "Рамка",
        showName = "Имя",
        showDist = "Дистанция",
        showHealth = "Здоровье",
        showSkeleton = "Скелет",
        showArrows = "Стрелки за экраном",
        worldESP = "ЕСП ресурсов",
        worldOre = "Руда / Камни",
        worldFabric = "Ткань / Волокно",
        worldMaxDist = "Дальность мира",
        noRecoil = "Нет отдачи",
        noSpread = "Нет разброса",
        noGrass = "Убрать траву",
        noLeaves = "Листья / кусты",
        noEffects = "Эффекты",
        noParticles = "Частицы",
        noShadows = "Тени",
        menuSize = "Размер меню",
        menuTransp = "Прозрачность",
        language = "Язык",
        maxDistance = "Дальность (м)",
    },
    EN = {
        keyTitle = "BY MOKEK",
        keySub = "Enter key to access",
        keyPh = "Key...",
        enter = "ENTER",
        wrong = "Wrong key!",
        aimTab = "AIM",
        espTab = "ESP",
        worldTab = "WORLD",
        wpnTab = "WEAPON",
        optTab = "OPT",
        setTab = "SETTINGS",
        aimbot = "Aimbot",
        lockAim = "Hard Lock",
        silentAim = "Silent Aim",
        wallCheck = "Through Walls",
        teamCheck = "Team Check",
        showFOV = "FOV Circle",
        showAimBtn = "On-Screen Aim Button",
        fov = "FOV",
        smooth = "Smoothness",
        target = "Target Part",
        playerESP = "Player ESP",
        showBox = "Box",
        showName = "Name",
        showDist = "Distance",
        showHealth = "Health",
        showSkeleton = "Skeleton",
        showArrows = "Offscreen Arrows",
        worldESP = "World ESP",
        worldOre = "Ore / Rocks",
        worldFabric = "Fabric / Cloth",
        worldMaxDist = "World Range",
        noRecoil = "No Recoil",
        noSpread = "No Spread",
        noGrass = "No Grass",
        noLeaves = "Leaves / Bushes",
        noEffects = "Effects",
        noParticles = "Particles",
        noShadows = "Shadows",
        menuSize = "Menu Size",
        menuTransp = "Transparency",
        language = "Language",
        maxDistance = "Max Distance",
    },
}

local function L(k)
    return T[Lang][k] or k
end

local hasDrawing = pcall(function()
    local test = Drawing.new("Circle")
    test:Remove()
    return true
end)

local function safeRemove(obj)
    if obj then
        pcall(function()
            obj:Remove()
        end)
    end
end

local GUI = Instance.new("ScreenGui")
GUI.Name = "MokekDegradeUltra"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.Parent = LP:WaitForChild("PlayerGui")

local function corner(obj, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 8)
    c.Parent = obj
    return c
end

local function label(parent, text, pos, size, font, color, align, tsize)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Position = pos
    l.Size = size
    l.Text = text
    l.TextColor3 = color or Color3.new(1, 1, 1)
    l.Font = font or Enum.Font.Gotham
    l.TextSize = tsize or 13
    l.TextXAlignment = align or Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local function makeDraggable(frame, handle)
    local dragging = false
    local dragStart = nil
    local startPos = nil
    handle.InputBegan:Connect(function(input)
        if input.Target and input.Target:IsA("TextButton") then return end
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

local function makeTapDrag(btn, onTap)
    local dragging = false
    local dragStart = nil
    local startPos = nil
    local moved = false
    btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = btn.Position
            moved = false
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = input.Position - dragStart
            if math.abs(delta.X) > 8 or math.abs(delta.Y) > 8 then
                moved = true
            end
            if moved then
                btn.Position = UDim2.new(
                    startPos.X.Scale,
                    startPos.X.Offset + delta.X,
                    startPos.Y.Scale,
                    startPos.Y.Offset + delta.Y
                )
            end
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            if dragging and not moved and onTap then
                onTap()
            end
            dragging = false
        end
    end)
end

-- ================= ANIME GIRL + BY MOKEK OVERLAY =================
local Watermark = Instance.new("Frame")
Watermark.Size = UDim2.fromOffset(176, 68)
Watermark.Position = UDim2.new(1, -188, 0, 58)
Watermark.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
Watermark.BackgroundTransparency = 0.15
Watermark.Visible = false
Watermark.Parent = GUI
corner(Watermark, 12)

local wmStroke = Instance.new("UIStroke", Watermark)
wmStroke.Color = Color3.fromRGB(220, 25, 45)
wmStroke.Thickness = 1.2

-- Аниме-девочка (векторная чиби-тян)
local Chibi = Instance.new("Frame")
Chibi.Size = UDim2.fromOffset(52, 52)
Chibi.Position = UDim2.fromOffset(8, 8)
Chibi.BackgroundColor3 = Color3.fromRGB(28, 16, 22)
Chibi.BorderSizePixel = 0
Chibi.Parent = Watermark
corner(Chibi, 26)

local chibiStroke = Instance.new("UIStroke", Chibi)
chibiStroke.Color = Color3.fromRGB(255, 60, 90)
chibiStroke.Thickness = 1.2

-- Волосы (задний слой)
local HairBack = Instance.new("Frame")
HairBack.Size = UDim2.fromOffset(40, 42)
HairBack.Position = UDim2.fromOffset(6, 6)
HairBack.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
HairBack.BorderSizePixel = 0
HairBack.Parent = Chibi
corner(HairBack, 18)

-- Лицо
local Face = Instance.new("Frame")
Face.Size = UDim2.fromOffset(30, 28)
Face.Position = UDim2.fromOffset(11, 14)
Face.BackgroundColor3 = Color3.fromRGB(255, 224, 214)
Face.BorderSizePixel = 0
Face.Parent = Chibi
corner(Face, 14)

-- Челка
local Bangs = Instance.new("Frame")
Bangs.Size = UDim2.fromOffset(32, 12)
Bangs.Position = UDim2.fromOffset(10, 8)
Bangs.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
Bangs.BorderSizePixel = 0
Bangs.Parent = Chibi
corner(Bangs, 6)

-- Левый глаз
local EyeL = Instance.new("Frame")
EyeL.Size = UDim2.fromOffset(6, 8)
EyeL.Position = UDim2.fromOffset(16, 22)
EyeL.BackgroundColor3 = Color3.fromRGB(210, 20, 40)
EyeL.BorderSizePixel = 0
EyeL.Parent = Chibi
corner(EyeL, 3)

local EyeLHi = Instance.new("Frame")
EyeLHi.Size = UDim2.fromOffset(2, 2)
EyeLHi.Position = UDim2.fromOffset(1, 1)
EyeLHi.BackgroundColor3 = Color3.new(1, 1, 1)
EyeLHi.BorderSizePixel = 0
EyeLHi.Parent = EyeL
corner(EyeLHi, 1)

-- Правый глаз
local EyeR = Instance.new("Frame")
EyeR.Size = UDim2.fromOffset(6, 8)
EyeR.Position = UDim2.fromOffset(30, 22)
EyeR.BackgroundColor3 = Color3.fromRGB(210, 20, 40)
EyeR.BorderSizePixel = 0
EyeR.Parent = Chibi
corner(EyeR, 3)

local EyeRHi = Instance.new("Frame")
EyeRHi.Size = UDim2.fromOffset(2, 2)
EyeRHi.Position = UDim2.fromOffset(1, 1)
EyeRHi.BackgroundColor3 = Color3.new(1, 1, 1)
EyeRHi.BorderSizePixel = 0
EyeRHi.Parent = EyeR
corner(EyeRHi, 1)

-- Бантик / рожки
local RibbonL = Instance.new("Frame")
RibbonL.Size = UDim2.fromOffset(10, 8)
RibbonL.Position = UDim2.fromOffset(6, 6)
RibbonL.BackgroundColor3 = Color3.fromRGB(220, 25, 45)
RibbonL.BorderSizePixel = 0
RibbonL.Parent = Chibi
corner(RibbonL, 4)

local RibbonR = Instance.new("Frame")
RibbonR.Size = UDim2.fromOffset(10, 8)
RibbonR.Position = UDim2.fromOffset(36, 6)
RibbonR.BackgroundColor3 = Color3.fromRGB(220, 25, 45)
RibbonR.BorderSizePixel = 0
RibbonR.Parent = Chibi
corner(RibbonR, 4)

-- Надпись by mokek (белая)
local wmTitle = label(
    Watermark,
    "by mokek",
    UDim2.fromOffset(66, 12),
    UDim2.fromOffset(104, 22),
    Enum.Font.GothamBold,
    Color3.new(1, 1, 1),
    Enum.TextXAlignment.Left,
    16
)

local wmSub = label(
    Watermark,
    "DEGRADE HUB",
    UDim2.fromOffset(66, 34),
    UDim2.fromOffset(104, 16),
    Enum.Font.Gotham,
    Color3.fromRGB(230, 60, 80),
    Enum.TextXAlignment.Left,
    10
)

-- ================= KEY WINDOW =================
local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.fromOffset(310, 250)
KeyFrame.Position = UDim2.new(0.5, -155, 0.5, -125)
KeyFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
KeyFrame.Active = true
KeyFrame.Parent = GUI
corner(KeyFrame, 14)

local ks = Instance.new("UIStroke", KeyFrame)
ks.Color = Color3.fromRGB(220, 25, 45)
ks.Thickness = 1.6

label(
    KeyFrame,
    L("keyTitle"),
    UDim2.fromOffset(0, 14),
    UDim2.new(1, 0, 0, 30),
    Enum.Font.GothamBold,
    Color3.new(1, 1, 1),
    Enum.TextXAlignment.Center,
    22
)

local keySub = label(
    KeyFrame,
    L("keySub"),
    UDim2.fromOffset(0, 46),
    UDim2.new(1, 0, 0, 18),
    Enum.Font.Gotham,
    Color3.fromRGB(180, 180, 190),
    Enum.TextXAlignment.Center,
    11
)

local langRow = Instance.new("Frame")
langRow.Size = UDim2.new(1, -28, 0, 32)
langRow.Position = UDim2.fromOffset(14, 74)
langRow.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
langRow.Parent = KeyFrame
corner(langRow, 8)

local ruBtn = Instance.new("TextButton")
ruBtn.Size = UDim2.new(0.5, -4, 1, -6)
ruBtn.Position = UDim2.fromOffset(2, 3)
ruBtn.BackgroundColor3 = Color3.fromRGB(220, 25, 45)
ruBtn.Text = "RU"
ruBtn.TextColor3 = Color3.new(1, 1, 1)
ruBtn.Font = Enum.Font.GothamBold
ruBtn.TextSize = 12
ruBtn.Parent = langRow
corner(ruBtn, 6)

local enBtn = Instance.new("TextButton")
enBtn.Size = UDim2.new(0.5, -4, 1, -6)
enBtn.Position = UDim2.new(0.5, 0, 0, 3)
enBtn.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
enBtn.Text = "EN"
enBtn.TextColor3 = Color3.new(1, 1, 1)
enBtn.Font = Enum.Font.GothamBold
enBtn.TextSize = 12
enBtn.Parent = langRow
corner(enBtn, 6)

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -28, 0, 38)
keyBox.Position = UDim2.fromOffset(14, 114)
keyBox.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
keyBox.PlaceholderText = L("keyPh")
keyBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 130)
keyBox.Text = ""
keyBox.TextColor3 = Color3.new(1, 1, 1)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 14
keyBox.ClearTextOnFocus = false
keyBox.Parent = KeyFrame
corner(keyBox, 8)

local keyBtn = Instance.new("TextButton")
keyBtn.Size = UDim2.new(1, -28, 0, 40)
keyBtn.Position = UDim2.fromOffset(14, 162)
keyBtn.BackgroundColor3 = Color3.fromRGB(220, 25, 45)
keyBtn.Text = L("enter")
keyBtn.TextColor3 = Color3.new(1, 1, 1)
keyBtn.Font = Enum.Font.GothamBold
keyBtn.TextSize = 14
keyBtn.Parent = KeyFrame
corner(keyBtn, 8)

local keyHint = label(
    KeyFrame,
    "",
    UDim2.fromOffset(0, 210),
    UDim2.new(1, 0, 0, 20),
    Enum.Font.Gotham,
    Color3.fromRGB(255, 70, 70),
    Enum.TextXAlignment.Center,
    12
)

local function refreshKeyLang()
    keySub.Text = L("keySub")
    keyBox.PlaceholderText = L("keyPh")
    keyBtn.Text = L("enter")
    ruBtn.BackgroundColor3 = (Lang == "RU") and Color3.fromRGB(220, 25, 45) or Color3.fromRGB(32, 32, 40)
    enBtn.BackgroundColor3 = (Lang == "EN") and Color3.fromRGB(220, 25, 45) or Color3.fromRGB(32, 32, 40)
end

ruBtn.Activated:Connect(function()
    Lang = "RU"
    refreshKeyLang()
end)

enBtn.Activated:Connect(function()
    Lang = "EN"
    refreshKeyLang()
end)

makeDraggable(KeyFrame, keySub)
-- ================= UNDETECTED / CLOSE BUTTON =================
local undetectedBtn = Instance.new("TextButton")
undetectedBtn.Size = UDim2.fromOffset(78, 22)
undetectedBtn.Position = UDim2.new(1, -88, 0, 12)
undetectedBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
undetectedBtn.Text = "undetected"
undetectedBtn.TextColor3 = Color3.fromRGB(0, 230, 120)
undetectedBtn.Font = Enum.Font.GothamBold
undetectedBtn.TextSize = 9
undetectedBtn.Parent = KeyFrame
corner(undetectedBtn, 6)

local uStroke = Instance.new("UIStroke", undetectedBtn)
uStroke.Color = Color3.fromRGB(0, 200, 100)
uStroke.Thickness = 1

undetectedBtn.Activated:Connect(function()
    unlocked = false
    pcall(function()
        if GUI and GUI.Parent then
            GUI:Destroy()
        end
    end)
    print("[by mokek] Script closed (undetected)")
end)

-- ================= FLOATING BUTTONS =================
-- 1. Кнопка открытия меню (☰)
local MenuBtn = Instance.new("TextButton")
MenuBtn.Size = UDim2.fromOffset(52, 52)
MenuBtn.Position = UDim2.new(0, 14, 0.5, -56)
MenuBtn.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
MenuBtn.Text = ""
MenuBtn.Visible = false
MenuBtn.Parent = GUI
corner(MenuBtn, 12)

local mStroke = Instance.new("UIStroke", MenuBtn)
mStroke.Color = Color3.fromRGB(220, 25, 45)
mStroke.Thickness = 1.6

local il = Instance.new("UIListLayout", MenuBtn)
il.FillDirection = Enum.FillDirection.Vertical
il.Padding = UDim.new(0, 3)
il.HorizontalAlignment = Enum.HorizontalAlignment.Center
il.VerticalAlignment = Enum.VerticalAlignment.Center

for i = 1, 3 do
    local bar = Instance.new("Frame")
    bar.Size = UDim2.fromOffset(24, 3)
    bar.BackgroundColor3 = Color3.new(1, 1, 1)
    bar.BorderSizePixel = 0
    bar.Parent = MenuBtn
    corner(bar, 2)
end

-- 2. Плавающая кнопка переключения Аимбота на экране
local AimQuickBtn = Instance.new("TextButton")
AimQuickBtn.Size = UDim2.fromOffset(112, 38)
AimQuickBtn.Position = UDim2.new(0, 14, 0.5, 2)
AimQuickBtn.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
AimQuickBtn.Text = "AIMBOT: OFF"
AimQuickBtn.TextColor3 = Color3.fromRGB(220, 220, 230)
AimQuickBtn.Font = Enum.Font.GothamBold
AimQuickBtn.TextSize = 11
AimQuickBtn.Visible = false
AimQuickBtn.Parent = GUI
corner(AimQuickBtn, 10)

local aqStroke = Instance.new("UIStroke", AimQuickBtn)
aqStroke.Color = Color3.fromRGB(220, 25, 45)
aqStroke.Thickness = 1.4

local function updateQuickAimBtn()
    if Config.Aimbot then
        AimQuickBtn.BackgroundColor3 = Color3.fromRGB(220, 25, 45)
        AimQuickBtn.TextColor3 = Color3.new(1, 1, 1)
        AimQuickBtn.Text = "AIMBOT: ON"
    else
        AimQuickBtn.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
        AimQuickBtn.TextColor3 = Color3.fromRGB(220, 220, 230)
        AimQuickBtn.Text = "AIMBOT: OFF"
    end
end

makeTapDrag(AimQuickBtn, function()
    Config.Aimbot = not Config.Aimbot
    updateQuickAimBtn()
end)

-- ================= TARGETS =================
local cachedTargets = {}
local lastTargetScan = 0

local function collectTargets()
    local list = {}
    local camPos = Camera.CFrame.Position
    local seen = {}

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then
            local char = p.Character
            if char and not seen[char] then
                local hum = char:FindFirstChildOfClass("Humanoid")
                local root = char:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 and root and (root.Position - camPos).Magnitude <= Config.MaxDistance then
                    if not (Config.TeamCheck and LP.Team and p.Team == LP.Team) then
                        table.insert(list, {
                            character = char,
                            humanoid = hum,
                            root = root,
                            head = char:FindFirstChild("Head"),
                            name = p.Name,
                        })
                        seen[char] = true
                    end
                end
            end
        end
    end

    local enemiesFolder = workspace:FindFirstChild("Enemies")
    if enemiesFolder then
        for _, m in ipairs(enemiesFolder:GetChildren()) do
            if m:IsA("Model") and not seen[m] then
                local hum = m:FindFirstChildOfClass("Humanoid")
                local root = m:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 and root and (root.Position - camPos).Magnitude <= Config.MaxDistance then
                    table.insert(list, {
                        character = m,
                        humanoid = hum,
                        root = root,
                        head = m:FindFirstChild("Head"),
                        name = m.Name,
                    })
                    seen[m] = true
                end
            end
        end
    end

    return list
end

local function getTargets()
    local now = os.clock()
    if now - lastTargetScan >= 0.2 then
        cachedTargets = collectTargets()
        lastTargetScan = now
    end
    return cachedTargets
end

local function getAimTarget()
    local best = nil
    local bestScore = math.huge
    local center = Camera.ViewportSize / 2

    for _, t in ipairs(getTargets()) do
        local part = t.character:FindFirstChild(Config.TargetPart) or t.head or t.root
        if part then
            local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
            if onScreen then
                local delta = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                if delta <= Config.FOV and delta < bestScore then
                    bestScore = delta
                    best = { part = part, target = t }
                end
            end
        end
    end
    return best
end

-- ================= WORLD TARGETS (ORE / FABRIC) =================
local worldCached = { ore = {}, fabric = {} }
local lastWorldScan = 0

local function collectWorld()
    local ore = {}
    local fabric = {}

    if not Config.WorldESP then
        return ore, fabric
    end

    local camPos = Camera.CFrame.Position
    local maxD = Config.WorldMaxDist

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local n = obj.Name:lower()
            local dist = (obj.Position - camPos).Magnitude
            if dist <= maxD then
                if Config.WorldOre and (n:find("ore") or n:find("iron") or n:find("copper") or n:find("gold") or n:find("metal") or n:find("rock") or n:find("stone")) then
                    table.insert(ore, obj)
                end
                if Config.WorldFabric and (n:find("fabric") or n:find("cloth") or n:find("cotton") or n:find("thread") or n:find("wool") or n:find("linen")) then
                    table.insert(fabric, obj)
                end
            end
        end
    end

    return ore, fabric
end

local function getWorld()
    local now = os.clock()
    if now - lastWorldScan >= 0.4 then
        local o, f = collectWorld()
        worldCached.ore = o
        worldCached.fabric = f
        lastWorldScan = now
    end
    return worldCached.ore, worldCached.fabric
end

-- ================= HOOKS (SILENT AIM / NO RECOIL / NO SPREAD) =================
local hooksInstalled = false
local lastShotTime = 0
local silentTargetPos = nil
local lastAimTarget = nil

UIS.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        lastShotTime = os.clock()
    end
end)

local function installHooks()
    if hooksInstalled then return end
    if not hookmetamethod then return end
    hooksInstalled = true

    pcall(function()
        local mouse = LP:GetMouse()
        local preShotCF = Camera.CFrame
        local oldIndex = hookmetamethod(game, "__index", function(self, key)
            if not checkcaller() and unlocked and Config.SilentAim and silentTargetPos then
                if self == mouse then
                    if key == "Hit" then
                        return CFrame.new(silentTargetPos)
                    end
                    if key == "Target" then
                        return lastAimTarget and lastAimTarget.part or nil
                    end
                end
            end
            return oldIndex(self, key)
        end)

        local oldNewIndex = hookmetamethod(game, "__newindex", function(self, key, value)
            if not checkcaller() and self == Camera and key == "CFrame" and typeof(value) == "CFrame" then
                if unlocked and Config.NoRecoil and (os.clock() - lastShotTime) < 0.15 then
                    return oldNewIndex(self, key, CFrame.new(value.Position) * preShotCF.Rotation)
                end
                preShotCF = value
            end
            return oldNewIndex(self, key, value)
        end)
    end)

    pcall(function()
        local oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
            if checkcaller() then
                return oldNamecall(self, ...)
            end
            local method = nil
            if getnamecallmethod then
                pcall(function()
                    method = getnamecallmethod()
                end)
            end

            if unlocked and Config.SilentAim and silentTargetPos then
                if method == "Raycast" and self == workspace then
                    local origin, direction, params = ...
                    local newDir = silentTargetPos - origin
                    if newDir.Magnitude > 0.1 then
                        return oldNamecall(self, origin, newDir.Unit * direction.Magnitude, params)
                    end
                end
                if method == "FireServer" or method == "InvokeServer" then
                    local args = { ... }
                    local modified = false
                    for i, arg in ipairs(args) do
                        local tp = typeof(arg)
                        if tp == "CFrame" then
                            args[i] = CFrame.new(silentTargetPos)
                            modified = true
                        elseif tp == "Vector3" then
                            args[i] = silentTargetPos
                            modified = true
                        end
                    end
                    if modified then
                        return oldNamecall(self, table.unpack(args))
                    end
                end
            end

            if method == "Raycast" and self == workspace and unlocked and Config.NoSpread then
                local targetPos = lastAimTarget and lastAimTarget.part and lastAimTarget.part.Position
                if targetPos then
                    local origin, direction, params = ...
                    local newDir = targetPos - origin
                    if newDir.Magnitude > 0.1 then
                        return oldNamecall(self, origin, newDir.Unit * direction.Magnitude, params)
                    end
                end
            end

            return oldNamecall(self, ...)
        end)
    end)
end

-- ================= ESP & ARROWS & WORLD ESP =================
local fovCircle = nil
if hasDrawing then
    fovCircle = Drawing.new("Circle")
    fovCircle.Thickness = 1.4
    fovCircle.NumSides = 48
    fovCircle.Transparency = 0.7
    fovCircle.Color = Color3.fromRGB(220, 25, 45)
    fovCircle.Filled = false
    fovCircle.Visible = false
end

local espData = {}
local arrowData = {}
local worldData = {}

local function clearESPFor(char)
    local d = espData[char]
    if d then
        for _, o in pairs(d) do
            safeRemove(o)
        end
        espData[char] = nil
    end
end

local function clearArrows()
    for char, a in pairs(arrowData) do
        for _, o in pairs(a) do
            safeRemove(o)
        end
        arrowData[char] = nil
    end
end

local function clearWorldData()
    for obj, d in pairs(worldData) do
        for _, o in pairs(d) do
            safeRemove(o)
        end
        worldData[obj] = nil
    end
end

local SKEL_R15 = {
    {"Head", "UpperTorso"},
    {"UpperTorso", "LowerTorso"},
    {"LowerTorso", "HumanoidRootPart"},
    {"UpperTorso", "LeftUpperArm"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"},
}

local SKEL_R6 = {
    {"Head", "Torso"},
    {"Torso", "HumanoidRootPart"},
    {"Torso", "Left Arm"},
    {"Torso", "Right Arm"},
    {"Torso", "Left Leg"},
    {"Torso", "Right Leg"},
}

local function createSkel(char)
    local lines = {}
    local skel = char:FindFirstChild("UpperTorso") and SKEL_R15 or SKEL_R6
    for i = 1, #skel do
        local l = Drawing.new("Line")
        l.Thickness = 1.5
        l.Color = Color3.fromRGB(255, 50, 70)
        l.Transparency = 1
        l.Visible = false
        table.insert(lines, { line = l, parts = skel[i] })
    end
    return lines
end

local function updateESP()
    if not (Config.ESP and hasDrawing) then
        for char in pairs(espData) do
            clearESPFor(char)
        end
        return
    end

    local seen = {}
    for _, t in ipairs(getTargets()) do
        local char = t.character
        seen[char] = true
        if t.head and t.root then
            local top, o1 = Camera:WorldToViewportPoint(t.head.Position + Vector3.new(0, 0.5, 0))
            local bot, o2 = Camera:WorldToViewportPoint(t.root.Position - Vector3.new(0, 3, 0))
            if o1 and o2 then
                local h = math.abs(bot.Y - top.Y)
                local w = h * 0.55
                local x = top.X - w / 2
                local y = top.Y
                local d = espData[char]
                if not d then
                    d = {
                        box = Drawing.new("Square"),
                        name = Drawing.new("Text"),
                        dist = Drawing.new("Text"),
                        hpBg = Drawing.new("Square"),
                        hpFill = Drawing.new("Square"),
                        skeleton = createSkel(char),
                    }
                    d.box.Thickness = 1.5
                    d.box.Color = Color3.fromRGB(220, 25, 45)
                    d.box.Filled = false
                    d.name.Size = 12
                    d.name.Center = true
                    d.name.Outline = true
                    d.name.Color = Color3.new(1, 1, 1)
                    d.dist.Size = 10
                    d.dist.Center = true
                    d.dist.Outline = true
                    d.dist.Color = Color3.fromRGB(220, 220, 220)
                    d.hpBg.Color = Color3.fromRGB(20, 20, 20)
                    d.hpBg.Filled = true
                    d.hpFill.Filled = true
                    espData[char] = d
                end

                d.box.Visible = Config.ShowBox
                if Config.ShowBox then
                    d.box.Size = Vector2.new(w, h)
                    d.box.Position = Vector2.new(x, y)
                end

                d.name.Visible = Config.ShowName
                if Config.ShowName then
                    d.name.Text = t.name
                    d.name.Position = Vector2.new(top.X, y - 15)
                end

                d.dist.Visible = Config.ShowDist
                if Config.ShowDist then
                    local dist = (t.root.Position - Camera.CFrame.Position).Magnitude
                    d.dist.Text = string.format("[%d]", math.floor(dist))
                    d.dist.Position = Vector2.new(top.X, y + h + 2)
                end

                d.hpBg.Visible = Config.ShowHealth
                d.hpFill.Visible = Config.ShowHealth
                if Config.ShowHealth then
                    local hp = math.clamp(t.humanoid.Health / t.humanoid.MaxHealth, 0, 1)
                    d.hpBg.Size = Vector2.new(3, h)
                    d.hpBg.Position = Vector2.new(x - 5, y)
                    d.hpFill.Size = Vector2.new(3, h * hp)
                    d.hpFill.Position = Vector2.new(x - 5, y + h * (1 - hp))
                    d.hpFill.Color = Color3.fromRGB(math.floor(255 * (1 - hp)), math.floor(255 * hp), 60)
                end

                for _, sk in ipairs(d.skeleton) do
                    local p1 = char:FindFirstChild(sk.parts[1])
                    local p2 = char:FindFirstChild(sk.parts[2])
                    if Config.ShowSkeleton and p1 and p2 then
                        local s1, so1 = Camera:WorldToViewportPoint(p1.Position)
                        local s2, so2 = Camera:WorldToViewportPoint(p2.Position)
                        if so1 and so2 then
                            sk.line.Visible = true
                            sk.line.From = Vector2.new(s1.X, s1.Y)
                            sk.line.To = Vector2.new(s2.X, s2.Y)
                        else
                            sk.line.Visible = false
                        end
                    else
                        sk.line.Visible = false
                    end
                end
            else
                clearESPFor(char)
            end
        end
    end

    for char in pairs(espData) do
        if not seen[char] then
            clearESPFor(char)
        end
    end
end

local function updateArrows()
    if not (Config.ESP and Config.ShowArrows and hasDrawing) then
        clearArrows()
        return
    end

    local vs = Camera.ViewportSize
    local center = vs / 2
    local alive = {}

    for _, t in ipairs(getTargets()) do
        local char = t.character
        local root = t.root
        if root then
            alive[char] = true
            local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
            local a = arrowData[char]
            if not a then
                a = { tri = Drawing.new("Triangle") }
                a.tri.Filled = true
                a.tri.Color = Color3.fromRGB(255, 45, 65)
                arrowData[char] = a
            end

            if not onScreen then
                local dir = Vector2.new(pos.X, pos.Y) - center
                if dir.Magnitude > 0 then
                    dir = dir.Unit
                else
                    dir = Vector2.new(1, 0)
                end

                local margin = 40
                local maxX = vs.X / 2 - margin
                local maxY = vs.Y / 2 - margin
                local scX = maxX / math.max(math.abs(dir.X), 0.001)
                local scY = maxY / math.max(math.abs(dir.Y), 0.001)
                local sc = math.min(scX, scY)

                local ap = center + dir * sc
                local perp = Vector2.new(-dir.Y, dir.X)

                a.tri.Visible = true
                a.tri.PointA = ap + dir * 14
                a.tri.PointB = ap - dir * 2 + perp * 9
                a.tri.PointC = ap - dir * 2 - perp * 9
            else
                a.tri.Visible = false
            end
        end
    end

    for char in pairs(arrowData) do
        if not alive[char] then
            for _, o in pairs(arrowData[char]) do
                safeRemove(o)
            end
            arrowData[char] = nil
        end
    end
end

local function updateWorldESP()
    if not (Config.WorldESP and hasDrawing) then
        clearWorldData()
        return
    end

    local ore, fabric = getWorld()
    local alive = {}

    local function process(list, color, textName)
        for _, obj in ipairs(list) do
            if obj and obj.Parent then
                alive[obj] = true
                local pos, onScreen = Camera:WorldToViewportPoint(obj.Position)
                if onScreen then
                    local d = worldData[obj]
                    if not d then
                        d = {
                            box = Drawing.new("Square"),
                            name = Drawing.new("Text"),
                            dist = Drawing.new("Text"),
                        }
                        d.box.Thickness = 1.5
                        d.box.Color = color
                        d.box.Filled = false
                        d.name.Size = 11
                        d.name.Center = true
                        d.name.Outline = true
                        d.name.Color = color
                        d.dist.Size = 10
                        d.dist.Center = true
                        d.dist.Outline = true
                        d.dist.Color = Color3.fromRGB(220, 220, 220)
                        worldData[obj] = d
                    end

                    local sz = 14
                    d.box.Visible = true
                    d.box.Size = Vector2.new(sz, sz)
                    d.box.Position = Vector2.new(pos.X - sz / 2, pos.Y - sz / 2)

                    d.name.Visible = true
                    d.name.Text = textName
                    d.name.Position = Vector2.new(pos.X, pos.Y - sz / 2 - 15)

                    local dist = (obj.Position - Camera.CFrame.Position).Magnitude
                    d.dist.Visible = true
                    d.dist.Text = string.format("[%d]", math.floor(dist))
                    d.dist.Position = Vector2.new(pos.X, pos.Y + sz / 2 + 2)
                else
                    local d = worldData[obj]
                    if d then
                        d.box.Visible = false
                        d.name.Visible = false
                        d.dist.Visible = false
                    end
                end
            end
        end
    end

    process(ore, Color3.fromRGB(255, 170, 40), "ORE")
    process(fabric, Color3.fromRGB(220, 100, 255), "CLOTH")

    for obj, d in pairs(worldData) do
        if not alive[obj] then
            for _, o in pairs(d) do
                safeRemove(o)
            end
            worldData[obj] = nil
        end
    end
end

-- ================= OPTIMIZATION =================
local function applyGrass(on)
    pcall(function()
        workspace.Terrain.Decoration = not on
    end)
end

local function applyShadows(on)
    pcall(function()
        Lighting.GlobalShadows = not on
        if on then
            Lighting.FogEnd = 1e6
        end
    end)
end

local function applyParticles(on)
    pcall(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter") or obj:IsA("Smoke") or obj:IsA("Fire")
            or obj:IsA("Sparkles") or obj:IsA("Beam") or obj:IsA("Trail") then
                obj.Enabled = not on
            end
        end
    end)
end

local function applyEffects(on)
    pcall(function()
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("PostEffect") or v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("Clouds") then
                v.Enabled = not on
            end
        end
    end)
end

local function applyLeaves(on)
    pcall(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") then
                local n = obj.Name:lower()
                if n:find("leaf") or n:find("bush") or n:find("shrub") or n:find("plant") then
                    obj.Transparency = on and 1 or 0
                end
            end
        end
    end)
end

-- ================= MAIN MENU (BLACK-RED + COLLAPSIBLE) =================
local Main = nil
local MenuBody = nil
local collapsed = false
local uiscale = nil

local function buildMenu()
    if Main then
        Main:Destroy()
    end

    Main = Instance.new("Frame")
    Main.Size = UDim2.fromOffset(310, 440)
    Main.Position = UDim2.new(0.5, -155, 0.5, -220)
    Main.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
    Main.BackgroundTransparency = Config.MenuTransparency
    Main.Active = true
    Main.ClipsDescendants = true
    Main.Visible = false
    Main.Parent = GUI
    corner(Main, 14)

    uiscale = Instance.new("UIScale", Main)
    uiscale.Scale = Config.MenuSize

    local ms = Instance.new("UIStroke", Main)
    ms.Color = Color3.fromRGB(220, 25, 45)
    ms.Thickness = 1.6

    -- Header
    local Header = Instance.new("Frame")
    Header.Size = UDim2.new(1, 0, 0, 54)
    Header.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    Header.BorderSizePixel = 0
    Header.Parent = Main
    corner(Header, 14)

    local hLine = Instance.new("Frame")
    hLine.Size = UDim2.new(1, 0, 0, 2)
    hLine.Position = UDim2.new(0, 0, 1, -2)
    hLine.BackgroundColor3 = Color3.fromRGB(220, 25, 45)
    hLine.BorderSizePixel = 0
    hLine.Parent = Header

    label(
        Header,
        "BY MOKEK",
        UDim2.fromOffset(14, 6),
        UDim2.new(1, -90, 0, 22),
        Enum.Font.GothamBold,
        Color3.new(1, 1, 1),
        Enum.TextXAlignment.Left,
        17
    )

    label(
        Header,
        "DEGRADE v17.0",
        UDim2.fromOffset(14, 28),
        UDim2.new(1, -90, 0, 14),
        Enum.Font.Gotham,
        Color3.fromRGB(220, 45, 65),
        Enum.TextXAlignment.Left,
        10
    )

    -- Кнопка свернуть (втянуть меню)
    local collapseBtn = Instance.new("TextButton")
    collapseBtn.Size = UDim2.fromOffset(26, 26)
    collapseBtn.Position = UDim2.new(1, -64, 0, 14)
    collapseBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    collapseBtn.Text = "-"
    collapseBtn.TextColor3 = Color3.new(1, 1, 1)
    collapseBtn.Font = Enum.Font.GothamBold
    collapseBtn.TextSize = 16
    collapseBtn.Parent = Header
    corner(collapseBtn, 6)

    -- Кнопка закрыть (в ☰)
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(26, 26)
    closeBtn.Position = UDim2.new(1, -34, 0, 14)
    closeBtn.BackgroundColor3 = Color3.fromRGB(220, 25, 45)
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 14
    closeBtn.Parent = Header
    corner(closeBtn, 6)

    -- Контейнер тела (для сворачивания)
    MenuBody = Instance.new("Frame")
    MenuBody.Size = UDim2.new(1, 0, 1, -54)
    MenuBody.Position = UDim2.new(0, 0, 0, 54)
    MenuBody.BackgroundTransparency = 1
    MenuBody.Parent = Main

    collapseBtn.Activated:Connect(function()
        collapsed = not collapsed
        MenuBody.Visible = not collapsed
        Main.Size = collapsed and UDim2.fromOffset(310, 54) or UDim2.fromOffset(310, 440)
        collapseBtn.Text = collapsed and "+" or "-"
    end)

    closeBtn.Activated:Connect(function()
        Main.Visible = false
        MenuBtn.Visible = true
    end)

    -- Tabs
    local TabBar = Instance.new("Frame")
    TabBar.Size = UDim2.new(1, -20, 0, 32)
    TabBar.Position = UDim2.fromOffset(10, 60)
    TabBar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    TabBar.Parent = MenuBody
    corner(TabBar, 8)

    local tbl = Instance.new("UIListLayout", TabBar)
    tbl.FillDirection = Enum.FillDirection.Horizontal
    tbl.Padding = UDim.new(0, 2)
    tbl.HorizontalAlignment = Enum.HorizontalAlignment.Center
    tbl.VerticalAlignment = Enum.VerticalAlignment.Center

    local pages = {}
    local tabs = {}

    local function makePage()
        local p = Instance.new("ScrollingFrame")
        p.Size = UDim2.new(1, -20, 1, -104)
        p.Position = UDim2.fromOffset(10, 96)
        p.BackgroundTransparency = 1
        p.BorderSizePixel = 0
        p.ScrollBarThickness = 2
        p.ScrollBarImageColor3 = Color3.fromRGB(220, 25, 45)
        p.CanvasSize = UDim2.new(0, 0, 0, 0)
        p.Visible = false
        p.Parent = MenuBody

        local l = Instance.new("UIListLayout", p)
        l.Padding = UDim.new(0, 6)
        l.SortOrder = Enum.SortOrder.LayoutOrder
        l:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            p.CanvasSize = UDim2.new(0, 0, 0, l.AbsoluteContentSize.Y + 12)
        end)
        return p
    end

    pages.AIM = makePage()
    pages.ESP = makePage()
    pages.WORLD = makePage()
    pages.WPN = makePage()
    pages.OPT = makePage()
    pages.SET = makePage()

    local function selectTab(id)
        for tid, btn in pairs(tabs) do
            btn.BackgroundColor3 = (tid == id) and Color3.fromRGB(220, 25, 45) or Color3.fromRGB(26, 26, 32)
        end
        for pid, page in pairs(pages) do
            page.Visible = (pid == id)
        end
    end

    local tabDefs = {
        { id = "AIM", txt = L("aimTab") },
        { id = "ESP", txt = L("espTab") },
        { id = "WORLD", txt = L("worldTab") },
        { id = "WPN", txt = L("wpnTab") },
        { id = "OPT", txt = L("optTab") },
        { id = "SET", txt = L("setTab") },
    }

    for _, tab in ipairs(tabDefs) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1 / 6, -3, 1, -6)
        b.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
        b.Text = tab.txt
        b.TextColor3 = Color3.new(1, 1, 1)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 8
        b.Parent = TabBar
        corner(b, 6)
        tabs[tab.id] = b
        b.Activated:Connect(function()
            selectTab(tab.id)
        end)
    end

    selectTab("AIM")

    local function addToggle(parent, text, key, onChange)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, -4, 0, 40)
        row.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
        row.Parent = parent
        corner(row, 8)

        local rowStroke = Instance.new("UIStroke", row)
        rowStroke.Color = Color3.fromRGB(45, 45, 55)
        rowStroke.Thickness = 1

        label(
            row,
            text,
            UDim2.fromOffset(12, 0),
            UDim2.new(1, -70, 1, 0),
            Enum.Font.Gotham,
            Color3.new(1, 1, 1),
            Enum.TextXAlignment.Left,
            12
        )

        local track = Instance.new("Frame")
        track.Size = UDim2.fromOffset(38, 20)
        track.Position = UDim2.new(1, -50, 0.5, -10)
        track.BackgroundColor3 = Color3.fromRGB(38, 38, 46)
        track.Parent = row
        corner(track, 10)

        local knob = Instance.new("Frame")
        knob.Size = UDim2.fromOffset(16, 16)
        knob.Position = UDim2.fromOffset(2, 2)
        knob.BackgroundColor3 = Color3.new(1, 1, 1)
        knob.Parent = track
        corner(knob, 8)

        local btn = Instance.new("TextButton")
        btn.Size = UDim2.fromScale(1, 1)
        btn.BackgroundTransparency = 1
        btn.Text = ""
        btn.Parent = row

        local function refresh()
            local on = Config[key]
            track.BackgroundColor3 = on and Color3.fromRGB(220, 25, 45) or Color3.fromRGB(38, 38, 46)
            knob.Position = on and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2)
            rowStroke.Color = on and Color3.fromRGB(220, 25, 45) or Color3.fromRGB(45, 45, 55)
            if key == "Aimbot" then
                updateQuickAimBtn()
            end
            if key == "ShowAimBtn" then
                AimQuickBtn.Visible = unlocked and Config.ShowAimBtn
            end
        end

        refresh()

        btn.Activated:Connect(function()
            Config[key] = not Config[key]
            refresh()
            if onChange then
                onChange(Config[key])
            end
        end)
    end

    local function addSlider(parent, text, key, min, max, step, fmt)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, -4, 0, 56)
        row.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
        row.Parent = parent
        corner(row, 8)

        label(
            row,
            text,
            UDim2.fromOffset(12, 5),
            UDim2.new(1, -90, 0, 18),
            Enum.Font.Gotham,
            Color3.new(1, 1, 1),
            Enum.TextXAlignment.Left,
            12
        )

        local valLbl = label(
            row,
            fmt and fmt(Config[key]) or tostring(Config[key]),
            UDim2.new(1, -90, 0, 18),
            UDim2.fromOffset(76, 5),
            Enum.Font.GothamBold,
            Color3.fromRGB(230, 50, 70),
            Enum.TextXAlignment.Right,
            12
        )

        local bar = Instance.new("Frame")
        bar.Size = UDim2.new(1, -24, 0, 5)
        bar.Position = UDim2.new(0, 12, 1, -16)
        bar.BackgroundColor3 = Color3.fromRGB(38, 38, 46)
        bar.Parent = row
        corner(bar, 3)

        local fill = Instance.new("Frame")
        fill.Size = UDim2.new((Config[key] - min) / (max - min), 0, 1, 0)
        fill.BackgroundColor3 = Color3.fromRGB(220, 25, 45)
        fill.Parent = bar
        corner(fill, 3)

        local hit = Instance.new("TextButton")
        hit.Size = UDim2.new(1, 0, 0, 24)
        hit.Position = UDim2.new(0, 0, 0.5, -12)
        hit.BackgroundTransparency = 1
        hit.Text = ""
        hit.Parent = bar

        local function setFromX(x)
            local ratio = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
            local v = min + (max - min) * ratio
            if step > 0 then
                v = math.floor(v / step + 0.5) * step
            end
            Config[key] = v
            fill.Size = UDim2.new(ratio, 0, 1, 0)
            valLbl.Text = fmt and fmt(v) or tostring(v)
            if key == "MenuSize" and uiscale then
                uiscale.Scale = v
            end
            if key == "MenuTransparency" and Main then
                Main.BackgroundTransparency = v
            end
        end

        local dragging = false
        hit.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = true
                setFromX(input.Position.X)
            end
        end)
        UIS.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
                setFromX(input.Position.X)
            end
        end)
        UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
    end

    local function addButton(parent, text, cb)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, -4, 0, 38)
        b.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
        b.Text = text
        b.TextColor3 = Color3.new(1, 1, 1)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 12
        b.Parent = parent
        corner(b, 8)

        local bStroke = Instance.new("UIStroke", b)
        bStroke.Color = Color3.fromRGB(220, 25, 45)
        bStroke.Thickness = 1

        b.Activated:Connect(function()
            cb(b)
        end)
        return b
    end

    -- AIM TAB
    addToggle(pages.AIM, L("aimbot"), "Aimbot")
    addToggle(pages.AIM, L("showAimBtn"), "ShowAimBtn")
    addToggle(pages.AIM, L("lockAim"), "LockAim")
    addToggle(pages.AIM, L("silentAim"), "SilentAim")
    addToggle(pages.AIM, L("wallCheck"), "WallCheck")
    addToggle(pages.AIM, L("teamCheck"), "TeamCheck")
    addToggle(pages.AIM, L("showFOV"), "ShowFOV")
    addSlider(pages.AIM, L("fov"), "FOV", 30, 400, 5)
    addSlider(pages.AIM, L("smooth"), "Smoothness", 0.05, 0.6, 0.01, function(v)
        return string.format("%.2f", v)
    end)
    addButton(pages.AIM, L("target") .. ": " .. Config.TargetPart, function(b)
        local opts = { "Head", "HumanoidRootPart", "UpperTorso", "Torso" }
        local i = 1
        for j, k in ipairs(opts) do
            if k == Config.TargetPart then
                i = j
                break
            end
        end
        i = (i % #opts) + 1
        Config.TargetPart = opts[i]
        b.Text = L("target") .. ": " .. Config.TargetPart
    end)

    -- ESP TAB
    addToggle(pages.ESP, L("playerESP"), "ESP")
    addToggle(pages.ESP, L("showBox"), "ShowBox")
    addToggle(pages.ESP, L("showName"), "ShowName")
    addToggle(pages.ESP, L("showDist"), "ShowDist")
    addToggle(pages.ESP, L("showHealth"), "ShowHealth")
    addToggle(pages.ESP, L("showSkeleton"), "ShowSkeleton")
    addToggle(pages.ESP, L("showArrows"), "ShowArrows")

    -- WORLD TAB
    addToggle(pages.WORLD, L("worldESP"), "WorldESP")
    addToggle(pages.WORLD, L("worldOre"), "WorldOre")
    addToggle(pages.WORLD, L("worldFabric"), "WorldFabric")
    addSlider(pages.WORLD, L("worldMaxDist"), "WorldMaxDist", 50, 1000, 25)

    -- WEAPON TAB
    addToggle(pages.WPN, L("noRecoil"), "NoRecoil")
    addToggle(pages.WPN, L("noSpread"), "NoSpread")

    -- OPT TAB
    addToggle(pages.OPT, L("noGrass"), "NoGrass", applyGrass)
    addToggle(pages.OPT, L("noShadows"), "NoShadows", applyShadows)
    addToggle(pages.OPT, L("noEffects"), "NoEffects", applyEffects)
    addToggle(pages.OPT, L("noParticles"), "NoParticles", applyParticles)
    addToggle(pages.OPT, L("noLeaves"), "NoLeaves", applyLeaves)

    -- SET TAB
    addSlider(pages.SET, L("maxDistance"), "MaxDistance", 50, 1000, 25)
    addSlider(pages.SET, L("menuSize"), "MenuSize", 0.6, 1.4, 0.05, function(v)
        return string.format("%.2f", v)
    end)
    addSlider(pages.SET, L("menuTransp"), "MenuTransparency", 0, 0.7, 0.05, function(v)
        return string.format("%.2f", v)
    end)
    addButton(pages.SET, L("language") .. ": " .. Lang, function()
        Lang = (Lang == "RU") and "EN" or "RU"
        buildMenu()
        Main.Visible = true
        MenuBtn.Visible = false
    end)

    makeDraggable(Main, Header)
end

makeTapDrag(MenuBtn, function()
    if unlocked and Main then
        Main.Visible = true
        MenuBtn.Visible = false
    end
end)

local function tryUnlock()
    if keyBox.Text == CORRECT_KEY then
        unlocked = true
        KeyFrame:Destroy()
        buildMenu()
        MenuBtn.Visible = true
        Watermark.Visible = true
        AimQuickBtn.Visible = Config.ShowAimBtn
        updateQuickAimBtn()
        installHooks()
    else
        keyBox.Text = ""
        keyHint.Text = L("wrong")
        task.delay(2, function()
            if keyHint and keyHint.Parent then
                keyHint.Text = ""
            end
        end)
    end
end

keyBtn.Activated:Connect(tryUnlock)
keyBox.FocusLost:Connect(function(enter)
    if enter then
        tryUnlock()
    end
end)

-- ================= MAIN RENDER LOOP =================
local lastTarget = nil

RunService.RenderStepped:Connect(function()
    if not unlocked then
        return
    end

    if fovCircle then
        fovCircle.Visible = Config.Aimbot and Config.ShowFOV
        if fovCircle.Visible then
            fovCircle.Position = Camera.ViewportSize / 2
            fovCircle.Radius = Config.FOV
        end
    end

    if Config.ESP then
        updateESP()
        updateArrows()
    else
        clearArrows()
    end

    updateWorldESP()

    -- ЛИПКИЙ АИМ (жёсткий лок)
    if Config.Aimbot then
        local keep = lastTarget
            and lastTarget.part
            and lastTarget.part.Parent
            and lastTarget.target.humanoid.Health > 0
            and (lastTarget.part.Position - Camera.CFrame.Position).Magnitude <= Config.MaxDistance

        if not keep then
            lastTarget = getAimTarget()
        end

        if lastTarget and lastTarget.part and lastTarget.part.Parent then
            local goal = CFrame.new(Camera.CFrame.Position, lastTarget.part.Position)
            if Config.LockAim then
                Camera.CFrame = goal
            else
                Camera.CFrame = Camera.CFrame:Lerp(goal, math.clamp(Config.Smoothness, 0.01, 1))
            end
        end
    else
        lastTarget = nil
    end

    -- SILENT AIM цель
    if Config.SilentAim then
        local st = getAimTarget()
        silentTargetPos = st and st.part.Position or nil
    else
        silentTargetPos = nil
    end
end)

print("[by mokek] DEGRADE v17.0 ULTRA loaded")
