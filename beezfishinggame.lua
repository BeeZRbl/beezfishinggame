-- BEEZ FISHING - LOCAL SCRIPT
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ===== DATA =====
local FISH = {
    {name="Cá Vàng",     emoji="🐠", rarity="Common",    price=10,   time=2, color=Color3.fromRGB(255,180,0)},
    {name="Cá Chép",     emoji="🐟", rarity="Common",    price=15,   time=2, color=Color3.fromRGB(180,140,80)},
    {name="Cá Trê",      emoji="🐡", rarity="Common",    price=20,   time=3, color=Color3.fromRGB(100,80,60)},
    {name="Cá Rô",       emoji="🐟", rarity="Common",    price=25,   time=3, color=Color3.fromRGB(80,120,80)},
    {name="Cá Lóc",      emoji="🐠", rarity="Uncommon",  price=40,   time=4, color=Color3.fromRGB(60,100,140)},
    {name="Cá Basa",     emoji="🐡", rarity="Uncommon",  price=55,   time=4, color=Color3.fromRGB(180,160,120)},
    {name="Cá Trắm",     emoji="🐟", rarity="Uncommon",  price=70,   time=5, color=Color3.fromRGB(100,160,100)},
    {name="Cá Mú",       emoji="🐠", rarity="Rare",      price=120,  time=5, color=Color3.fromRGB(200,80,80)},
    {name="Cá Ngừ",      emoji="🐟", rarity="Rare",      price=160,  time=6, color=Color3.fromRGB(60,80,160)},
    {name="Cá Kiếm",     emoji="🗡️",  rarity="Rare",      price=200,  time=6, color=Color3.fromRGB(120,180,200)},
    {name="Cá Mập",      emoji="🦈", rarity="Epic",      price=350,  time=8, color=Color3.fromRGB(80,100,140)},
    {name="Cá Voi",      emoji="🐋", rarity="Epic",      price=500,  time=9, color=Color3.fromRGB(60,120,180)},
    {name="Bạch Tuộc",   emoji="🐙", rarity="Epic",      price=600,  time=9, color=Color3.fromRGB(160,60,160)},
    {name="Rồng Biển",   emoji="🐲", rarity="Legendary", price=1200, time=12, color=Color3.fromRGB(255,215,0)},
    {name="Cá Thần",     emoji="✨", rarity="Legendary", price=2000, time=15, color=Color3.fromRGB(255,100,200)},
}

local RODS = {
    {name="Cần Tre",     price=0,    bonus=0,   emoji="🎋"},
    {name="Cần Gỗ",      price=100,  bonus=0.1, emoji="🪵"},
    {name="Cần Sắt",     price=300,  bonus=0.2, emoji="⚙️"},
    {name="Cần Vàng",    price=800,  bonus=0.35,emoji="✨"},
    {name="Cần Kim Cương",price=2000, bonus=0.5, emoji="💎"},
}

local BAITS = {
    {name="Mồi Giun",    price=5,   bonus=0,    emoji="🪱"},
    {name="Mồi Tôm",     price=20,  bonus=0.1,  emoji="🦐"},
    {name="Mồi Mực",     price=50,  bonus=0.25, emoji="🦑"},
    {name="Mồi Vàng",    price=150, bonus=0.5,  emoji="🌟"},
}

local BOATS = {
    {name="Thuyền Gỗ",   price=0,    speed=1,   emoji="🚣"},
    {name="Thuyền Máy",  price=500,  speed=1.5, emoji="⛵"},
    {name="Du Thuyền",   price=2000, speed=2,   emoji="🛥️"},
    {name="Tàu Ngầm",    price=5000, speed=2.5, emoji="🚢"},
}

local MAPS = {
    {
        name="Ao Làng",
        desc="Yên bình, nhiều cá thường",
        bgTop=Color3.fromRGB(135,206,235),
        bgBot=Color3.fromRGB(30,120,60),
        waterCol=Color3.fromRGB(30,100,180),
        fishPool={1,2,3,4,5,6},
        unlockPrice=0,
        emoji="🌾"
    },
    {
        name="Sông Lớn",
        desc="Dòng chảy mạnh, cá hiếm hơn",
        bgTop=Color3.fromRGB(100,160,200),
        bgBot=Color3.fromRGB(40,100,40),
        waterCol=Color3.fromRGB(20,80,160),
        fishPool={3,4,5,6,7,8,9},
        unlockPrice=500,
        emoji="🏞️"
    },
    {
        name="Biển Khơi",
        desc="Sóng lớn, cá quý và nguy hiểm",
        bgTop=Color3.fromRGB(20,80,160),
        bgBot=Color3.fromRGB(10,50,120),
        waterCol=Color3.fromRGB(10,60,140),
        fishPool={7,8,9,10,11,12,13},
        unlockPrice=1500,
        emoji="🌊"
    },
    {
        name="Vùng Huyền Bí",
        desc="Nơi cá thần xuất hiện",
        bgTop=Color3.fromRGB(40,0,80),
        bgBot=Color3.fromRGB(20,0,40),
        waterCol=Color3.fromRGB(60,0,120),
        fishPool={10,11,12,13,14,15},
        unlockPrice=5000,
        emoji="🔮"
    },
}

-- ===== STATE =====
local money = 200
local currentRod = 1
local currentBait = 1
local currentBoat = 1
local currentMap = 1
local ownedRods = {[1]=true}
local ownedBaits = {[1]=true}
local ownedBoats = {[1]=true}
local unlockedMaps = {[1]=true}
local fishBag = {}
local fishing = false
local fishProgress = 0
local fishTimer = 0
local charX, charY = 200, 280
local charDir = 1
local walkFrame = 0
local keys = {}

-- ===== GUI =====
local sg = Instance.new("ScreenGui", playerGui)
sg.Name = "BeeZFishing"
sg.ResetOnSpawn = false
sg.DisplayOrder = 100
sg.IgnoreGuiInset = true

-- Main window
local win = Instance.new("Frame", sg)
win.Size = UDim2.new(0, 700, 0, 500)
win.Position = UDim2.new(0.5, -350, 0.5, -250)
win.BackgroundColor3 = Color3.fromRGB(0,0,0)
win.BackgroundTransparency = 0.25
win.BorderSizePixel = 0
win.Active = true
win.Draggable = true
Instance.new("UICorner", win).CornerRadius = UDim.new(0,16)

local winStr = Instance.new("UIStroke", win)
winStr.Color = Color3.fromRGB(255,215,0)
winStr.Thickness = 2
local winGrad = Instance.new("UIGradient", winStr)
winGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255,215,0)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,255,200)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255,215,0)),
})
task.spawn(function()
    local r=0
    while sg.Parent do r=(r+1)%360 winGrad.Rotation=r task.wait(0.02) end
end)

-- Title bar
local titleBar = Instance.new("Frame", win)
titleBar.Size = UDim2.new(1,0,0,44)
titleBar.BackgroundColor3 = Color3.fromRGB(255,215,0)
titleBar.BackgroundTransparency = 0.85
titleBar.BorderSizePixel = 0
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0,16)

