--[[ by mokek | DEGRADE | v24.0 OPTIMIZED ]]
local Players      = game:GetService("Players")
local RunService   = game:GetService("RunService")
local UIS          = game:GetService("UserInputService")
local Lighting     = game:GetService("Lighting")
local RepStorage   = game:GetService("ReplicatedStorage")

local LP           = Players.LocalPlayer
local Camera       = workspace.CurrentCamera

local CORRECT_KEY  = "1234%"
local unlocked     = false
local Lang         = "RU"

local Config = {
    Aimbot = false, LockAim = true, ShowFOV = true, ShowAimBtn = true,
    FOV = 250, Smoothness = 0.5, TargetPart = "Head", MaxDistance = 500,
    WallCheck = false, TeamCheck = false, SilentAim = false,

    ESP = false, ShowBox = true, ShowName = true, ShowDist = true, ShowHealth = true,
    ShowSkeleton = false, ShowArrows = false, ShowClothes = true, ShowWeapon = true,

    WorldESP = false, WorldMetal = false, WorldSulfur = false,
    WorldStone = false, WorldFabric = false, WorldMaxDist = 400,

    NoRecoil = false, NoSpread = false, SkinChanger = false,

    NoGrass = false, NoLeaves = false, NoEffects = false,
    NoParticles = false, NoShadows = false,

    MenuSize = 1.0, MenuTransparency = 0,
}

local T = {
    RU = {
        keyTitle="BY MOKEK", keySub="Введите ключ", keyPh="Ключ...", enter="ВОЙТИ", wrong="Неверный ключ!",
        aimTab="АИМ", espTab="ЕСП", worldTab="МИР", wpnTab="ОРУЖИЕ", optTab="ОПТ", setTab="НАСТР",
        aimbot="Аимбот", lockAim="Жёсткий лок", silentAim="Магические пули",
        wallCheck="Сквозь стены", teamCheck="Проверка команды", showFOV="FOV круг",
        showAimBtn="Кнопка Аима", fov="FOV", smooth="Плавность", target="Часть тела",
        playerESP="ЕСП игроков", showBox="Рамка", showName="Имя", showDist="Дистанция",
        showHealth="Здоровье", showSkeleton="Скелет", showArrows="Стрелки",
        showClothes="Одежда", showWeapon="Оружие",
        worldESP="ЕСП ресурсов", worldMetal="Металл", worldSulfur="Сера",
        worldStone="Камень", worldFabric="Ткань", worldMaxDist="Дальность мира",
        noRecoil="Нет отдачи", noSpread="Нет разброса", skinChanger="Скинченджер",
        noGrass="Убрать траву", noLeaves="Листья / кусты", noEffects="Эффекты",
        noParticles="Частицы", noShadows="Тени",
        menuSize="Размер меню", menuTransp="Прозрачность", language="Язык",
        maxDistance="Дальность (м)", undetected="UNDETECTED",
        playersCount="Игроков: ", scanCodes="СКАНИРОВАТЬ КОДЫ",
    },
    EN = {
        keyTitle="BY MOKEK", keySub="Enter key", keyPh="Key...", enter="ENTER", wrong="Wrong key!",
        aimTab="AIM", espTab="ESP", worldTab="WORLD", wpnTab="WEAPON", optTab="OPT", setTab="SETTINGS",
        aimbot="Aimbot", lockAim="Hard Lock", silentAim="Silent Aim",
        wallCheck="Through Walls", teamCheck="Team Check", showFOV="FOV Circle",
        showAimBtn="Aim Button", fov="FOV", smooth="Smoothness", target="Target Part",
        playerESP="Player ESP", showBox="Box", showName="Name", showDist="Distance",
        showHealth="Health", showSkeleton="Skeleton", showArrows="Arrows",
        showClothes="Clothes", showWeapon="Weapon",
        worldESP="World ESP", worldMetal="Metal", worldSulfur="Sulfur",
        worldStone="Stone", worldFabric="Fabric", worldMaxDist="World Range",
        noRecoil="No Recoil", noSpread="No Spread", skinChanger="Skin Changer",
        noGrass="No Grass", noLeaves="Leaves / Bushes", noEffects="Effects",
        noParticles="Particles", noShadows="Shadows",
        menuSize="Menu Size", menuTransp="Transparency", language="Language",
        maxDistance="Max Distance", undetected="UNDETECTED",
        playersCount="Players: ", scanCodes="SCAN BASE CODES",
    },
}
local function L(k) return T[Lang][k] or k end

-- ================= SKINS =================
local Skins = {
    ["AK-47"] = {
        {Name="Default",Color=Color3.fromRGB(90,90,90)},
        {Name="Red Dragon",Color=Color3.fromRGB(180,30,30)},
        {Name="Blue Ice",Color=Color3.fromRGB(40,130,220)},
        {Name="Golden",Color=Color3.fromRGB(230,180,40)},
        {Name="Dark Shadow",Color=Color3.fromRGB(35,35,35)},
    },
    ["MP5K"] = {
        {Name="Default",Color=Color3.fromRGB(80,80,80)},
        {Name="Military",Color=Color3.fromRGB(60,90,55)},
        {Name="Crimson",Color=Color3.fromRGB(180,35,35)},
        {Name="Arctic",Color=Color3.fromRGB(190,210,220)},
    },
    ["Axe"] = {
        {Name="Default",Color=Color3.fromRGB(110,90,70)},
        {Name="Golden Axe",Color=Color3.fromRGB(230,180,40)},
        {Name="Blood Axe",Color=Color3.fromRGB(150,25,25)},
    },
    ["Stone"] = {
        {Name="Default",Color=Color3.fromRGB(110,110,110)},
        {Name="Obsidian",Color=Color3.fromRGB(35,25,55)},
        {Name="Crystal",Color=Color3.fromRGB(80,180,220)},
    },
    ["Torch"] = {
        {Name="Default",Color=Color3.fromRGB(220,120,30)},
        {Name="Blue Flame",Color=Color3.fromRGB(30,130,255)},
        {Name="Green Flame",Color=Color3.fromRGB(40,220,100)},
    },
    ["Pickaxe"] = {
        {Name="Default",Color=Color3.fromRGB(110,110,110)},
        {Name="Gold",Color=Color3.fromRGB(230,180,40)},
    },
    ["Thompson"] = {
        {Name="Default",Color=Color3.fromRGB(90,70,50)},
        {Name="Deck the Halls",Color=Color3.fromRGB(160,30,30)},
    },
    ["Python"] = {
        {Name="Default",Color=Color3.fromRGB(80,80,80)},
        {Name="Golden",Color=Color3.fromRGB(230,180,40)},
    },
    ["Shotgun"] = {
        {Name="Default",Color=Color3.fromRGB(100,75,50)},
        {Name="Deck the Halls",Color=Color3.fromRGB(170,35,35)},
    },
}
local SkinNames = {}
for name in pairs(Skins) do table.insert(SkinNames, name) end
table.sort(SkinNames, function(a,b) return #a > #b end)

local SelectedSkins = {}
local OriginalColors = setmetatable({}, {__mode="k"})

local function getMatchKey(toolName)
    local tn = toolName:lower()
    for _, key in ipairs(SkinNames) do
        if tn:find(key:lower(), 1, true) then return key end
    end
    return nil
end

local function applySkinToTool(tool)
    if not Config.SkinChanger or not tool or not tool.Parent then return end
    local key = getMatchKey(tool.Name)
    if not key then return end
    local skin = SelectedSkins[key]
    if not skin then return end
    for _, part in ipairs(tool:GetDescendants()) do
        if part:IsA("BasePart") then
            if OriginalColors[part] == nil then OriginalColors[part] = part.Color end
            pcall(function() part.Color = skin.Color end)
        end
    end
end

local function applySkinToCurrentTool()
    local char = LP.Character
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") then applySkinToTool(child) end
    end
end

local function restoreAllTools()
    local char = LP.Character
    if not char then return end
    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") then
            for _, part in ipairs(tool:GetDescendants()) do
                if part:IsA("BasePart") and OriginalColors[part] then
                    pcall(function() part.Color = OriginalColors[part] end)
                end
            end
        end
    end
end

local function bindCharacterEvents(char)
    if not char then return end
    char.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            task.wait(0.05)
            applySkinToTool(child)
        end
    end)
end
LP.CharacterAdded:Connect(bindCharacterEvents)
if LP.Character then bindCharacterEvents(LP.Character) end