local titleLbl = Instance.new("TextLabel", titleBar)
titleLbl.Size = UDim2.new(0.4,0,1,0)
titleLbl.Position = UDim2.new(0.02,0,0,0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "🎣 BeeZ Fishing"
titleLbl.TextColor3 = Color3.fromRGB(255,215,0)
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 18
titleLbl.TextXAlignment = Enum.TextXAlignment.Left

local moneyLbl = Instance.new("TextLabel", titleBar)
moneyLbl.Size = UDim2.new(0.25,0,1,0)
moneyLbl.Position = UDim2.new(0.42,0,0,0)
moneyLbl.BackgroundTransparency = 1
moneyLbl.Text = "💰 200"
moneyLbl.TextColor3 = Color3.fromRGB(255,215,0)
moneyLbl.Font = Enum.Font.GothamBold
moneyLbl.TextSize = 15

-- Tab buttons
local tabNames = {"🗺 Map","🎮 Game","🏪 Shop","🎒 Túi","🐟 Bán"}
local tabBtns = {}
local tabPages = {}

local tabBar = Instance.new("Frame", win)
tabBar.Size = UDim2.new(1,-8,0,34)
tabBar.Position = UDim2.new(0,4,0,46)
tabBar.BackgroundTransparency = 1

local pageHolder = Instance.new("Frame", win)
pageHolder.Size = UDim2.new(1,0,1,-82)
pageHolder.Position = UDim2.new(0,0,0,82)
pageHolder.BackgroundTransparency = 1
pageHolder.ClipsDescendants = true

for i,name in ipairs(tabNames) do
    local bw = (700-8)/5
    local btn = Instance.new("TextButton", tabBar)
    btn.Size = UDim2.new(0,bw-4,0,30)
    btn.Position = UDim2.new(0,(i-1)*bw,0,2)
    btn.BackgroundColor3 = Color3.fromRGB(20,20,20)
    btn.BackgroundTransparency = 0.5
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(160,160,160)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.BorderSizePixel = 0
    Instance.new("UICorner",btn).CornerRadius = UDim.new(0,6)

    local page = Instance.new("Frame", pageHolder)
    page.Size = UDim2.new(1,0,1,0)
    page.BackgroundTransparency = 1
    page.Visible = false

    tabBtns[i] = btn
    tabPages[i] = page
end

local function switchTab(idx)
    for i,p in ipairs(tabPages) do
        p.Visible = i==idx
        tabBtns[i].TextColor3 = i==idx and Color3.fromRGB(255,215,0) or Color3.fromRGB(160,160,160)
        tabBtns[i].BackgroundTransparency = i==idx and 0.1 or 0.5
    end
end
for i,b in ipairs(tabBtns) do b.MouseButton1Click:Connect(function() switchTab(i) end) end

local function updateMoney()
    moneyLbl.Text = "💰 "..money
end

-- ===================================
-- PAGE 1: MAP
-- ===================================
local p1 = tabPages[1]

local mapTitle = Instance.new("TextLabel", p1)
mapTitle.Size = UDim2.new(1,0,0,28)
mapTitle.BackgroundTransparency = 1
mapTitle.Text = "🗺  Chọn Map Câu Cá"
mapTitle.TextColor3 = Color3.fromRGB(255,215,0)
mapTitle.Font = Enum.Font.GothamBold
mapTitle.TextSize = 16

local mapGrid = Instance.new("Frame", p1)
mapGrid.Size = UDim2.new(1,-20,1,-36)
mapGrid.Position = UDim2.new(0,10,0,34)
mapGrid.BackgroundTransparency = 1

local mapCards = {}

local function drawMapCard(idx)
    local m = MAPS[idx]
    local col = idx <= 2 and 0 or 1
    local row = (idx-1) % 2
    local cw = (mapGrid.AbsoluteSize.X > 0) and (mapGrid.AbsoluteSize.X/2 - 8) or 330
    local ch = 180

    local card = Instance.new("Frame", mapGrid)
    card.Size = UDim2.new(0.5,-6,0,ch)
    card.Position = UDim2.new(col==0 and 0 or 0.5, col==0 and 0 or 6, 0, row*(ch+8))
    card.BackgroundColor3 = Color3.fromRGB(10,10,20)
    card.BackgroundTransparency = 0.2
    card.BorderSizePixel = 0
    Instance.new("UICorner",card).CornerRadius = UDim.new(0,12)
    local cStr = Instance.new("UIStroke",card)
    cStr.Color = currentMap==idx and Color3.fromRGB(255,215,0) or Color3.fromRGB(60,60,80)
    cStr.Thickness = currentMap==idx and 2 or 1

    -- Sky
    local sky = Instance.new("Frame", card)
    sky.Size = UDim2.new(1,0,0.45,0)
    sky.BackgroundColor3 = m.bgTop
    sky.BorderSizePixel = 0
    Instance.new("UICorner",sky).CornerRadius = UDim.new(0,12)

    -- Stars for mystery map
    if idx == 4 then
        for s=1,8 do
            local star = Instance.new("TextLabel",sky)
            star.Size = UDim2.new(0,10,0,10)
            star.Position = UDim2.new(math.random()*0.9, 0, math.random()*0.8, 0)
            star.BackgroundTransparency = 1
            star.Text = "★"
            star.TextColor3 = Color3.fromRGB(255,255,200)
            star.TextSize = math.random(6,10)
            star.Font = Enum.Font.GothamBold
        end
    end

    -- Sun/Moon
    local sunMoon = Instance.new("Frame", sky)
    sunMoon.Size = UDim2.new(0,30,0,30)
    sunMoon.Position = UDim2.new(0.75,0,0.1,0)
    sunMoon.BackgroundColor3 = idx==4 and Color3.fromRGB(200,200,255) or Color3.fromRGB(255,240,100)
    sunMoon.BorderSizePixel = 0
    Instance.new("UICorner",sunMoon).CornerRadius = UDim.new(1,0)

    -- Clouds
    for c=1,2 do
        local cloud = Instance.new("Frame", sky)
        cloud.Size = UDim2.new(0, 40+c*10, 0, 18)
        cloud.Position = UDim2.new(c==1 and 0.1 or 0.45, 0, 0.3, 0)
        cloud.BackgroundColor3 = idx==4 and Color3.fromRGB(80,40,120) or Color3.fromRGB(255,255,255)
        cloud.BackgroundTransparency = idx==4 and 0.3 or 0.2
        cloud.BorderSizePixel = 0
        Instance.new("UICorner",cloud).CornerRadius = UDim.new(1,0)
    end

    -- Ground
    local ground = Instance.new("Frame", card)
    ground.Size = UDim2.new(1,0,0,20)
    ground.Position = UDim2.new(0,0,0.45,0)
    ground.BackgroundColor3 = m.bgBot
    ground.BorderSizePixel = 0

    -- Water
    local water = Instance.new("Frame", card)
    water.Size = UDim2.new(1,0,0.35,0)
    water.Position = UDim2.new(0,0,0.55,0)
    water.BackgroundColor3 = m.waterCol
    water.BorderSizePixel = 0

    -- Wave lines
    for w=1,3 do
        local wave = Instance.new("Frame", water)
        wave.Size = UDim2.new(0.6,0,0,2)
        wave.Position = UDim2.new(0.1+(w-1)*0.1, 0, 0.2+(w-1)*0.25, 0)
        wave.BackgroundColor3 = Color3.fromRGB(255,255,255)
        wave.BackgroundTransparency = 0.7
        wave.BorderSizePixel = 0
        Instance.new("UICorner",wave).CornerRadius = UDim.new(1,0)
    end

    -- Fish in water
    local fishEmoji = Instance.new("TextLabel", water)
    fishEmoji.Size = UDim2.new(1,0,1,0)
    fishEmoji.BackgroundTransparency = 1
    fishEmoji.Text = "🐟"
    fishEmoji.TextSize = 20
    fishEmoji.Font = Enum.Font.GothamBold

    -- Bottom info
    local infoFrame = Instance.new("Frame", card)
    infoFrame.Size = UDim2.new(1,0,0,42)
    infoFrame.Position = UDim2.new(0,0,1,-42)
    infoFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
    infoFrame.BackgroundTransparency = 0.5
    infoFrame.BorderSizePixel = 0
    Instance.new("UICorner",infoFrame).CornerRadius = UDim.new(0,12)

    local mName = Instance.new("TextLabel", infoFrame)
    mName.Size = UDim2.new(0.6,0,0.5,0)
    mName.Position = UDim2.new(0,8,0,2)
    mName.BackgroundTransparency = 1
    mName.Text = m.emoji.." "..m.name
    mName.TextColor3 = Color3.fromRGB(255,215,0)
    mName.Font = Enum.Font.GothamBold
    mName.TextSize = 13
    mName.TextXAlignment = Enum.TextXAlignment.Left

    local mDesc = Instance.new("TextLabel", infoFrame)
    mDesc.Size = UDim2.new(0.6,0,0.5,0)
    mDesc.Position = UDim2.new(0,8,0.5,0)
    mDesc.BackgroundTransparency = 1
    mDesc.Text = m.desc
    mDesc.TextColor3 = Color3.fromRGB(160,160,160)
    mDesc.Font = Enum.Font.Gotham
    mDesc.TextSize = 10
    mDesc.TextXAlignment = Enum.TextXAlignment.Left

    local selectBtn = Instance.new("TextButton", infoFrame)
    selectBtn.Size = UDim2.new(0.35,0,0.8,0)
    selectBtn.Position = UDim2.new(0.63,0,0.1,0)
    selectBtn.BorderSizePixel = 0
    selectBtn.Font = Enum.Font.GothamBold
    selectBtn.TextSize = 11

    if unlockedMaps[idx] then
        selectBtn.BackgroundColor3 = currentMap==idx and Color3.fromRGB(50,200,50) or Color3.fromRGB(255,215,0)
        selectBtn.Text = currentMap==idx and "✅ Đang dùng" or "Chọn"
        selectBtn.TextColor3 = Color3.fromRGB(0,0,0)
    else
        selectBtn.BackgroundColor3 = Color3.fromRGB(40,40,40)
        selectBtn.Text = "🔒 "..m.unlockPrice.."💰"
        selectBtn.TextColor3 = Color3.fromRGB(180,180,180)
    end
    Instance.new("UICorner",selectBtn).CornerRadius = UDim.new(0,6)

    selectBtn.MouseButton1Click:Connect(function()
        if unlockedMaps[idx] then
            currentMap = idx
            for i,c in ipairs(mapCards) do
                if c and c.Parent then c:Destroy() end
            end
            mapCards = {}
            for i=1,4 do drawMapCard(i) end
            switchTab(2)
        else
            if money >= m.unlockPrice then
                money -= m.unlockPrice
                updateMoney()
                unlockedMaps[idx] = true
                currentMap = idx
                for i,c in ipairs(mapCards) do
                    if c and c.Parent then c:Destroy() end
                end
                mapCards = {}
                for i=1,4 do drawMapCard(i) end
            end
        end
    end)

    table.insert(mapCards, card)
end

for i=1,4 do drawMapCard(i) end

-- ===================================
-- PAGE 2: GAME
-- ===================================
local p2 = tabPages[2]
p2.ClipsDescendants = true

-- Game canvas
local gameCanvas = Instance.new("Frame", p2)
gameCanvas.Size = UDim2.new(1,0,1,0)
gameCanvas.BackgroundColor3 = Color3.fromRGB(135,206,235)
gameCanvas.BorderSizePixel = 0
gameCanvas.ClipsDescendants = true

-- Sky layer
local skyLayer = Instance.new("Frame", gameCanvas)
skyLayer.Size = UDim2.new(1,0,0.45,0)
skyLayer.BackgroundColor3 = Color3.fromRGB(135,206,235)
skyLayer.BorderSizePixel = 0

-- Sun
local sun = Instance.new("Frame", skyLayer)
sun.Size = UDim2.new(0,50,0,50)
sun.Position = UDim2.new(0.8,0,0.05,0)
sun.BackgroundColor3 = Color3.fromRGB(255,240,80)
sun.BorderSizePixel = 0
Instance.new("UICorner",sun).CornerRadius = UDim.new(1,0)

-- Clouds
local clouds = {}
for c=1,3 do
    local cloud = Instance.new("Frame", skyLayer)
    cloud.Size = UDim2.new(0,80+c*20,0,28)
    cloud.Position = UDim2.new(c*0.2,0,0.2+c*0.1,0)
    cloud.BackgroundColor3 = Color3.fromRGB(255,255,255)
    cloud.BackgroundTransparency = 0.2
    cloud.BorderSizePixel = 0
    Instance.new("UICorner",cloud).CornerRadius = UDim.new(1,0)
    table.insert(clouds, {frame=cloud, speed=c*0.15, startX=c*0.2})
end

-- Ground
local ground = Instance.new("Frame", gameCanvas)
ground.Size = UDim2.new(1,0,0,30)
ground.Position = UDim2.new(0,0,0.45,0)
ground.BackgroundColor3 = Color3.fromRGB(40,120,40)
ground.BorderSizePixel = 0

-- Trees
for t=1,5 do
    local trunk = Instance.new("Frame", ground)
    trunk.Size = UDim2.new(0,8,0,25)
    trunk.Position = UDim2.new(t*0.18,0,0,-20)
    trunk.BackgroundColor3 = Color3.fromRGB(100,60,20)
    trunk.BorderSizePixel = 0
    local leaves = Instance.new("Frame", trunk)
    leaves.Size = UDim2.new(0,30,0,30)
    leaves.Position = UDim2.new(0.5,-15,0,-28)
    leaves.BackgroundColor3 = Color3.fromRGB(30,140,30)
    leaves.BorderSizePixel = 0
    Instance.new("UICorner",leaves).CornerRadius = UDim.new(1,0)
end

-- Water
local water = Instance.new("Frame", gameCanvas)
water.Size = UDim2.new(1,0,0.42,0)
water.Position = UDim2.new(0,0,0.5,0)
water.BackgroundColor3 = Color3.fromRGB(30,100,180)
water.BorderSizePixel = 0

-- Water shine
for w=1,4 do
    local shine = Instance.new("Frame", water)
    shine.Size = UDim2.new(0,60+w*10,0,3)
    shine.Position = UDim2.new(w*0.18,0,0.1+w*0.12,0)
    shine.BackgroundColor3 = Color3.fromRGB(180,220,255)
    shine.BackgroundTransparency = 0.5
    shine.BorderSizePixel = 0
    Instance.new("UICorner",shine).CornerRadius = UDim.new(1,0)
end

-- Dock
local dock = Instance.new("Frame", gameCanvas)
dock.Size = UDim2.new(0,80,0,12)
dock.Position = UDim2.new(0.25,0,0.5,-6)
dock.BackgroundColor3 = Color3.fromRGB(120,80,30)
dock.BorderSizePixel = 0
Instance.new("UICorner",dock).CornerRadius = UDim.new(0,3)

-- Character (drawn with frames)
local charFrame = Instance.new("Frame", gameCanvas)
charFrame.Size = UDim2.new(0,24,0,40)
charFrame.BackgroundTransparency = 1
charFrame.BorderSizePixel = 0
charFrame.ZIndex = 8

-- Head
local charHead = Instance.new("Frame", charFrame)
charHead.Size = UDim2.new(0,16,0,16)
charHead.Position = UDim2.new(0,4,0,0)
charHead.BackgroundColor3 = Color3.fromRGB(255,200,140)
charHead.BorderSizePixel = 0
charHead.ZIndex = 8
Instance.new("UICorner",charHead).CornerRadius = UDim.new(0,4)

-- Hat
local charHat = Instance.new("Frame", charFrame)
charHat.Size = UDim2.new(0,20,0,8)
charHat.Position = UDim2.new(0,2,0,-6)
charHat.BackgroundColor3 = Color3.fromRGB(255,215,0)
charHat.BorderSizePixel = 0
charHat.ZIndex = 9
Instance.new("UICorner",charHat).CornerRadius = UDim.new(0,4)

-- Eyes
local eyeL = Instance.new("Frame", charHead)
eyeL.Size = UDim2.new(0,3,0,3)
eyeL.Position = UDim2.new(0,3,0,5)
eyeL.BackgroundColor3 = Color3.fromRGB(30,30,30)
eyeL.BorderSizePixel = 0
Instance.new("UICorner",eyeL).CornerRadius = UDim.new(1,0)

local eyeR = Instance.new("Frame", charHead)
eyeR.Size = UDim2.new(0,3,0,3)
eyeR.Position = UDim2.new(0,10,0,5)
eyeR.BackgroundColor3 = Color3.fromRGB(30,30,30)
eyeR.BorderSizePixel = 0
Instance.new("UICorner",eyeR).CornerRadius = UDim.new(1,0)

-- Body
local charBody = Instance.new("Frame", charFrame)
charBody.Size = UDim2.new(0,18,0,16)
charBody.Position = UDim2.new(0,3,0,16)
charBody.BackgroundColor3 = Color3.fromRGB(60,120,200)
charBody.BorderSizePixel = 0
charBody.ZIndex = 8
Instance.new("UICorner",charBody).CornerRadius = UDim.new(0,3)

-- Legs
local legL = Instance.new("Frame", charFrame)
legL.Size = UDim2.new(0,7,0,10)
legL.Position = UDim2.new(0,3,0,32)
legL.BackgroundColor3 = Color3.fromRGB(40,40,120)
legL.BorderSizePixel = 0
legL.ZIndex = 8
Instance.new("UICorner",legL).CornerRadius = UDim.new(0,2)

local legR = Instance.new("Frame", charFrame)
legR.Size = UDim2.new(0,7,0,10)
legR.Position = UDim2.new(0,14,0,32)
legR.BackgroundColor3 = Color3.fromRGB(40,40,120)
legR.BorderSizePixel = 0
legR.ZIndex = 8
Instance.new("UICorner",legR).CornerRadius = UDim.new(0,2)

-- Fishing rod visual
local rodVisual = Instance.new("Frame", charFrame)
rodVisual.Size = UDim2.new(0,3,0,30)
rodVisual.Position = UDim2.new(0,20,0,-10)
rodVisual.BackgroundColor3 = Color3.fromRGB(139,90,43)
rodVisual.BorderSizePixel = 0
rodVisual.ZIndex = 7
Instance.new("UICorner",rodVisual).CornerRadius = UDim.new(0,1)

local rodLine = Instance.new("Frame", gameCanvas)
rodLine.Size = UDim2.new(0,2,0,0)
rodLine.BackgroundColor3 = Color3.fromRGB(200,200,200)
rodLine.BorderSizePixel = 0
rodLine.ZIndex = 6
rodLine.Visible = false

local hookFrame = Instance.new("Frame", gameCanvas)
hookFrame.Size = UDim2.new(0,10,0,10)
hookFrame.BackgroundColor3 = Color3.fromRGB(200,200,200)
hookFrame.BorderSizePixel = 0
hookFrame.ZIndex = 6
hookFrame.Visible = false
Instance.new("UICorner",hookFrame).CornerRadius = UDim.new(1,0)

-- Fish caught popup
local catchPopup = Instance.new("Frame", gameCanvas)
catchPopup.Size = UDim2.new(0,200,0,80)
catchPopup.Position = UDim2.new(0.5,-100,0.2,0)
catchPopup.BackgroundColor3 = Color3.fromRGB(0,0,0)
catchPopup.BackgroundTransparency = 0.2
catchPopup.BorderSizePixel = 0
catchPopup.Visible = false
catchPopup.ZIndex = 20
Instance.new("UICorner",catchPopup).CornerRadius = UDim.new(0,12)
Instance.new("UIStroke",catchPopup).Color = Color3.fromRGB(255,215,0)

local catchTitle = Instance.new("TextLabel", catchPopup)
catchTitle.Size = UDim2.new(1,0,0.5,0)
catchTitle.BackgroundTransparency = 1
catchTitle.Text = "🎣 Câu được!"
catchTitle.TextColor3 = Color3.fromRGB(255,215,0)
catchTitle.Font = Enum.Font.GothamBold
catchTitle.TextSize = 16
catchTitle.ZIndex = 21

local catchDesc = Instance.new("TextLabel", catchPopup)
catchDesc.Size = UDim2.new(1,0,0.5,0)
catchDesc.Position = UDim2.new(0,0,0.5,0)
catchDesc.BackgroundTransparency = 1
catchDesc.Text = ""
catchDesc.TextColor3 = Color3.fromRGB(220,220,220)
catchDesc.Font = Enum.Font.Gotham
catchDesc.TextSize = 13
catchDesc.ZIndex = 21

-- Progress bar for fishing
local fishBarBg = Instance.new("Frame", gameCanvas)
fishBarBg.Size = UDim2.new(0,200,0,12)
fishBarBg.Position = UDim2.new(0.5,-100,0,6)
fishBarBg.BackgroundColor3 = Color3.fromRGB(30,30,30)
fishBarBg.BorderSizePixel = 0
fishBarBg.ZIndex = 10
fishBarBg.Visible = false
Instance.new("UICorner",fishBarBg).CornerRadius = UDim.new(1,0)

local fishBarFill = Instance.new("Frame", fishBarBg)
fishBarFill.Size = UDim2.new(0,0,1,0)
fishBarFill.BackgroundColor3 = Color3.fromRGB(255,215,0)
fishBarFill.BorderSizePixel = 0
fishBarFill.ZIndex = 11
Instance.new("UICorner",fishBarFill).CornerRadius = UDim.new(1,0)

local fishBarLbl = Instance.new("TextLabel", fishBarBg)
fishBarLbl.Size = UDim2.new(1,0,0,18)
fishBarLbl.Position = UDim2.new(0,0,1,2)
fishBarLbl.BackgroundTransparency = 1
fishBarLbl.Text = "🎣 Đang câu..."
fishBarLbl.TextColor3 = Color3.fromRGB(255,215,0)
fishBarLbl.Font = Enum.Font.GothamBold
fishBarLbl.TextSize = 11
fishBarLbl.ZIndex = 12

-- Fish in water decorations
local waterFish = {}
for f=1,5 do
    local wf = Instance.new("TextLabel", water)
    wf.Size = UDim2.new(0,20,0,20)
    wf.Position = UDim2.new(math.random()*0.8, 0, math.random()*0.6, 0)
    wf.BackgroundTransparency = 1
    wf.Text = "🐟"
    wf.TextSize = 14
    wf.Font = Enum.Font.GothamBold
    wf.ZIndex = 5
    table.insert(waterFish, {lbl=wf, speed=0.3+math.random()*0.4, dir=1})
end

-- Info HUD
local hud = Instance.new("Frame", p2)
hud.Size = UDim2.new(0,160,0,90)
hud.Position = UDim2.new(0,6,0,6)
hud.BackgroundColor3 = Color3.fromRGB(0,0,0)
hud.BackgroundTransparency = 0.4
hud.BorderSizePixel = 0
hud.ZIndex = 15
Instance.new("UICorner",hud).CornerRadius = UDim.new(0,8)
Instance.new("UIStroke",hud).Color = Color3.fromRGB(255,215,0)

local hudRod = Instance.new("TextLabel", hud)
hudRod.Size = UDim2.new(1,0,0,22)
hudRod.Position = UDim2.new(0,0,0,4)
hudRod.BackgroundTransparency = 1
hudRod.TextColor3 = Color3.fromRGB(255,215,0)
hudRod.Font = Enum.Font.GothamBold
hudRod.TextSize = 11
hudRod.ZIndex = 16

local hudBait = Instance.new("TextLabel", hud)
hudBait.Size = UDim2.new(1,0,0,22)
hudBait.Position = UDim2.new(0,0,0,26)
hudBait.BackgroundTransparency = 1
hudBait.TextColor3 = Color3.fromRGB(200,200,200)
hudBait.Font = Enum.Font.Gotham
hudBait.TextSize = 11
hudBait.ZIndex = 16

local hudMap = Instance.new("TextLabel", hud)
hudMap.Size = UDim2.new(1,0,0,22)
hudMap.Position = UDim2.new(0,0,0,48)
hudMap.BackgroundTransparency = 1
hudMap.TextColor3 = Color3.fromRGB(200,200,200)
hudMap.Font = Enum.Font.Gotham
hudMap.TextSize = 11
hudMap.ZIndex = 16

local hudFish = Instance.new("TextLabel", hud)
hudFish.Size = UDim2.new(1,0,0,20)
hudFish.Position = UDim2.new(0,0,0,68)
hudFish.BackgroundTransparency = 1
hudFish.TextColor3 = Color3.fromRGB(150,220,255)
hudFish.Font = Enum.Font.Gotham
hudFish.TextSize = 11
hudFish.ZIndex = 16

-- Cast button
local castBtn = Instance.new("TextButton", p2)
castBtn.Size = UDim2.new(0,120,0,36)
castBtn.Position = UDim2.new(1,-130,1,-44)
castBtn.BackgroundColor3 = Color3.fromRGB(255,215,0)
castBtn.Text = "🎣 Thả Cần"
castBtn.TextColor3 = Color3.fromRGB(0,0,0)
castBtn.Font = Enum.Font.GothamBold
castBtn.TextSize = 14
castBtn.BorderSizePixel = 0
castBtn.ZIndex = 15
Instance.new("UICorner",castBtn).CornerRadius = UDim.new(0,8)

local function updateHUD()
    hudRod.Text = "  🎣 "..RODS[currentRod].name
    hudBait.Text = "  "..BAITS[currentBait].emoji.." "..BAITS[currentBait].name
    hudMap.Text = "  "..MAPS[currentMap].emoji.." "..MAPS[currentMap].name
    hudFish.Text = "  🐟 Túi: "..#fishBag.." cá"
end

local function updateMapVisuals()
    local m = MAPS[currentMap]
    skyLayer.BackgroundColor3 = m.bgTop
    gameCanvas.BackgroundColor3 = m.bgTop
    ground.BackgroundColor3 = m.bgBot
    water.BackgroundColor3 = m.waterCol
    sun.BackgroundColor3 = currentMap==4 and Color3.fromRGB(200,200,255) or Color3.fromRGB(255,240,80)
end

local function doFishing()
    if fishing then return end
    fishing = true
    fishProgress = 0
    local rod = RODS[currentRod]
    local bait = BAITS[currentBait]
    local mapData = MAPS[currentMap]
    local pool = mapData.fishPool
    local fishIdx = pool[math.random(#pool)]
    local fish = FISH[fishIdx]
    local baseTime = fish.time
    local speedBonus = rod.bonus + bait.bonus
    local actualTime = math.max(1, baseTime * (1 - speedBonus))

    fishBarBg.Visible = true
    rodLine.Visible = true
    hookFrame.Visible = true
    castBtn.Text = "⏳ Đang câu..."
    castBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
    castBtn.TextColor3 = Color3.fromRGB(180,180,180)

    local startT = tick()
    local conn
    conn = RunService.RenderStepped:Connect(function()
        local elapsed = tick() - startT
        fishProgress = math.min(elapsed/actualTime, 1)
        fishBarFill.Size = UDim2.new(fishProgress, 0, 1, 0)
        fishBarLbl.Text = "🎣 "..math.floor(fishProgress*100).."%  ("..fish.emoji.." "..fish.name.."?)"

        -- Update hook position
        local cx = charFrame.Position.X.Offset + 22
        local cy = charFrame.Position.Y.Offset - 10
        local hx = cx + 60
        local hy = math.min(cy + 80 + fishProgress*60, gameCanvas.AbsoluteSize.Y * 0.55)
        hookFrame.Position = UDim2.new(0, hx, 0, hy)
        rodLine.Position = UDim2.new(0, cx, 0, cy)
        rodLine.Size = UDim2.new(0, 2, 0, math.sqrt((hx-cx)^2+(hy-cy)^2))

        if fishProgress >= 1 then
            conn:Disconnect()
            fishing = false
            fishBarBg.Visible = false
            rodLine.Visible = false
            hookFrame.Visible = false
            table.insert(fishBag, fish)
            catchTitle.Text = "🎣 "..fish.emoji.." "..fish.name
            catchDesc.Text = "["..fish.rarity.."] 💰 "..(fish.price).."$"
            catchPopup.Visible = true
            catchPopup.BackgroundColor3 = Color3.fromRGB(0,0,0)
            local popStr = catchPopup:FindFirstChildOfClass("UIStroke")
            if popStr then popStr.Color = fish.color end
            castBtn.Text = "🎣 Thả Cần"
            castBtn.BackgroundColor3 = Color3.fromRGB(255,215,0)
            castBtn.TextColor3 = Color3.fromRGB(0,0,0)
            updateHUD()
            task.delay(2.5, function()
                catchPopup.Visible = false
            end)
        end
    end)
end

castBtn.MouseButton1Click:Connect(doFishing)

-- Character movement
local GW, GH = 700, 418
charX, charY = 200, GH*0.46 - 40

RunService.RenderStepped:Connect(function(dt)
    if not p2.Visible then return end

    -- Update map visuals
    updateMapVisuals()
    updateHUD()

    -- Move char
    if not fishing then
        local spd = BOATS[currentBoat].speed * 80 * dt
        if keys[Enum.KeyCode.W] then charY = math.max(10, charY - spd) end
        if keys[Enum.KeyCode.S] then charY = math.min(GH*0.46-40, charY + spd) end
        if keys[Enum.KeyCode.A] then
            charX = math.max(10, charX - spd)
            charDir = -1
            walkFrame += dt*8
        end
        if keys[Enum.KeyCode.D] then
            charX = math.min(GW-40, charX + spd)
            charDir = 1
            walkFrame += dt*8
        end
    end

    -- Walk animation
    local bounce = math.sin(walkFrame)*3
    charFrame.Position = UDim2.new(0, charX, 0, charY + bounce)

    -- Leg animation
    local legOff = math.sin(walkFrame)*4
    legL.Position = UDim2.new(0, 3, 0, 32 - legOff)
    legR.Position = UDim2.new(0, 14, 0, 32 + legOff)

    -- Cloud animation
    for _, c in ipairs(clouds) do
        local px = c.frame.Position.X.Scale + c.speed*dt*0.02
        if px > 1.1 then px = -0.2 end
        c.frame.Position = UDim2.new(px, 0, c.frame.Position.Y.Scale, 0)
    end

    -- Fish animation
    for _, wf in ipairs(waterFish) do
        local px = wf.lbl.Position.X.Scale + wf.dir*wf.speed*dt*0.05
        if px > 0.9 then wf.dir = -1
        elseif px < 0 then wf.dir = 1 end
        wf.lbl.Position = UDim2.new(px, 0, wf.lbl.Position.Y.Scale, 0)
    end
end)

UserInputService.InputBegan:Connect(function(i, gpe)
    if gpe then return end
    keys[i.KeyCode] = true
end)
UserInputService.InputEnded:Connect(function(i)
    keys[i.KeyCode] = false
end)

-- ===================================
-- PAGE 3: SHOP
-- ===================================
local p3 = tabPages[3]

local shopTitle = Instance.new("TextLabel", p3)
shopTitle.Size = UDim2.new(1,0,0,26)
shopTitle.BackgroundTransparency = 1
shopTitle.Text = "🏪  Cửa Hàng"
shopTitle.TextColor3 = Color3.fromRGB(255,215,0)
shopTitle.Font = Enum.Font.GothamBold
shopTitle.TextSize = 16

local shopTabs = {"🎣 Cần Câu","🪱 Mồi","⛵ Thuyền"}
local shopTabBtns = {}
local shopPages = {}

local shopTabBar = Instance.new("Frame", p3)
shopTabBar.Size = UDim2.new(1,0,0,28)
shopTabBar.Position = UDim2.new(0,0,0,28)
shopTabBar.BackgroundTransparency = 1

local shopContent = Instance.new("Frame", p3)
shopContent.Size = UDim2.new(1,0,1,-58)
shopContent.Position = UDim2.new(0,0,0,58)
shopContent.BackgroundTransparency = 1
shopContent.ClipsDescendants = true

for i,name in ipairs(shopTabs) do
    local bw = 700/3
    local btn = Instance.new("TextButton", shopTabBar)
    btn.Size = UDim2.new(0,bw-4,0,24)
    btn.Position = UDim2.new(0,(i-1)*bw,0,2)
    btn.BackgroundColor3 = Color3.fromRGB(30,30,30)
    btn.BackgroundTransparency = 0.4
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(160,160,160)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.BorderSizePixel = 0
    Instance.new("UICorner",btn).CornerRadius = UDim.new(0,6)

    local sp = Instance.new("Frame", shopContent)
    sp.Size = UDim2.new(1,0,1,0)
    sp.BackgroundTransparency = 1
    sp.Visible = false

    shopTabBtns[i] = btn
    shopPages[i] = sp
end

local function switchShopTab(idx)
    for i,sp in ipairs(shopPages) do
        sp.Visible = i==idx
        shopTabBtns[i].TextColor3 = i==idx and Color3.fromRGB(255,215,0) or Color3.fromRGB(160,160,160)
        shopTabBtns[i].BackgroundTransparency = i==idx and 0.1 or 0.4
    end
end
for i,b in ipairs(shopTabBtns) do b.MouseButton1Click:Connect(function() switchShopTab(i) end) end
switchShopTab(1)

local function makeShopItem(parent, yPos, emoji, name, desc, price, isOwned, isCurrent, onBuy)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1,-10,0,56)
    card.Position = UDim2.new(0,5,0,yPos)
    card.BackgroundColor3 = Color3.fromRGB(14,14,22)
    card.BackgroundTransparency = 0.2
    card.BorderSizePixel = 0
    Instance.new("UICorner",card).CornerRadius = UDim.new(0,10)
    local cStr = Instance.new("UIStroke",card)
    cStr.Color = isCurrent and Color3.fromRGB(255,215,0) or Color3.fromRGB(50,50,70)
    cStr.Thickness = isCurrent and 2 or 1

    local eLabel = Instance.new("TextLabel", card)
    eLabel.Size = UDim2.new(0,44,1,0)
    eLabel.BackgroundTransparency = 1
    eLabel.Text = emoji
    eLabel.TextSize = 28
    eLabel.Font = Enum.Font.GothamBold

    local nLabel = Instance.new("TextLabel", card)
    nLabel.Size = UDim2.new(0.5,0,0.5,0)
    nLabel.Position = UDim2.new(0,48,0,4)
    nLabel.BackgroundTransparency = 1
    nLabel.Text = name
    nLabel.TextColor3 = Color3.fromRGB(255,215,0)
    nLabel.Font = Enum.Font.GothamBold
    nLabel.TextSize = 13
    nLabel.TextXAlignment = Enum.TextXAlignment.Left

    local dLabel = Instance.new("TextLabel", card)
    dLabel.Size = UDim2.new(0.55,0,0.4,0)
    dLabel.Position = UDim2.new(0,48,0.55,0)
    dLabel.BackgroundTransparency = 1
    dLabel.Text = desc
    dLabel.TextColor3 = Color3.fromRGB(140,140,140)
    dLabel.Font = Enum.Font.Gotham
    dLabel.TextSize = 10
    dLabel.TextXAlignment = Enum.TextXAlignment.Left

    local buyBtn = Instance.new("TextButton", card)
    buyBtn.Size = UDim2.new(0,110,0,32)
    buyBtn.Position = UDim2.new(1,-118,0.5,-16)
    buyBtn.BorderSizePixel = 0
    buyBtn.Font = Enum.Font.GothamBold
    buyBtn.TextSize = 12

    if isCurrent then
        buyBtn.BackgroundColor3 = Color3.fromRGB(30,120,30)
        buyBtn.Text = "✅ Đang dùng"
        buyBtn.TextColor3 = Color3.fromRGB(255,255,255)
    elseif isOwned then
        buyBtn.BackgroundColor3 = Color3.fromRGB(255,215,0)
        buyBtn.Text = "Trang bị"
        buyBtn.TextColor3 = Color3.fromRGB(0,0,0)
    else
        buyBtn.BackgroundColor3 = price==0 and Color3.fromRGB(30,120,30) or Color3.fromRGB(40,40,60)
        buyBtn.Text = price==0 and "Miễn phí" or "💰 "..price
        buyBtn.TextColor3 = Color3.fromRGB(255,215,0)
    end
    Instance.new("UICorner",buyBtn).CornerRadius = UDim.new(0,8)
    buyBtn.MouseButton1Click:Connect(onBuy)
    return card
end

local function buildShop()
    -- Rods
    for _,c in ipairs(shopPages[1]:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
    for i,rod in ipairs(RODS) do
        makeShopItem(shopPages[1], (i-1)*62, rod.emoji, rod.name,
            "Bonus: +"..math.floor(rod.bonus*100).."%",
            rod.price, ownedRods[i], currentRod==i,
            function()
                if currentRod==i then return end
                if ownedRods[i] then
                    currentRod = i
                    buildShop()
                elseif money >= rod.price then
                    money -= rod.price
                    updateMoney()
                    ownedRods[i] = true
                    currentRod = i
                    buildShop()
                end
            end)
    end

    -- Baits
    for _,c in ipairs(shopPages[2]:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
    for i,bait in ipairs(BAITS) do
        makeShopItem(shopPages[2], (i-1)*62, bait.emoji, bait.name,
            "Bonus: +"..math.floor(bait.bonus*100).."%",
            bait.price, ownedBaits[i], currentBait==i,
            function()
                if currentBait==i then return end
                if ownedBaits[i] then
                    currentBait = i
                    buildShop()
                elseif money >= bait.price then
                    money -= bait.price
                    updateMoney()
                    ownedBaits[i] = true
                    currentBait = i
                    buildShop()
                end
            end)
    end

    -- Boats
    for _,c in ipairs(shopPages[3]:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
    for i,boat in ipairs(BOATS) do
        makeShopItem(shopPages[3], (i-1)*62, boat.emoji, boat.name,
            "Tốc độ: x"..boat.speed,
            boat.price, ownedBoats[i], currentBoat==i,
            function()
                if currentBoat==i then return end
                if ownedBoats[i] then
                    currentBoat = i
                    buildShop()
                elseif money >= boat.price then
                    money -= boat.price
                    updateMoney()
                    ownedBoats[i] = true
                    currentBoat = i
                    buildShop()
                end
            end)
    end
end
buildShop()

for i,b in ipairs(shopTabBtns) do
    b.MouseButton1Click:Connect(buildShop)
end

-- ===================================
-- PAGE 4: TÚI
-- ===================================
local p4 = tabPages[4]

local bagTitle = Instance.new("TextLabel", p4)
bagTitle.Size = UDim2.new(0.7,0,0,28)
bagTitle.BackgroundTransparency = 1
bagTitle.Text = "🎒  Túi Cá"
bagTitle.TextColor3 = Color3.fromRGB(255,215,0)
bagTitle.Font = Enum.Font.GothamBold
bagTitle.TextSize = 16

local bagScroll = Instance.new("ScrollingFrame", p4)
bagScroll.Size = UDim2.new(1,0,1,-30)
bagScroll.Position = UDim2.new(0,0,0,30)
bagScroll.BackgroundTransparency = 1
bagScroll.BorderSizePixel = 0
bagScroll.ScrollBarThickness = 4
bagScroll.ScrollBarImageColor3 = Color3.fromRGB(255,215,0)
bagScroll.CanvasSize = UDim2.new(0,0,0,0)

local bagList = Instance.new("UIListLayout", bagScroll)
bagList.Padding = UDim.new(0,4)

local function refreshBag()
    for _,c in ipairs(bagScroll:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    if #fishBag == 0 then
        local empty = Instance.new("TextLabel", bagScroll)
        empty.Size = UDim2.new(1,0,0,50)
        empty.BackgroundTransparency = 1
        empty.Text = "Chưa câu được cá nào. Hãy ra game câu!"
        empty.TextColor3 = Color3.fromRGB(120,120,120)
        empty.Font = Enum.Font.Gotham
        empty.TextSize = 13
        bagScroll.CanvasSize = UDim2.new(0,0,0,50)
        return
    end
    for i, fish in ipairs(fishBag) do
        local row = Instance.new("Frame", bagScroll)
        row.Size = UDim2.new(1,-8,0,44)
        row.BackgroundColor3 = Color3.fromRGB(14,14,22)
        row.BackgroundTransparency = 0.2
        row.BorderSizePixel = 0
        Instance.new("UICorner",row).CornerRadius = UDim.new(0,8)
        local rs = Instance.new("UIStroke",row)
        rs.Color = fish.color
        rs.Thickness = 1
        rs.Transparency = 0.5

        local eLbl = Instance.new("TextLabel",row)
        eLbl.Size = UDim2.new(0,36,1,0)
        eLbl.BackgroundTransparency = 1
        eLbl.Text = fish.emoji
        eLbl.TextSize = 22
        eLbl.Font = Enum.Font.GothamBold

        local nLbl = Instance.new("TextLabel",row)
        nLbl.Size = UDim2.new(0.4,0,0.55,0)
        nLbl.Position = UDim2.new(0,38,0,4)
        nLbl.BackgroundTransparency = 1
        nLbl.Text = fish.name
        nLbl.TextColor3 = fish.color
        nLbl.Font = Enum.Font.GothamBold
        nLbl.TextSize = 13
        nLbl.TextXAlignment = Enum.TextXAlignment.Left

        local rLbl = Instance.new("TextLabel",row)
        rLbl.Size = UDim2.new(0.35,0,0.45,0)
        rLbl.Position = UDim2.new(0,38,0.55,0)
        rLbl.BackgroundTransparency = 1
        rLbl.Text = "["..fish.rarity.."]"
        rLbl.TextColor3 = Color3.fromRGB(140,140,140)
        rLbl.Font = Enum.Font.Gotham
        rLbl.TextSize = 10
        rLbl.TextXAlignment = Enum.TextXAlignment.Left

        local pLbl = Instance.new("TextLabel",row)
        pLbl.Size = UDim2.new(0.2,0,1,0)
        pLbl.Position = UDim2.new(0.6,0,0,0)
        pLbl.BackgroundTransparency = 1
        pLbl.Text = "💰"..fish.price
        pLbl.TextColor3 = Color3.fromRGB(255,215,0)
        pLbl.Font = Enum.Font.GothamBold
        pLbl.TextSize = 13
    end
    bagScroll.CanvasSize = UDim2.new(0,0,0,#fishBag*48)
end

tabBtns[4].MouseButton1Click:Connect(refreshBag)

-- ===================================
-- PAGE 5: BÁN CÁ
-- ===================================
local p5 = tabPages[5]

local sellTitle = Instance.new("TextLabel", p5)
sellTitle.Size = UDim2.new(0.6,0,0,28)
sellTitle.BackgroundTransparency = 1
sellTitle.Text = "🐟  Bán Cá"
sellTitle.TextColor3 = Color3.fromRGB(255,215,0)
sellTitle.Font = Enum.Font.GothamBold
sellTitle.TextSize = 16

local totalValueLbl = Instance.new("TextLabel", p5)
totalValueLbl.Size = UDim2.new(0.38,0,0,28)
totalValueLbl.Position = UDim2.new(0.62,0,0,0)
totalValueLbl.BackgroundTransparency = 1
totalValueLbl.Text = "Tổng: 💰0"
totalValueLbl.TextColor3 = Color3.fromRGB(100,255,100)
totalValueLbl.Font = Enum.Font.GothamBold
totalValueLbl.TextSize = 13
totalValueLbl.TextXAlignment = Enum.TextXAlignment.Right

local sellScroll = Instance.new("ScrollingFrame", p5)
sellScroll.Size = UDim2.new(1,0,1,-80)
sellScroll.Position = UDim2.new(0,0,0,30)
sellScroll.BackgroundTransparency = 1
sellScroll.BorderSizePixel = 0
sellScroll.ScrollBarThickness = 4
sellScroll.ScrollBarImageColor3 = Color3.fromRGB(255,215,0)

local sellList = Instance.new("UIListLayout", sellScroll)
sellList.Padding = UDim.new(0,4)

local sellAllBtn = Instance.new("TextButton", p5)
sellAllBtn.Size = UDim2.new(0.48,0,0,38)
sellAllBtn.Position = UDim2.new(0,0,1,-42)
sellAllBtn.BackgroundColor3 = Color3.fromRGB(255,80,80)
sellAllBtn.Text = "💰 Bán Tất Cả"
sellAllBtn.TextColor3 = Color3.fromRGB(255,255,255)
sellAllBtn.Font = Enum.Font.GothamBold
sellAllBtn.TextSize = 14
sellAllBtn.BorderSizePixel = 0
Instance.new("UICorner",sellAllBtn).CornerRadius = UDim.new(0,8)

local sellRareBtn = Instance.new("TextButton", p5)
sellRareBtn.Size = UDim2.new(0.48,0,0,38)
sellRareBtn.Position = UDim2.new(0.52,0,1,-42)
sellRareBtn.BackgroundColor3 = Color3.fromRGB(255,140,0)
sellRareBtn.Text = "💎 Giữ Epic+"
sellRareBtn.TextColor3 = Color3.fromRGB(255,255,255)
sellRareBtn.Font = Enum.Font.GothamBold
sellRareBtn.TextSize = 14
sellRareBtn.BorderSizePixel = 0
Instance.new("UICorner",sellRareBtn).CornerRadius = UDim.new(0,8)

local function calcTotal()
    local total = 0
    for _,f in ipairs(fishBag) do total += f.price end
    return total
end

local function refreshSell()
    for _,c in ipairs(sellScroll:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    if #fishBag == 0 then
        local empty = Instance.new("TextLabel", sellScroll)
        empty.Size = UDim2.new(1,0,0,50)
        empty.BackgroundTransparency = 1
        empty.Text = "Túi trống. Hãy câu thêm cá!"
        empty.TextColor3 = Color3.fromRGB(120,120,120)
        empty.Font = Enum.Font.Gotham
        empty.TextSize = 13
        sellScroll.CanvasSize = UDim2.new(0,0,0,50)
        totalValueLbl.Text = "Tổng: 💰0"
        return
    end
    for i, fish in ipairs(fishBag) do
        local row = Instance.new("Frame", sellScroll)
        row.Size = UDim2.new(1,-8,0,44)
        row.BackgroundColor3 = Color3.fromRGB(14,14,22)
        row.BackgroundTransparency = 0.2
        row.BorderSizePixel = 0
        Instance.new("UICorner",row).CornerRadius = UDim.new(0,8)
        local rs = Instance.new("UIStroke",row)
        rs.Color = fish.color
        rs.Thickness = 1
        rs.Transparency = 0.5

        local eLbl = Instance.new("TextLabel",row)
        eLbl.Size = UDim2.new(0,36,1,0)
        eLbl.BackgroundTransparency = 1
        eLbl.Text = fish.emoji
        eLbl.TextSize = 22
        eLbl.Font = Enum.Font.GothamBold

        local nLbl = Instance.new("TextLabel",row)
        nLbl.Size = UDim2.new(0.45,0,0.55,0)
        nLbl.Position = UDim2.new(0,38,0,4)
        nLbl.BackgroundTransparency = 1
        nLbl.Text = fish.name.." ["..fish.rarity.."]"
        nLbl.TextColor3 = fish.color
        nLbl.Font = Enum.Font.GothamBold
        nLbl.TextSize = 12
        nLbl.TextXAlignment = Enum.TextXAlignment.Left

        local pLbl = Instance.new("TextLabel",row)
        pLbl.Size = UDim2.new(0.2,0,1,0)
        pLbl.Position = UDim2.new(0.55,0,0,0)
        pLbl.BackgroundTransparency = 1
        pLbl.Text = "💰"..fish.price
        pLbl.TextColor3 = Color3.fromRGB(255,215,0)
        pLbl.Font = Enum.Font.GothamBold
        pLbl.TextSize = 13

        local sBtn = Instance.new("TextButton",row)
        sBtn.Size = UDim2.new(0,70,0,28)
        sBtn.Position = UDim2.new(1,-78,0.5,-14)
        sBtn.BackgroundColor3 = Color3.fromRGB(200,60,60)
        sBtn.Text = "Bán"
        sBtn.TextColor3 = Color3.fromRGB(255,255,255)
        sBtn.Font = Enum.Font.GothamBold
        sBtn.TextSize = 12
        sBtn.BorderSizePixel = 0
        Instance.new("UICorner",sBtn).CornerRadius = UDim.new(0,6)
        local idx = i
        sBtn.MouseButton1Click:Connect(function()
            money += fishBag[idx].price
            updateMoney()
            table.remove(fishBag, idx)
            refreshSell()
            refreshBag()
        end)
    end
    sellScroll.CanvasSize = UDim2.new(0,0,0,#fishBag*48)
    totalValueLbl.Text = "Tổng: 💰"..calcTotal()
end

sellAllBtn.MouseButton1Click:Connect(function()
    local total = calcTotal()
    money += total
    updateMoney()
    fishBag = {}
    refreshSell()
    refreshBag()
end)

sellRareBtn.MouseButton1Click:Connect(function()
    local kept = {}
    local sold = 0
    for _,f in ipairs(fishBag) do
        if f.rarity == "Epic" or f.rarity == "Legendary" then
            table.insert(kept, f)
        else
            sold += f.price
        end
    end
    fishBag = kept
    money += sold
    updateMoney()
    refreshSell()
    refreshBag()
end)

tabBtns[5].MouseButton1Click:Connect(refreshSell)

-- ===== TOGGLE =====
local togBtn = Instance.new("TextButton", sg)
togBtn.Size = UDim2.new(0,44,0,44)
togBtn.Position = UDim2.new(0,10,0.5,-22)
togBtn.BackgroundColor3 = Color3.fromRGB(8,8,14)
togBtn.Text = "🎣"
togBtn.TextSize = 20
togBtn.Font = Enum.Font.GothamBold
togBtn.BorderSizePixel = 0
togBtn.ZIndex = 200
Instance.new("UICorner",togBtn).CornerRadius = UDim.new(1,0)
local tS = Instance.new("UIStroke",togBtn)
tS.Color = Color3.fromRGB(255,215,0)
tS.Thickness = 2

local winVis = true
togBtn.MouseButton1Click:Connect(function()
    winVis = not winVis
    win.Visible = winVis
end)

-- ===== INIT =====
switchTab(2)
updateHUD()
updateMoney()