-- ================= UTILS =================
local hasDrawing = pcall(function() local t=Drawing.new("Circle"); t:Remove(); return true end)
local function safeRemove(o) if o then pcall(function() o:Remove() end) end end

local GUI = Instance.new("ScreenGui")
GUI.Name = "MokekDegradeV24"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.DisplayOrder = 999999
local okCore, coreGui = pcall(function() return game:GetService("CoreGui") end)
GUI.Parent = (okCore and coreGui) or LP:WaitForChild("PlayerGui")

local function corner(o,r) local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r or 8); c.Parent=o; return c end
local function label(p,t,pos,sz,f,col,al,ts)
    local l=Instance.new("TextLabel")
    l.BackgroundTransparency=1 l.Position=pos l.Size=sz l.Text=t
    l.TextColor3=col or Color3.new(1,1,1) l.Font=f or Enum.Font.Gotham
    l.TextSize=ts or 13 l.TextXAlignment=al or Enum.TextXAlignment.Left
    l.Parent=p return l
end

-- ================= DRAG =================
local dragTarget=nil dragStart=nil startPos=nil dragMoved=false dragOnTap=nil dragIsTapDrag=false
local function bindDrag(obj,isTapDrag,onTap)
    obj.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
            dragTarget=obj dragStart=input.Position startPos=obj.Position dragMoved=false dragOnTap=onTap dragIsTapDrag=isTapDrag
        end
    end)
end
UIS.InputChanged:Connect(function(input)
    if not dragTarget then return end
    if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseMovement then
        local delta=input.Position-dragStart
        if dragIsTapDrag then
            if math.abs(delta.X)>8 or math.abs(delta.Y)>8 then dragMoved=true end
            if dragMoved then
                dragTarget.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
            end
        else
            if math.abs(delta.X)>2 or math.abs(delta.Y)>2 then
                dragTarget.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
            end
        end
    end
end)
UIS.InputEnded:Connect(function(input)
    if not dragTarget then return end
    if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
        if dragIsTapDrag and not dragMoved and dragOnTap then pcall(dragOnTap) end
        dragTarget=nil dragOnTap=nil
    end
end)

local function closeScript()
    unlocked=false
    pcall(function() if GUI and GUI.Parent then GUI:Destroy() end end)
    print("[by mokek] Script closed (undetected)")
end

-- ================= TOP PLAYER COUNTER =================
local PlayerCounter = Instance.new("TextLabel")
PlayerCounter.Size = UDim2.fromOffset(220, 26)
PlayerCounter.Position = UDim2.new(0.5, -110, 0, 6)
PlayerCounter.BackgroundTransparency = 1
PlayerCounter.Text = L("playersCount") .. "0"
PlayerCounter.TextColor3 = Color3.new(1, 1, 1)
PlayerCounter.Font = Enum.Font.GothamBold
PlayerCounter.TextSize = 18
PlayerCounter.TextStrokeTransparency = 0
PlayerCounter.TextStrokeColor3 = Color3.fromRGB(200, 25, 45)
PlayerCounter.Visible = false
PlayerCounter.Parent = GUI

-- ================= BASE SCANNER =================
local BaseCodeWindow = Instance.new("Frame")
BaseCodeWindow.Size = UDim2.fromOffset(350, 280)
BaseCodeWindow.Position = UDim2.new(0.5, -175, 0.5, -140)
BaseCodeWindow.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
BaseCodeWindow.Visible = false
BaseCodeWindow.Parent = GUI
corner(BaseCodeWindow, 12)
local bcStroke = Instance.new("UIStroke", BaseCodeWindow)
bcStroke.Color = Color3.fromRGB(220, 25, 45)
bcStroke.Thickness = 1.5

label(BaseCodeWindow, "BASE CODES / КОДЫ БАЗ", UDim2.fromOffset(10, 6), UDim2.new(1, -70, 0, 22), Enum.Font.GothamBold, Color3.new(1, 1, 1), Enum.TextXAlignment.Left, 13)

local bcList = Instance.new("ScrollingFrame")
bcList.Size = UDim2.new(1, -16, 1, -44)
bcList.Position = UDim2.fromOffset(8, 34)
bcList.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
bcList.BorderSizePixel = 0
bcList.ScrollBarThickness = 2
bcList.ScrollBarImageColor3 = Color3.fromRGB(220, 25, 45)
bcList.AutomaticCanvasSize = Enum.AutomaticSize.Y
bcList.CanvasSize = UDim2.new(0, 0, 0, 0)
bcList.Parent = BaseCodeWindow
corner(bcList, 8)

local bcLayout = Instance.new("UIListLayout", bcList)
bcLayout.Padding = UDim.new(0, 4)
bcLayout.SortOrder = Enum.SortOrder.LayoutOrder

local bcRefresh = Instance.new("TextButton")
bcRefresh.Size = UDim2.fromOffset(26, 22)
bcRefresh.Position = UDim2.new(1, -62, 0, 6)
bcRefresh.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
bcRefresh.Text = "R"
bcRefresh.TextColor3 = Color3.new(1, 1, 1)
bcRefresh.Font = Enum.Font.GothamBold
bcRefresh.TextSize = 12
bcRefresh.Parent = BaseCodeWindow
corner(bcRefresh, 6)

local bcClose = Instance.new("TextButton")
bcClose.Size = UDim2.fromOffset(26, 22)
bcClose.Position = UDim2.new(1, -32, 0, 6)
bcClose.BackgroundColor3 = Color3.fromRGB(180, 20, 35)
bcClose.Text = "X"
bcClose.TextColor3 = Color3.new(1, 1, 1)
bcClose.Font = Enum.Font.GothamBold
bcClose.TextSize = 12
bcClose.Parent = BaseCodeWindow
corner(bcClose, 6)
bcClose.Activated:Connect(function() BaseCodeWindow.Visible = false end)

local KEYWORDS = {"code","password","pass","pin","key","lock","secret","combination","комбинация","код","пароль"}
local function hasKeyword(name)
    local n = name:lower()
    for _, k in ipairs(KEYWORDS) do
        if n:find(k, 1, true) then return true end
    end
    return false
end

local function scanBaseCodes()
    for _, child in ipairs(bcList:GetChildren()) do
        if child:IsA("TextLabel") then child:Destroy() end
    end
    local found = 0
    local function addResult(text)
        found = found + 1
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -8, 0, 22)
        lbl.BackgroundTransparency = 1
        lbl.Text = text
        lbl.TextColor3 = Color3.fromRGB(255, 220, 220)
        lbl.Font = Enum.Font.Code
        lbl.TextSize = 11
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.TextTruncate = Enum.TextTruncate.AtEnd
        lbl.Parent = bcList
        lbl.LayoutOrder = found
    end

    local roots = {workspace, RepStorage}
    for _, root in ipairs(roots) do
        for _, obj in ipairs(root:GetDescendants()) do
            if obj:IsA("StringValue") or obj:IsA("NumberValue") then
                if hasKeyword(obj.Name) then
                    addResult("[" .. obj.ClassName .. "] " .. obj.Name .. " = " .. tostring(obj.Value) .. " → " .. obj:GetFullName())
                end
            end
            if obj:IsA("Instance") then
                local ok, attrs = pcall(function() return obj:GetAttributes() end)
                if ok and attrs then
                    for attrName, attrVal in pairs(attrs) do
                        if hasKeyword(attrName) then
                            addResult("[Attr] " .. obj.Name .. "." .. attrName .. " = " .. tostring(attrVal) .. " → " .. obj:GetFullName())
                        end
                    end
                end
            end
            if obj:IsA("ProximityPrompt") then
                local txt = (obj.ActionText or "") .. " " .. (obj.ObjectText or "")
                if hasKeyword(txt) or hasKeyword(obj.Name) then
                    addResult("[Prompt] " .. obj.Name .. " → " .. txt .. " (" .. obj:GetFullName() .. ")")
                end
            end
            if obj:IsA("TextLabel") then
                local t = obj.Text
                if t and #t <= 16 and t:match("%d") and hasKeyword(obj.Name) then
                    addResult("[Label] " .. obj.Name .. " = " .. t .. " → " .. obj:GetFullName())
                end
            end
        end
    end

    if found == 0 then
        addResult("Ничего не найдено. Коды, скорее всего, хранятся на сервере.")
    end
end
bcLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    bcList.CanvasSize = UDim2.new(0, 0, 0, bcLayout.AbsoluteContentSize.Y + 8)
end)
bcRefresh.Activated:Connect(scanBaseCodes)

-- ================= KEY WINDOW =================
local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.fromOffset(310, 270)
KeyFrame.Position = UDim2.new(0.5, -155, 0.5, -135)
KeyFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
KeyFrame.Active = true
KeyFrame.Parent = GUI
corner(KeyFrame, 14)
local ks = Instance.new("UIStroke", KeyFrame); ks.Color=Color3.fromRGB(220,25,45); ks.Thickness=1.6

label(KeyFrame, L("keyTitle"), UDim2.fromOffset(0,12), UDim2.new(1,0,0,30), Enum.Font.GothamBold, Color3.new(1,1,1), Enum.TextXAlignment.Center, 22)
local keySub = label(KeyFrame, L("keySub"), UDim2.fromOffset(0,44), UDim2.new(1,0,0,18), Enum.Font.Gotham, Color3.fromRGB(180,180,190), Enum.TextXAlignment.Center, 11)

local langRow = Instance.new("Frame")
langRow.Size = UDim2.new(1,-28,0,32)
langRow.Position = UDim2.fromOffset(14,72)
langRow.BackgroundColor3 = Color3.fromRGB(20,20,26)
langRow.Parent = KeyFrame
corner(langRow,8)
local ruBtn = Instance.new("TextButton")
ruBtn.Size = UDim2.new(0.5,-4,1,-6)
ruBtn.Position = UDim2.fromOffset(2,3)
ruBtn.BackgroundColor3 = Color3.fromRGB(220,25,45)
ruBtn.Text = "RU"
ruBtn.TextColor3 = Color3.new(1,1,1)
ruBtn.Font = Enum.Font.GothamBold
ruBtn.TextSize = 12
ruBtn.Parent = langRow
corner(ruBtn,6)
local enBtn = Instance.new("TextButton")
enBtn.Size = UDim2.new(0.5,-4,1,-6)
enBtn.Position = UDim2.new(0.5,0,0,3)
enBtn.BackgroundColor3 = Color3.fromRGB(32,32,40)
enBtn.Text = "EN"
enBtn.TextColor3 = Color3.new(1,1,1)
enBtn.Font = Enum.Font.GothamBold
enBtn.TextSize = 12
enBtn.Parent = langRow
corner(enBtn,6)

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1,-28,0,38)
keyBox.Position = UDim2.fromOffset(14,112)
keyBox.BackgroundColor3 = Color3.fromRGB(20,20,26)
keyBox.PlaceholderText = L("keyPh")
keyBox.PlaceholderColor3 = Color3.fromRGB(120,120,130)
keyBox.Text = ""
keyBox.TextColor3 = Color3.new(1,1,1)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 14
keyBox.ClearTextOnFocus = false
keyBox.Parent = KeyFrame
corner(keyBox,8)

local keyBtn = Instance.new("TextButton")
keyBtn.Size = UDim2.new(1,-28,0,38)
keyBtn.Position = UDim2.fromOffset(14,158)
keyBtn.BackgroundColor3 = Color3.fromRGB(220,25,45)
keyBtn.Text = L("enter")
keyBtn.TextColor3 = Color3.new(1,1,1)
keyBtn.Font = Enum.Font.GothamBold
keyBtn.TextSize = 14
keyBtn.Parent = KeyFrame
corner(keyBtn,8)

local undetectedKeyBtn = Instance.new("TextButton")
undetectedKeyBtn.Size = UDim2.new(1,-28,0,32)
undetectedKeyBtn.Position = UDim2.fromOffset(14,204)
undetectedKeyBtn.BackgroundColor3 = Color3.fromRGB(180,20,35)
undetectedKeyBtn.Text = L("undetected")
undetectedKeyBtn.TextColor3 = Color3.new(1,1,1)
undetectedKeyBtn.Font = Enum.Font.GothamBold
undetectedKeyBtn.TextSize = 12
undetectedKeyBtn.Parent = KeyFrame
corner(undetectedKeyBtn,8)
undetectedKeyBtn.Activated:Connect(closeScript)

local keyHint = label(KeyFrame, "", UDim2.fromOffset(0,240), UDim2.new(1,0,0,18), Enum.Font.Gotham, Color3.fromRGB(255,70,70), Enum.TextXAlignment.Center, 11)

local function refreshKeyLang()
    keySub.Text = L("keySub")
    keyBox.PlaceholderText = L("keyPh")
    keyBtn.Text = L("enter")
    undetectedKeyBtn.Text = L("undetected")
    ruBtn.BackgroundColor3 = (Lang=="RU") and Color3.fromRGB(220,25,45) or Color3.fromRGB(32,32,40)
    enBtn.BackgroundColor3 = (Lang=="EN") and Color3.fromRGB(220,25,45) or Color3.fromRGB(32,32,40)
    PlayerCounter.Text = L("playersCount") .. tostring(#Players:GetPlayers())
end
ruBtn.Activated:Connect(function() Lang="RU"; refreshKeyLang() end)
enBtn.Activated:Connect(function() Lang="EN"; refreshKeyLang() end)
bindDrag(KeyFrame, false)

-- ================= FLOATING BUTTONS =================
local MenuBtn = Instance.new("TextButton")
MenuBtn.Size = UDim2.fromOffset(52,52)
MenuBtn.Position = UDim2.new(0,14,0.5,-56)
MenuBtn.BackgroundColor3 = Color3.fromRGB(14,14,18)
MenuBtn.Text = ""
MenuBtn.Visible = false
MenuBtn.Parent = GUI
corner(MenuBtn,12)
local mStroke = Instance.new("UIStroke", MenuBtn); mStroke.Color=Color3.fromRGB(220,25,45); mStroke.Thickness=1.6
local il = Instance.new("UIListLayout", MenuBtn)
il.FillDirection = Enum.FillDirection.Vertical
il.Padding = UDim.new(0,3)
il.HorizontalAlignment = Enum.HorizontalAlignment.Center
il.VerticalAlignment = Enum.VerticalAlignment.Center
for i=1,3 do
    local bar = Instance.new("Frame")
    bar.Size = UDim2.fromOffset(24,3)
    bar.BackgroundColor3 = Color3.new(1,1,1)
    bar.BorderSizePixel = 0
    bar.Parent = MenuBtn
    corner(bar,2)
end

local AimQuickBtn = Instance.new("TextButton")
AimQuickBtn.Size = UDim2.fromOffset(52,52)
AimQuickBtn.Position = UDim2.new(0,14,0.5,2)
AimQuickBtn.BackgroundColor3 = Color3.fromRGB(16,20,30)
AimQuickBtn.Text = "AIM"
AimQuickBtn.TextColor3 = Color3.fromRGB(200,220,255)
AimQuickBtn.Font = Enum.Font.GothamBold
AimQuickBtn.TextSize = 12
AimQuickBtn.Visible = false
AimQuickBtn.Parent = GUI
corner(AimQuickBtn,12)
local aqStroke = Instance.new("UIStroke", AimQuickBtn); aqStroke.Color=Color3.fromRGB(70,130,210); aqStroke.Thickness=1.6; aqStroke.Transparency=0.25
local aqGlow = Instance.new("UIStroke", AimQuickBtn); aqGlow.Color=Color3.fromRGB(90,160,240); aqGlow.Thickness=3; aqGlow.Transparency=0.8

local function updateQuickAimBtn()
    if Config.Aimbot then
        AimQuickBtn.BackgroundColor3 = Color3.fromRGB(30,60,110)
        AimQuickBtn.TextColor3 = Color3.new(1,1,1)
        aqStroke.Color = Color3.fromRGB(100,180,255)
        aqStroke.Transparency = 0
        aqGlow.Transparency = 0.5
    else
        AimQuickBtn.BackgroundColor3 = Color3.fromRGB(16,20,30)
        AimQuickBtn.TextColor3 = Color3.fromRGB(200,220,255)
        aqStroke.Color = Color3.fromRGB(70,130,210)
        aqStroke.Transparency = 0.25
        aqGlow.Transparency = 0.8
    end
end
bindDrag(AimQuickBtn, true, function()
    Config.Aimbot = not Config.Aimbot
    updateQuickAimBtn()
end)

local BaseScanBtn = Instance.new("TextButton")
BaseScanBtn.Size = UDim2.fromOffset(52,52)
BaseScanBtn.Position = UDim2.new(0,14,0.5,60)
BaseScanBtn.BackgroundColor3 = Color3.fromRGB(14,14,18)
BaseScanBtn.Text = "CODES"
BaseScanBtn.TextColor3 = Color3.fromRGB(255,180,180)
BaseScanBtn.Font = Enum.Font.GothamBold
BaseScanBtn.TextSize = 9
BaseScanBtn.Visible = false
BaseScanBtn.Parent = GUI
corner(BaseScanBtn,12)
local bsbStroke = Instance.new("UIStroke", BaseScanBtn)
bsbStroke.Color = Color3.fromRGB(220,25,45)
bsbStroke.Thickness = 1.6
bindDrag(BaseScanBtn, true, function()
    if unlocked then
        BaseCodeWindow.Visible = true
        scanBaseCodes()
    end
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
                        table.insert(list, {character=char, humanoid=hum, root=root, head=char:FindFirstChild("Head"), name=p.Name})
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
                    table.insert(list, {character=m, humanoid=hum, root=root, head=m:FindFirstChild("Head"), name=m.Name})
                    seen[m] = true
                end
            end
        end
    end
    return list
end

local function getTargets()
    local now = os.clock()
    if now - lastTargetScan >= 0.3 then
        cachedTargets = collectTargets()
        lastTargetScan = now
    end
    return cachedTargets
end

-- Переиспользуемый RaycastParams (оптимизация)
local rayParams = RaycastParams.new()
do
    local ok, ft = pcall(function() return Enum.RaycastFilterType.Exclude end)
    rayParams.FilterType = ok and ft or Enum.RaycastFilterType.Blacklist
end

local function isVisible(char, part)
    if Config.WallCheck then return true end
    local ignore = {char, Camera}
    local cp = workspace:FindFirstChild("CombatProjectiles"); if cp then table.insert(ignore, cp) end
    local wd = workspace:FindFirstChild("WeaponDisplays"); if wd then table.insert(ignore, wd) end
    local vh = workspace:FindFirstChild("Vehicles"); if vh then table.insert(ignore, vh) end
    rayParams.FilterDescendantsInstances = ignore
    return workspace:Raycast(Camera.CFrame.Position, part.Position - Camera.CFrame.Position, rayParams) == nil
end

-- ОПТИМИЗИРОВАННАЯ: сначала FOV-проверка, потом Raycast только для ближайших 5
local function getAimTarget()
    local center = Camera.ViewportSize / 2
    local candidates = {}
    for _, t in ipairs(getTargets()) do
        local part = t.character:FindFirstChild(Config.TargetPart) or t.head or t.root
        if part then
            local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
            if onScreen then
                local delta = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                if delta <= Config.FOV then
                    table.insert(candidates, {delta=delta, part=part, target=t})
                end
            end
        end
    end
    if #candidates == 0 then return nil end
    table.sort(candidates, function(a,b) return a.delta < b.delta end)
    -- Raycast только для первых 5 (кто ближе всего к центру)
    local limit = math.min(#candidates, 5)
    for i = 1, limit do
        local c = candidates[i]
        if isVisible(c.target.character, c.part) then
            return {part=c.part, target=c.target}
        end
    end
    return nil
end

-- ================= SILENT AIM HOOKS =================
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
        local oldIndex = hookmetamethod(game, "__index", function(self, key)
            if not Config.SilentAim then return oldIndex(self, key) end
            if not checkcaller() and unlocked and silentTargetPos then
                if self == mouse then
                    if key == "Hit" then return CFrame.new(silentTargetPos) end
                    if key == "Target" then return lastAimTarget and lastAimTarget.part or nil end
                end
            end
            return oldIndex(self, key)
        end)
    end)

    pcall(function()
        local oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
            if not Config.SilentAim and not Config.NoSpread then return oldNamecall(self, ...) end
            if checkcaller() then return oldNamecall(self, ...) end
            local method = nil
            if getnamecallmethod then pcall(function() method = getnamecallmethod() end) end

            if unlocked and (silentTargetPos or (lastAimTarget and lastAimTarget.part)) then
                local targetPos = silentTargetPos or lastAimTarget.part.Position
                if method == "Raycast" and self == workspace and (Config.SilentAim or Config.NoSpread) then
                    local origin, direction, params = ...
                    local newDir = targetPos - origin
                    if newDir.Magnitude > 0.1 then
                        return oldNamecall(self, origin, newDir.Unit * direction.Magnitude, params)
                    end
                end
                if Config.SilentAim and (method == "FireServer" or method == "InvokeServer") then
                    local args = {...}
                    local modified = false
                    for i, arg in ipairs(args) do
                        local tp = typeof(arg)
                        if tp == "CFrame" then args[i] = CFrame.new(targetPos); modified = true
                        elseif tp == "Vector3" then args[i] = targetPos; modified = true end
                    end
                    if modified then return oldNamecall(self, table.unpack(args)) end
                end
            end
            return oldNamecall(self, ...)
        end)
    end)
end

-- ================= WORLD TARGETS =================
local worldCached = {metal={}, sulfur={}, stone={}, fabric={}}
local lastWorldScan = 0
local worldScanning = false

local function isExcluded(obj)
    local name = obj.Name:lower()
    if name:find("wall") or name:find("tool") or name:find("pick") or name:find("axe")
    or name:find("shirt") or name:find("armor") or name:find("hat") or name:find("clothes")
    or name:find("boots") or name:find("gloves") or name:find("pants") or name:find("jacket")
    or name:find("helmet") or name:find("fabric") or name:find("cloth") then
        return true
    end
    local parent = obj.Parent
    while parent and parent ~= workspace and parent ~= RepStorage do
        if parent:IsA("Tool") then return true end
        if parent:IsA("Model") and parent:FindFirstChildOfClass("Humanoid") then return true end
        parent = parent.Parent
    end
    return false
end

local function scanWorldAsync()
    if worldScanning or not Config.WorldESP then return end
    worldScanning = true
    task.spawn(function()
        local metal, sulfur, stone, fabric = {}, {}, {}, {}
        local camPos = Camera.CFrame.Position
        local maxD = Config.WorldMaxDist
        local count = 0
        for _, obj in ipairs(workspace:GetDescendants()) do
            count = count + 1
            if count % 500 == 0 then task.wait() end
            if obj:IsA("BasePart") and not isExcluded(obj) then
                local n = obj.Name:lower()
                local dist = (obj.Position - camPos).Magnitude
                if dist <= maxD then
                    if Config.WorldMetal and (n:find("iron") or n:find("copper") or n:find("gold") or n:find("metal") or n:find("ore") or n:find("steel")) then table.insert(metal, obj) end
                    if Config.WorldSulfur and (n:find("sulfur") or n:find("sulphur")) then table.insert(sulfur, obj) end
                    if Config.WorldStone and (n:find("rock") or n:find("stone") or n:find("coal") or n:find("flint")) then table.insert(stone, obj) end
                    if Config.WorldFabric and (n:find("fabric") or n:find("cloth") or n:find("cotton") or n:find("thread") or n:find("wool") or n:find("linen")) then table.insert(fabric, obj) end
                end
            end
        end
        worldCached.metal = metal
        worldCached.sulfur = sulfur
        worldCached.stone = stone
        worldCached.fabric = fabric
        worldScanning = false
    end)
end

local function getWorld()
    if Config.WorldESP and os.clock() - lastWorldScan >= 2.5 then
        lastWorldScan = os.clock()
        scanWorldAsync()
    end
    return worldCached.metal, worldCached.sulfur, worldCached.stone, worldCached.fabric
end

-- ================= ESP =================
local fovCircle = nil
if hasDrawing then
    fovCircle = Drawing.new("Circle")
    fovCircle.Thickness = 1.4
    fovCircle.NumSides = 48
    fovCircle.Transparency = 0.7
    fovCircle.Color = Color3.fromRGB(220,25,45)
    fovCircle.Filled = false
    fovCircle.Visible = false
end

local espData, arrowData, worldData = {}, {}, {}

local function clearESPFor(char)
    local d = espData[char]
    if d then for _,o in pairs(d) do safeRemove(o) end espData[char]=nil end
end
local function clearArrows()
    for char,a in pairs(arrowData) do for _,o in pairs(a) do safeRemove(o) end arrowData[char]=nil end
end
local function clearWorldData()
    for obj,d in pairs(worldData) do for _,o in pairs(d) do safeRemove(o) end worldData[obj]=nil end
end

local SKEL_R15 = {
    {"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"LowerTorso","HumanoidRootPart"},
    {"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},
    {"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},
    {"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},
    {"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"},
}
local SKEL_R6 = {
    {"Head","Torso"},{"Torso","HumanoidRootPart"},
    {"Torso","Left Arm"},{"Torso","Right Arm"},
    {"Torso","Left Leg"},{"Torso","Right Leg"},
}

local function createSkel(char)
    local lines = {}
    local skel = char:FindFirstChild("UpperTorso") and SKEL_R15 or SKEL_R6
    for i = 1, #skel do
        local l = Drawing.new("Line")
        l.Thickness = 1.5
        l.Color = Color3.fromRGB(255,50,70)
        l.Transparency = 1
        l.Visible = false
        table.insert(lines, {line=l, parts=skel[i]})
    end
    return lines
end

local function updateESP()
    if not (Config.ESP and hasDrawing) then
        if next(espData) then for char in pairs(espData) do clearESPFor(char) end end
        return
    end
    local seen = {}
    for _,t in ipairs(getTargets()) do
        local char = t.character
        seen[char] = true
        if t.head and t.root then
            local top, o1 = Camera:WorldToViewportPoint(t.head.Position + Vector3.new(0,0.5,0))
            local bot, o2 = Camera:WorldToViewportPoint(t.root.Position - Vector3.new(0,3,0))
            if o1 and o2 then
                local h = math.abs(bot.Y - top.Y)
                local w = h * 0.55
                local x = top.X - w/2
                local y = top.Y
                local d = espData[char]
                if not d then
                    d = {
                        box=Drawing.new("Square"), name=Drawing.new("Text"),
                        dist=Drawing.new("Text"), hpBg=Drawing.new("Square"),
                        hpFill=Drawing.new("Square"), skeleton=createSkel(char),
                        clothes=Drawing.new("Text"), weapon=Drawing.new("Text"),
                    }
                    d.box.Thickness = 1.5
                    d.box.Color = Color3.fromRGB(220,25,45)
                    d.box.Filled = false
                    d.name.Size = 12
                    d.name.Center = true
                    d.name.Outline = true
                    d.name.Color = Color3.new(1,1,1)
                    d.dist.Size = 10
                    d.dist.Center = true
                    d.dist.Outline = true
                    d.dist.Color = Color3.fromRGB(220,220,220)
                    d.hpBg.Color = Color3.fromRGB(20,20,20)
                    d.hpBg.Filled = true
                    d.hpFill.Filled = true
                    d.clothes.Size = 10
                    d.clothes.Center = true
                    d.clothes.Outline = true
                    d.clothes.Color = Color3.fromRGB(180,255,180)
                    d.weapon.Size = 10
                    d.weapon.Center = true
                    d.weapon.Outline = true
                    d.weapon.Color = Color3.fromRGB(255,220,140)
                    espData[char] = d
                end

                d.box.Visible = Config.ShowBox
                if Config.ShowBox then d.box.Size = Vector2.new(w,h); d.box.Position = Vector2.new(x,y) end
                d.name.Visible = Config.ShowName
                if Config.ShowName then d.name.Text = t.name; d.name.Position = Vector2.new(top.X, y-15) end
                d.dist.Visible = Config.ShowDist
                if Config.ShowDist then
                    local dist = (t.root.Position - Camera.CFrame.Position).Magnitude
                    d.dist.Text = string.format("[%d]", math.floor(dist))
                    d.dist.Position = Vector2.new(top.X, y+h+2)
                end
                d.hpBg.Visible = Config.ShowHealth; d.hpFill.Visible = Config.ShowHealth
                if Config.ShowHealth then
                    local hp = math.clamp(t.humanoid.Health/t.humanoid.MaxHealth, 0, 1)
                    d.hpBg.Size = Vector2.new(3,h); d.hpBg.Position = Vector2.new(x-5,y)
                    d.hpFill.Size = Vector2.new(3,h*hp); d.hpFill.Position = Vector2.new(x-5,y+h*(1-hp))
                    d.hpFill.Color = Color3.fromRGB(math.floor(255*(1-hp)), math.floor(255*hp), 60)
                end

                if Config.ShowClothes then
                    local clothes = {}
                    for _, child in ipairs(char:GetChildren()) do
                        if child:IsA("Accessory") then table.insert(clothes, child.Name) end
                    end
                    local txt = #clothes > 0 and table.concat(clothes, ", ") or ""
                    d.clothes.Visible = txt ~= ""
                    d.clothes.Text = txt
                    d.clothes.Position = Vector2.new(top.X, y - 30)
                else
                    d.clothes.Visible = false
                end

                if Config.ShowWeapon then
                    local tool = char:FindFirstChildOfClass("Tool")
                    d.weapon.Visible = tool ~= nil
                    d.weapon.Text = tool and tool.Name or ""
                    d.weapon.Position = Vector2.new(bot.X, bot.Y + 14)
                else
                    d.weapon.Visible = false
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
                        else sk.line.Visible = false end
                    else sk.line.Visible = false end
                end
            else clearESPFor(char) end
        end
    end
    for char in pairs(espData) do if not seen[char] then clearESPFor(char) end end
end

local function updateArrows()
    if not (Config.ESP and Config.ShowArrows and hasDrawing) then
        if next(arrowData) then clearArrows() end
        return
    end
    local vs = Camera.ViewportSize
    local center = vs/2
    local alive = {}
    for _,t in ipairs(getTargets()) do
        local char = t.character
        local root = t.root
        if root then
            alive[char] = true
            local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
            local a = arrowData[char]
            if not a then
                a = {tri=Drawing.new("Triangle")}
                a.tri.Filled = true
                a.tri.Color = Color3.fromRGB(255,45,65)
                arrowData[char] = a
            end
            if not onScreen then
                local dir = Vector2.new(pos.X, pos.Y) - center
                if dir.Magnitude > 0 then dir = dir.Unit else dir = Vector2.new(1,0) end
                local margin = 40
                local maxX = vs.X/2 - margin
                local maxY = vs.Y/2 - margin
                local scX = maxX / math.max(math.abs(dir.X), 0.001)
                local scY = maxY / math.max(math.abs(dir.Y), 0.001)
                local sc = math.min(scX, scY)
                local ap = center + dir*sc
                local perp = Vector2.new(-dir.Y, dir.X)
                a.tri.Visible = true
                a.tri.PointA = ap + dir*14
                a.tri.PointB = ap - dir*2 + perp*9
                a.tri.PointC = ap - dir*2 - perp*9
            else a.tri.Visible = false end
        end
    end
    for char in pairs(arrowData) do
        if not alive[char] then for _,o in pairs(arrowData[char]) do safeRemove(o) end arrowData[char]=nil end
    end
end

local function updateWorldESP()
    if not (Config.WorldESP and hasDrawing) then
        if next(worldData) then clearWorldData() end
        return
    end
    local metal, sulfur, stone, fabric = getWorld()
    local alive = {}
    local function process(list, color, textName)
        for _, obj in ipairs(list) do
            if obj and obj.Parent then
                alive[obj] = true
                local pos, onScreen = Camera:WorldToViewportPoint(obj.Position)
                if onScreen then
                    local d = worldData[obj]
                    if not d then
                        d = {box=Drawing.new("Square"), name=Drawing.new("Text"), dist=Drawing.new("Text")}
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
                        d.dist.Color = Color3.fromRGB(220,220,220)
                        worldData[obj] = d
                    end
                    local sz = 14
                    d.box.Visible = true
                    d.box.Size = Vector2.new(sz, sz)
                    d.box.Position = Vector2.new(pos.X - sz/2, pos.Y - sz/2)
                    d.name.Visible = true
                    d.name.Text = textName
                    d.name.Position = Vector2.new(pos.X, pos.Y - sz/2 - 15)
                    local dist = (obj.Position - Camera.CFrame.Position).Magnitude
                    d.dist.Visible = true
                    d.dist.Text = string.format("[%d]", math.floor(dist))
                    d.dist.Position = Vector2.new(pos.X, pos.Y + sz/2 + 2)
                else
                    local d = worldData[obj]
                    if d then d.box.Visible=false; d.name.Visible=false; d.dist.Visible=false end
                end
            end
        end
    end
    process(metal, Color3.fromRGB(255,170,40), "METAL")
    process(sulfur, Color3.fromRGB(255,255,80), "SULFUR")
    process(stone, Color3.fromRGB(160,160,160), "STONE")
    process(fabric, Color3.fromRGB(220,100,255), "FABRIC")
    for obj,d in pairs(worldData) do
        if not alive[obj] then for _,o in pairs(d) do safeRemove(o) end worldData[obj]=nil end
    end
end

-- ================= OPTIMIZATION =================
local savedOpt = {
    grass = nil, shadows = nil, fogEnd = nil,
    parts = setmetatable({}, {__mode="k"}),
    particles = setmetatable({}, {__mode="k"}),
    effects = setmetatable({}, {__mode="k"}),
}

local function applyGrass(on)
    pcall(function()
        if on then
            if savedOpt.grass == nil then savedOpt.grass = workspace.Terrain.Decoration end
            workspace.Terrain.Decoration = false
        else
            if savedOpt.grass ~= nil then workspace.Terrain.Decoration = savedOpt.grass; savedOpt.grass = nil end
        end
    end)
end

local function applyShadows(on)
    pcall(function()
        if on then
            if savedOpt.shadows == nil then savedOpt.shadows = Lighting.GlobalShadows end
            if savedOpt.fogEnd == nil then savedOpt.fogEnd = Lighting.FogEnd end
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 1e6
        else
            if savedOpt.shadows ~= nil then Lighting.GlobalShadows = savedOpt.shadows; savedOpt.shadows = nil end
            if savedOpt.fogEnd ~= nil then Lighting.FogEnd = savedOpt.fogEnd; savedOpt.fogEnd = nil end
        end
    end)
end

local function applyEffects(on)
    pcall(function()
        if on then
            for _, v in ipairs(Lighting:GetChildren()) do
                if v:IsA("PostEffect") or v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("Clouds") then
                    if savedOpt.effects[v] == nil then savedOpt.effects[v] = v.Enabled end
                    v.Enabled = false
                end
            end
        else
            for obj, was in pairs(savedOpt.effects) do
                pcall(function() if obj.Parent then obj.Enabled = was end end)
            end
            savedOpt.effects = setmetatable({}, {__mode="k"})
        end
    end)
end

local function applyParticles(on)
    task.spawn(function()
        local count = 0
        if on then
            for _, obj in ipairs(workspace:GetDescendants()) do
                count = count + 1
                if count % 500 == 0 then task.wait() end
                if obj:IsA("ParticleEmitter") or obj:IsA("Smoke") or obj:IsA("Fire")
                or obj:IsA("Sparkles") or obj:IsA("Beam") or obj:IsA("Trail") then
                    if savedOpt.particles[obj] == nil then savedOpt.particles[obj] = obj.Enabled end
                    obj.Enabled = false
                end
            end
        else
            for obj, was in pairs(savedOpt.particles) do
                pcall(function() if obj.Parent then obj.Enabled = was end end)
            end
            savedOpt.particles = setmetatable({}, {__mode="k"})
        end
    end)
end

local function isClothOrFabric(obj)
    local n = obj.Name:lower()
    if n:find("fabric") or n:find("cloth") or n:find("cotton") or n:find("thread")
    or n:find("wool") or n:find("linen") or n:find("ткань") then
        return true
    end
    local parent = obj.Parent
    while parent and parent ~= workspace do
        if parent:IsA("Tool") then return true end
        local pn = parent.Name:lower()
        if pn:find("cloth") or pn:find("fabric") then return true end
        parent = parent.Parent
    end
    return false
end

local function isLeafOrBush(obj)
    if not (obj:IsA("BasePart") or obj:IsA("UnionOperation") or obj:IsA("MeshPart")) then return false end
    if isClothOrFabric(obj) then return false end
    local n = obj.Name:lower()
    if n:find("trunk") or n:find("wood") or n:find("branch") or n:find("log") or n:find("bark") then
        return false
    end
    if n:find("leaf") or n:find("leaves") or n:find("foliage")
    or n:find("bush") or n:find("shrub") or n:find("hedge")
    or n:find("plant") or n:find("fern") or n:find("vine")
    or n:find("petal") or n:find("pollen") or n:find("spring")
    or n:find("flower") or n:find("weed") then
        return true
    end
    return false
end

local function applyLeaves(on)
    task.spawn(function()
        local count = 0
        if on then
            pcall(function()
                if savedOpt.grass == nil then savedOpt.grass = workspace.Terrain.Decoration end
                workspace.Terrain.Decoration = false
            end)
            for _, obj in ipairs(workspace:GetDescendants()) do
                count = count + 1
                if count % 500 == 0 then task.wait() end
                if isLeafOrBush(obj) then
                    if savedOpt.parts[obj] == nil then savedOpt.parts[obj] = obj.Transparency end
                    obj.Transparency = 1
                end
                if obj:IsA("ParticleEmitter") then
                    local n = obj.Name:lower()
                    if n:find("leaf") or n:find("leaves") or n:find("petal") or n:find("pollen")
                    or n:find("spring") or n:find("flower") or n:find("foliage") then
                        if savedOpt.particles[obj] == nil then savedOpt.particles[obj] = obj.Enabled end
                        obj.Enabled = false
                    end
                end
            end
        else
            for obj, tr in pairs(savedOpt.parts) do
                pcall(function() if obj.Parent then obj.Transparency = tr end end)
            end
            savedOpt.parts = setmetatable({}, {__mode="k"})
            pcall(function()
                if savedOpt.grass ~= nil then
                    workspace.Terrain.Decoration = savedOpt.grass
                    savedOpt.grass = nil
                end
            end)
            for obj, was in pairs(savedOpt.particles) do
                pcall(function() if obj.Parent then obj.Enabled = was end end)
            end
            savedOpt.particles = setmetatable({}, {__mode="k"})
        end
    end)
end

-- ================= MAIN MENU =================
local MENU_W, MENU_H, MENU_H_COLLAPSED = 480, 340, 54
local Main, MenuBody, collapsed, uiscale, activeSlider = nil, nil, false, nil, nil
local skinButtons = {}

local function updateSkinButtonsText()
    for weapon, btn in pairs(skinButtons) do
        local sel = SelectedSkins[weapon]
        btn.Text = weapon .. ": " .. (sel and sel.Name or "Default")
    end
end

local function buildMenu()
    if Main then Main:Destroy() end
    skinButtons = {}

    Main = Instance.new("Frame")
    Main.Size = UDim2.fromOffset(MENU_W, MENU_H)
    Main.Position = UDim2.new(0.5, -MENU_W/2, 0.5, -MENU_H/2)
    Main.BackgroundColor3 = Color3.fromRGB(10,10,12)
    Main.BackgroundTransparency = Config.MenuTransparency
    Main.Active = true
    Main.ClipsDescendants = false
    Main.Visible = false
    Main.Parent = GUI
    corner(Main, 14)

    uiscale = Instance.new("UIScale", Main)
    uiscale.Scale = Config.MenuSize
    local ms = Instance.new("UIStroke", Main)
    ms.Color = Color3.fromRGB(220,25,45)
    ms.Thickness = 1.6

    local Header = Instance.new("Frame")
    Header.Size = UDim2.new(1,0,0,54)
    Header.BackgroundColor3 = Color3.fromRGB(18,18,22)
    Header.BorderSizePixel = 0
    Header.Parent = Main
    corner(Header, 14)
    local hLine = Instance.new("Frame")
    hLine.Size = UDim2.new(1,0,0,2)
    hLine.Position = UDim2.new(0,0,1,-2)
    hLine.BackgroundColor3 = Color3.fromRGB(220,25,45)
    hLine.BorderSizePixel = 0
    hLine.Parent = Header

    label(Header, "BY MOKEK", UDim2.fromOffset(14,6), UDim2.new(1,-90,0,22), Enum.Font.GothamBold, Color3.new(1,1,1), Enum.TextXAlignment.Left, 17)
    label(Header, "DEGRADE v24.0", UDim2.fromOffset(14,28), UDim2.new(1,-90,0,14), Enum.Font.Gotham, Color3.fromRGB(220,45,65), Enum.TextXAlignment.Left, 10)

    local collapseBtn = Instance.new("TextButton")
    collapseBtn.Size = UDim2.fromOffset(26,26)
    collapseBtn.Position = UDim2.new(1,-64,0,14)
    collapseBtn.BackgroundColor3 = Color3.fromRGB(28,28,34)
    collapseBtn.Text = "-"
    collapseBtn.TextColor3 = Color3.new(1,1,1)
    collapseBtn.Font = Enum.Font.GothamBold
    collapseBtn.TextSize = 16
    collapseBtn.Parent = Header
    corner(collapseBtn, 6)

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(26,26)
    closeBtn.Position = UDim2.new(1,-34,0,14)
    closeBtn.BackgroundColor3 = Color3.fromRGB(220,25,45)
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.new(1,1,1)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 14
    closeBtn.Parent = Header
    corner(closeBtn, 6)

    MenuBody = Instance.new("Frame")
    MenuBody.Size = UDim2.new(1,0,1,-54)
    MenuBody.Position = UDim2.new(0,0,0,54)
    MenuBody.BackgroundTransparency = 1
    MenuBody.Parent = Main

    collapseBtn.Activated:Connect(function()
        collapsed = not collapsed
        MenuBody.Visible = not collapsed
        Main.Size = collapsed and UDim2.fromOffset(MENU_W, MENU_H_COLLAPSED) or UDim2.fromOffset(MENU_W, MENU_H)
        collapseBtn.Text = collapsed and "+" or "-"
    end)
    closeBtn.Activated:Connect(function() Main.Visible=false; MenuBtn.Visible=true end)

    local TabBar = Instance.new("Frame")
    TabBar.Size = UDim2.new(1,-20,0,32)
    TabBar.Position = UDim2.fromOffset(10,60)
    TabBar.BackgroundColor3 = Color3.fromRGB(18,18,22)
    TabBar.Parent = MenuBody
    corner(TabBar, 8)
    local tbl = Instance.new("UIListLayout", TabBar)
    tbl.FillDirection = Enum.FillDirection.Horizontal
    tbl.Padding = UDim.new(0,2)
    tbl.HorizontalAlignment = Enum.HorizontalAlignment.Center
    tbl.VerticalAlignment = Enum.VerticalAlignment.Center

    local pages, tabs = {}, {}
    local function makePage()
        local p = Instance.new("ScrollingFrame")
        p.Size = UDim2.new(1,-20,1,-104)
        p.Position = UDim2.fromOffset(10,96)
        p.BackgroundTransparency = 1
        p.BorderSizePixel = 0
        p.ScrollBarThickness = 2
        p.ScrollBarImageColor3 = Color3.fromRGB(220,25,45)
        p.AutomaticCanvasSize = Enum.AutomaticSize.Y
        p.CanvasSize = UDim2.new(0,0,0,0)
        p.Visible = false
        p.Parent = MenuBody
        local l = Instance.new("UIListLayout", p)
        l.Padding = UDim.new(0,6)
        l.SortOrder = Enum.SortOrder.LayoutOrder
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
            btn.BackgroundColor3 = (tid==id) and Color3.fromRGB(220,25,45) or Color3.fromRGB(26,26,32)
        end
        for pid, page in pairs(pages) do page.Visible = (pid==id) end
    end

    for _, tab in ipairs({
        {id="AIM", txt=L("aimTab")}, {id="ESP", txt=L("espTab")}, {id="WORLD", txt=L("worldTab")},
        {id="WPN", txt=L("wpnTab")}, {id="OPT", txt=L("optTab")}, {id="SET", txt=L("setTab")},
    }) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1/6,-3,1,-6)
        b.BackgroundColor3 = Color3.fromRGB(26,26,32)
        b.Text = tab.txt
        b.TextColor3 = Color3.new(1,1,1)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 10
        b.Parent = TabBar
        corner(b, 6)
        tabs[tab.id] = b
        b.Activated:Connect(function() selectTab(tab.id) end)
    end
    selectTab("AIM")

    local function addToggle(parent, text, key, onChange)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1,-4,0,40)
        row.BackgroundColor3 = Color3.fromRGB(18,18,22)
        row.Parent = parent
        corner(row, 8)
        label(row, text, UDim2.fromOffset(12,0), UDim2.new(1,-70,1,0), Enum.Font.Gotham, Color3.new(1,1,1), Enum.TextXAlignment.Left, 13)
        local track = Instance.new("Frame")
        track.Size = UDim2.fromOffset(38,20)
        track.Position = UDim2.new(1,-50,0.5,-10)
        track.BackgroundColor3 = Color3.fromRGB(38,38,46)
        track.Parent = row
        corner(track, 10)
        local knob = Instance.new("Frame")
        knob.Size = UDim2.fromOffset(16,16)
        knob.Position = UDim2.fromOffset(2,2)
        knob.BackgroundColor3 = Color3.new(1,1,1)
        knob.Parent = track
        corner(knob, 8)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.fromScale(1,1)
        btn.BackgroundTransparency = 1
        btn.Text = ""
        btn.Parent = row
        local function refresh()
            local on = Config[key]
            track.BackgroundColor3 = on and Color3.fromRGB(220,25,45) or Color3.fromRGB(38,38,46)
            knob.Position = on and UDim2.fromOffset(20,2) or UDim2.fromOffset(2,2)
            row.BackgroundColor3 = on and Color3.fromRGB(32,12,18) or Color3.fromRGB(18,18,22)
            if key == "Aimbot" then updateQuickAimBtn() end
            if key == "ShowAimBtn" then AimQuickBtn.Visible = unlocked and Config.ShowAimBtn end
        end
        refresh()
        btn.Activated:Connect(function()
            Config[key] = not Config[key]
            refresh()
            if onChange then onChange(Config[key]) end
        end)
    end

    local function addSlider(parent, text, key, min, max, step, fmt)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1,-4,0,56)
        row.BackgroundColor3 = Color3.fromRGB(18,18,22)
        row.Parent = parent
        corner(row, 8)
        label(row, text, UDim2.fromOffset(12,5), UDim2.new(1,-100,0,18), Enum.Font.Gotham, Color3.new(1,1,1), Enum.TextXAlignment.Left, 13)
        local valLbl = label(row, fmt and fmt(Config[key]) or tostring(Config[key]), UDim2.new(1,-96,0,5), UDim2.fromOffset(84,18), Enum.Font.GothamBold, Color3.fromRGB(230,50,70), Enum.TextXAlignment.Right, 13)
        local bar = Instance.new("Frame")
        bar.Size = UDim2.new(1,-24,0,5)
        bar.Position = UDim2.new(0,12,1,-16)
        bar.BackgroundColor3 = Color3.fromRGB(38,38,46)
        bar.Parent = row
        corner(bar, 3)
        local fill = Instance.new("Frame")
        fill.Size = UDim2.new((Config[key]-min)/(max-min),0,1,0)
        fill.BackgroundColor3 = Color3.fromRGB(220,25,45)
        fill.Parent = bar
        corner(fill, 3)
        local hit = Instance.new("TextButton")
        hit.Size = UDim2.new(1,0,0,28)
        hit.Position = UDim2.new(0,0,0.5,-14)
        hit.BackgroundTransparency = 1
        hit.Text = ""
        hit.Parent = bar
        local function setFromX(x)
            local ratio = math.clamp((x - bar.AbsolutePosition.X)/math.max(bar.AbsoluteSize.X,1), 0, 1)
            local v = min + (max-min)*ratio
            if step>0 then v = math.floor(v/step+0.5)*step end
            Config[key] = v
            fill.Size = UDim2.new(ratio,0,1,0)
            valLbl.Text = fmt and fmt(v) or tostring(v)
            if key=="MenuSize" and uiscale then uiscale.Scale = v end
            if key=="MenuTransparency" and Main then Main.BackgroundTransparency = v end
        end
        hit.InputBegan:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
                activeSlider = setFromX
                setFromX(input.Position.X)
            end
        end)
    end

    local function addButton(parent, text, cb, isRed)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1,-4,0,38)
        b.BackgroundColor3 = isRed and Color3.fromRGB(200,20,40) or Color3.fromRGB(24,24,30)
        b.Text = text
        b.TextColor3 = Color3.new(1,1,1)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 13
        b.Parent = parent
        corner(b, 8)
        local bStroke = Instance.new("UIStroke", b)
        bStroke.Color = isRed and Color3.fromRGB(255,80,90) or Color3.fromRGB(220,25,45)
        bStroke.Thickness = 1
        b.Activated:Connect(function() cb(b) end)
        return b
    end

    -- AIM
    addToggle(pages.AIM, L("aimbot"), "Aimbot")
    addToggle(pages.AIM, L("showAimBtn"), "ShowAimBtn")
    addToggle(pages.AIM, L("lockAim"), "LockAim")
    addToggle(pages.AIM, L("silentAim"), "SilentAim")
    addToggle(pages.AIM, L("wallCheck"), "WallCheck")
    addToggle(pages.AIM, L("teamCheck"), "TeamCheck")
    addToggle(pages.AIM, L("showFOV"), "ShowFOV")
    addSlider(pages.AIM, L("fov"), "FOV", 30, 400, 5)
    addSlider(pages.AIM, L("smooth"), "Smoothness", 0.05, 0.6, 0.01, function(v) return string.format("%.2f",v) end)
    addButton(pages.AIM, L("target")..": "..Config.TargetPart, function(b)
        local opts = {"Head","HumanoidRootPart","UpperTorso","Torso"}
        local i=1
        for j,k in ipairs(opts) do if k==Config.TargetPart then i=j break end end
        i = (i%#opts)+1
        Config.TargetPart = opts[i]
        b.Text = L("target")..": "..Config.TargetPart
    end)
    addButton(pages.AIM, L("undetected").." (CLOSE)", closeScript, true)

    -- ESP
    addToggle(pages.ESP, L("playerESP"), "ESP")
    addToggle(pages.ESP, L("showBox"), "ShowBox")
    addToggle(pages.ESP, L("showName"), "ShowName")
    addToggle(pages.ESP, L("showDist"), "ShowDist")
    addToggle(pages.ESP, L("showHealth"), "ShowHealth")
    addToggle(pages.ESP, L("showSkeleton"), "ShowSkeleton")
    addToggle(pages.ESP, L("showArrows"), "ShowArrows")
    addToggle(pages.ESP, L("showClothes"), "ShowClothes")
    addToggle(pages.ESP, L("showWeapon"), "ShowWeapon")

    -- WORLD
    addToggle(pages.WORLD, L("worldESP"), "WorldESP")
    addToggle(pages.WORLD, L("worldMetal"), "WorldMetal")
    addToggle(pages.WORLD, L("worldSulfur"), "WorldSulfur")
    addToggle(pages.WORLD, L("worldStone"), "WorldStone")
    addToggle(pages.WORLD, L("worldFabric"), "WorldFabric")
    addSlider(pages.WORLD, L("worldMaxDist"), "WorldMaxDist", 50, 1000, 25)

    -- WEAPON
    addToggle(pages.WPN, L("noRecoil"), "NoRecoil")
    addToggle(pages.WPN, L("noSpread"), "NoSpread")
    addToggle(pages.WPN, L("skinChanger"), "SkinChanger", function(on)
        if on then applySkinToCurrentTool() else restoreAllTools() end
    end)
    for _, weapon in ipairs(SkinNames) do
        local btn = addButton(pages.WPN, weapon..": Default", function(b)
            local list = Skins[weapon]
            local cur = SelectedSkins[weapon]
            local nextIndex = 1
            if cur then
                for idx, s in ipairs(list) do
                    if s.Name==cur.Name then nextIndex=(idx%#list)+1 break end
                end
            end
            SelectedSkins[weapon] = list[nextIndex]
            b.Text = weapon..": "..list[nextIndex].Name
            if Config.SkinChanger then applySkinToCurrentTool() end
        end)
        skinButtons[weapon] = btn
    end
    updateSkinButtonsText()

    -- OPT
    addToggle(pages.OPT, L("noGrass"), "NoGrass", applyGrass)
    addToggle(pages.OPT, L("noShadows"), "NoShadows", applyShadows)
    addToggle(pages.OPT, L("noEffects"), "NoEffects", applyEffects)
    addToggle(pages.OPT, L("noParticles"), "NoParticles", applyParticles)
    addToggle(pages.OPT, L("noLeaves"), "NoLeaves", applyLeaves)

    -- SET
    addButton(pages.SET, L("scanCodes"), function()
        BaseCodeWindow.Visible = true
        scanBaseCodes()
    end)
    addButton(pages.SET, L("undetected").." (CLOSE)", closeScript, true)
    addSlider(pages.SET, L("maxDistance"), "MaxDistance", 50, 1000, 25)
    addSlider(pages.SET, L("menuSize"), "MenuSize", 0.6, 1.4, 0.05, function(v) return string.format("%.2f",v) end)
    addSlider(pages.SET, L("menuTransp"), "MenuTransparency", 0, 0.7, 0.05, function(v) return string.format("%.2f",v) end)
    addButton(pages.SET, L("language")..": "..Lang, function()
        Lang = (Lang=="RU") and "EN" or "RU"
        buildMenu()
        Main.Visible = true
        MenuBtn.Visible = false
        refreshKeyLang()
    end)

    Header.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
            if input.Target and input.Target:IsA("TextButton") then return end
            dragTarget = Main
            dragStart = input.Position
            startPos = Main.Position
            dragMoved = false
            dragOnTap = nil
            dragIsTapDrag = false
        end
    end)
end

UIS.InputChanged:Connect(function(input)
    if activeSlider and (input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseMovement) then
        activeSlider(input.Position.X)
    end
end)
UIS.InputEnded:Connect(function(input)
    if activeSlider and (input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1) then
        activeSlider = nil
    end
end)

bindDrag(MenuBtn, true, function()
    if unlocked and Main then Main.Visible=true; MenuBtn.Visible=false end
end)

local function tryUnlock()
    if keyBox.Text == CORRECT_KEY then
        unlocked = true
        KeyFrame:Destroy()
        buildMenu()
        Main.Visible = true
        MenuBtn.Visible = true
        BaseScanBtn.Visible = true
        PlayerCounter.Visible = true
        AimQuickBtn.Visible = Config.ShowAimBtn
        updateQuickAimBtn()
        installHooks()
    else
        keyBox.Text = ""
        keyHint.Text = L("wrong")
        task.delay(2, function() if keyHint and keyHint.Parent then keyHint.Text="" end end)
    end
end
keyBtn.Activated:Connect(tryUnlock)
keyBox.FocusLost:Connect(function(enter) if enter then tryUnlock() end end)

-- ================= MAIN LOOP (оптимизирован) =================
local lastTarget = nil
local frame = 0
local lastSkinCheck = 0
local lastKeepCheck = 0

RunService.RenderStepped:Connect(function()
    if not unlocked then return end
    frame = frame + 1

    if frame % 30 == 0 then
        PlayerCounter.Text = L("playersCount") .. tostring(#Players:GetPlayers())
    end

    -- Проверка "жива ли текущая цель" раз в 3 кадра (не каждый!)
    if Config.Aimbot then
        if frame % 3 == 0 then
            local keep = false
            if lastTarget and lastTarget.part and lastTarget.part.Parent and lastTarget.target.humanoid.Health > 0 then
                local dist = (lastTarget.part.Position - Camera.CFrame.Position).Magnitude
                if dist <= Config.MaxDistance and isVisible(lastTarget.target.character, lastTarget.part) then
                    local pos, onScreen = Camera:WorldToViewportPoint(lastTarget.part.Position)
                    if onScreen then
                        local delta = (Vector2.new(pos.X, pos.Y) - Camera.ViewportSize/2).Magnitude
                        if delta <= Config.FOV then keep = true end
                    end
                end
            end
            if not keep then lastTarget = getAimTarget() end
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

    -- Silent Aim: обновляем цель раз в 3 кадра (общий кэш с Aimbot)
    if Config.SilentAim then
        if frame % 3 == 0 then
            local st = lastTarget or getAimTarget()
            if st then
                silentTargetPos = st.part.Position
                lastAimTarget = st
            else
                silentTargetPos = nil
                lastAimTarget = nil
            end
        end
    else
        silentTargetPos = nil
        lastAimTarget = nil
    end

    if fovCircle then
        fovCircle.Visible = Config.Aimbot and Config.ShowFOV
        if fovCircle.Visible then
            fovCircle.Position = Camera.ViewportSize/2
            fovCircle.Radius = Config.FOV
        end
    end

    -- ESP раз в 3 кадра
    if frame % 3 == 0 then
        if Config.ESP then updateESP(); updateArrows()
        else
            if next(espData) then for char in pairs(espData) do clearESPFor(char) end end
            if next(arrowData) then clearArrows() end
        end
        updateWorldESP()
    end

    -- Скинченджер раз в 2 секунды
    if Config.SkinChanger and os.clock() - lastSkinCheck > 2 then
        lastSkinCheck = os.clock()
        applySkinToCurrentTool()
    end
end)

print("[by mokek] DEGRADE v24.0 OPTIMIZED loaded")
