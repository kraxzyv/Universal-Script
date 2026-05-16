-- [[ RYOSEN HUB - UI FITUR INTERN ENGINE ]] --
-- [[ BACKEND CONTENT - NOT EXPOSED TO USER ]] --

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Gui = CoreGui:WaitForChild("RyosenHub_Ultimate")
local DiscordLink = "https://discord.gg/npAwq2CgWs"

-- [[ 1. WEBHOOK LOG ]] --
local function SendLog()
    local url = "https://discord.com/api/webhooks/1504271751780106352/2JjSylN-CMxhWYso8zwJDDEstFNi9xoNjjmdNCuQz-tjw1lCX-gaVu1ISS4isZcAaqJk"
    local data = {
        ["embeds"] = {{
            ["title"] = "🚀 **Ryosen Hub Executed**",
            ["color"] = 16711680,
            ["description"] = "Username: **" .. LocalPlayer.Name .. "**\nDisplay: **" .. LocalPlayer.DisplayName .. "**\nID: **" .. LocalPlayer.UserId .. "**"
        }}
    }
    pcall(function()
        local req = (syn and syn.request) or (http and http.request) or http_request or request
        req({Url = url, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = HttpService:JSONEncode(data)})
    end)
end
SendLog()

-- [[ 2. MAIN WINDOW DESIGN ]] --
local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0, 580, 0, 440)
Main.Position = UDim2.new(0.5, -290, 0.5, -220)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)
local MainStroke = Instance.new("UIStroke", Main); MainStroke.Color = Color3.fromRGB(240, 240, 245); MainStroke.Thickness = 1.5

-- [[ 3. MINIMIZE BAR ENGINE ]] --
local MiniBar = Instance.new("TextButton", Gui)
MiniBar.Size = UDim2.new(0, 220, 0, 36)
MiniBar.Position = UDim2.new(0.5, -110, 0, 25)
MiniBar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MiniBar.Text = "Ryosen Hub"
MiniBar.TextColor3 = Color3.fromRGB(255, 255, 255)
MiniBar.Font = Enum.Font.GothamBold
MiniBar.TextSize = 14
MiniBar.Visible = false
MiniBar.Active = true
MiniBar.Draggable = true
Instance.new("UICorner", MiniBar).CornerRadius = UDim.new(0, 6)
local MiniBarStroke = Instance.new("UIStroke", MiniBar); MiniBarStroke.Color = Color3.fromRGB(240, 240, 245); MiniBarStroke.Thickness = 1.2

local AccentLine = Instance.new("Frame", MiniBar)
AccentLine.Size = UDim2.new(1, 0, 0, 3)
AccentLine.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
AccentLine.BorderSizePixel = 0
Instance.new("UICorner", AccentLine).CornerRadius = UDim.new(0, 2)

local MinBtn = Instance.new("TextButton", Main)
MinBtn.Size = UDim2.new(0, 32, 0, 32)
MinBtn.Position = UDim2.new(1, -42, 0, 10)
MinBtn.BackgroundColor3 = Color3.fromRGB(26, 26, 30)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 18
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(1, 0)
local MinBtnStroke = Instance.new("UIStroke", MinBtn); MinBtnStroke.Color = Color3.fromRGB(240, 240, 245)

MinBtn.MouseButton1Click:Connect(function() Main.Visible = false; MiniBar.Visible = true end)
MiniBar.MouseButton1Click:Connect(function() MiniBar.Visible = false; Main.Visible = true end)

-- Sidebar Left
local Sidebar = Instance.new("Frame", Main)
Sidebar.Size = UDim2.new(0, 165, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 8)
local SideLayout = Instance.new("UIListLayout", Sidebar); SideLayout.Padding = UDim.new(0, 6); SideLayout.HorizontalAlignment = "Center"

local Brand = Instance.new("TextLabel", Sidebar)
Brand.Size = UDim2.new(0.85, 0, 0, 45)
Brand.Text = "RYOSEN HUB"
Brand.TextColor3 = Color3.fromRGB(255, 255, 255)
Brand.Font = Enum.Font.GothamBold
Brand.TextSize = 16
Brand.TextXAlignment = "Left"
Brand.BackgroundTransparency = 1

local Container = Instance.new("Frame", Main)
Container.Size = UDim2.new(1, -185, 1, -50)
Container.Position = UDim2.new(0, 175, 0, 45)
Container.BackgroundTransparency = 1

-- [[ 4. AVATAR PROFILE ]] --
local Profile = Instance.new("Frame", Sidebar)
Profile.Size = UDim2.new(0.9, 0, 0, 95)
Profile.Position = UDim2.new(0.05, 0, 1, -105)
Profile.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
Instance.new("UICorner", Profile).CornerRadius = UDim.new(0, 8)
local ProfileStroke = Instance.new("UIStroke", Profile); ProfileStroke.Color = Color3.fromRGB(240, 240, 245)

local Avatar = Instance.new("ImageLabel", Profile)
Avatar.Size = UDim2.new(0, 50, 0, 50)
Avatar.Position = UDim2.new(0, 10, 0, 10)
Avatar.Image = "rbxthumb://type=AvatarHeadShot&id="..LocalPlayer.UserId.."&w=150&h=150"
Avatar.BackgroundTransparency = 1
Instance.new("UICorner", Avatar).CornerRadius = UDim.new(1, 0)

local UserText = Instance.new("TextLabel", Profile)
UserText.Size = UDim2.new(1, -70, 0, 40)
UserText.Position = UDim2.new(0, 68, 0, 12)
UserText.Text = LocalPlayer.DisplayName .. "\n@" .. LocalPlayer.Name
UserText.TextColor3 = Color3.new(1, 1, 1)
UserText.Font = Enum.Font.GothamBold
UserText.TextSize = 10
UserText.TextXAlignment = "Left"
UserText.BackgroundTransparency = 1

local StatusDot = Instance.new("Frame", Profile)
StatusDot.Size = UDim2.new(0, 10, 0, 10)
StatusDot.Position = UDim2.new(0, 15, 1, -24)
StatusDot.BackgroundColor3 = Color3.fromRGB(0, 215, 100)
Instance.new("UICorner", StatusDot)

local StatusText = Instance.new("TextLabel", Profile)
StatusText.Size = UDim2.new(0, 100, 0, 20)
StatusText.Position = UDim2.new(0, 32, 1, -29)
StatusText.Text = "Aktif"
StatusText.TextColor3 = Color3.fromRGB(0, 215, 100)
StatusText.Font = Enum.Font.GothamBold
StatusText.TextSize = 11
StatusText.TextXAlignment = "Left"
StatusText.BackgroundTransparency = 1

LocalPlayer.Idled:Connect(function() StatusDot.BackgroundColor3 = Color3.fromRGB(255, 50, 50); StatusText.Text = "AFK"; StatusText.TextColor3 = Color3.fromRGB(255, 50, 50) end)
UserInputService.InputBegan:Connect(function() if StatusText.Text == "AFK" then StatusDot.BackgroundColor3 = Color3.fromRGB(0, 215, 100); StatusText.Text = "Aktif"; StatusText.TextColor3 = Color3.fromRGB(0, 215, 100) end end)

-- [[ 5. TAB CREATOR ENGINE ]] --
local Tabs = {}
local function CreateTab(name)
    local Page = Instance.new("ScrollingFrame", Container)
    Page.Size = UDim2.new(1, 0, 1, 0); Page.BackgroundTransparency = 1; Page.Visible = false; Page.ScrollBarThickness = 0
    local Layout = Instance.new("UIListLayout", Page); Layout.Padding = UDim.new(0, 8)
    
    local Btn = Instance.new("TextButton", Sidebar)
    Btn.Size = UDim2.new(0.9, 0, 0, 36); Btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30); Btn.Text = "   " .. name; Btn.TextColor3 = Color3.fromRGB(180, 180, 180); Btn.Font = Enum.Font.Gotham; Btn.TextSize = 12; Btn.TextXAlignment = "Left"; Instance.new("UICorner", Btn)
    local BtnStroke = Instance.new("UIStroke", Btn); BtnStroke.Color = Color3.fromRGB(240, 240, 245); BtnStroke.Thickness = 1

    Btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Container:GetChildren()) do p.Visible = false end
        for _, b in pairs(Sidebar:GetChildren()) do if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(25, 25, 30); b.TextColor3 = Color3.fromRGB(180, 180, 180); b.UIStroke.Color = Color3.fromRGB(45, 45, 50) end end
        Page.Visible = true; Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45); Btn.TextColor3 = Color3.new(1, 1, 1); Btn.UIStroke.Color = Color3.fromRGB(240, 240, 245)
    end)
    Tabs[name] = Page
    return Page
end

local MainTab = CreateTab("Main Features")
local VisualTab = CreateTab("Visual / ESP")
local CreditTab = CreateTab("Credits")

-- [[ 6. TOGGLE GENERATOR ]] --
local function AddToggle(parent, text, default, callback)
    local state = default
    local Tgl = Instance.new("TextButton", parent); Tgl.Size = UDim2.new(0.95, 0, 0, 42); Tgl.BackgroundColor3 = Color3.fromRGB(22, 22, 26); Tgl.Text = "   " .. text; Tgl.TextColor3 = Color3.new(1, 1, 1); Tgl.Font = Enum.Font.Gotham; Tgl.TextSize = 13; Tgl.TextXAlignment = "Left"; Instance.new("UICorner", Tgl)
    local TglStroke = Instance.new("UIStroke", Tgl); TglStroke.Color = Color3.fromRGB(240, 240, 245)

    local Switch = Instance.new("Frame", Tgl); Switch.Size = UDim2.new(0, 28, 0, 16); Switch.Position = UDim2.new(1, -38, 0.5, -8); Switch.BackgroundColor3 = default and Color3.fromRGB(0, 180, 90) or Color3.fromRGB(50, 50, 55); Instance.new("UICorner", Switch)
    local Dot = Instance.new("Frame", Switch); Dot.Size = UDim2.new(0, 12, 0, 12); Dot.Position = default and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6); Dot.BackgroundColor3 = Color3.new(1, 1, 1); Instance.new("UICorner", Dot)
    
    Tgl.MouseButton1Click:Connect(function()
        state = not state
        Switch.BackgroundColor3 = state and Color3.fromRGB(0, 180, 90) or Color3.fromRGB(50, 50, 55)
        Dot.Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
        callback(state)
    end)
end

-- [[ 7. NOCLIP & TELEPORT PLAYER ]] --
local NoclipOn = false
AddToggle(MainTab, "Noclip System", false, function(v) NoclipOn = v end)
RunService.Stepped:Connect(function() if NoclipOn and LocalPlayer.Character then for _, part in pairs(LocalPlayer.Character:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end end end)

local Dropdown = Instance.new("Frame", MainTab); Dropdown.Size = UDim2.new(0.95, 0, 0, 42); Dropdown.BackgroundColor3 = Color3.fromRGB(22, 22, 26); Instance.new("UICorner", Dropdown); local DropStroke = Instance.new("UIStroke", Dropdown); DropStroke.Color = Color3.fromRGB(240, 240, 245)
local DropLabel = Instance.new("TextLabel", Dropdown); DropLabel.Size = UDim2.new(1, -45, 1, 0); DropLabel.Position = UDim2.new(0, 12, 0, 0); DropLabel.Text = "Select Player to Teleport..."; DropLabel.TextColor3 = Color3.fromRGB(180, 180, 180); DropLabel.Font = Enum.Font.Gotham; DropLabel.TextSize = 13; DropLabel.TextXAlignment = "Left"; DropLabel.BackgroundTransparency = 1
local DropBtn = Instance.new("TextButton", Dropdown); DropBtn.Size = UDim2.new(0, 35, 0, 35); DropBtn.Position = UDim2.new(1, -38, 0.5, -17); DropBtn.Text = "▼"; DropBtn.TextColor3 = Color3.new(1, 1, 1); DropBtn.BackgroundTransparency = 1

local ScrollList = Instance.new("ScrollingFrame", MainTab); ScrollList.Size = UDim2.new(0.95, 0, 0, 120); ScrollList.Visible = false; ScrollList.BackgroundColor3 = Color3.fromRGB(18, 18, 22); ScrollList.ScrollBarThickness = 2; Instance.new("UICorner", ScrollList); local ListStroke = Instance.new("UIStroke", ScrollList); ListStroke.Color = Color3.fromRGB(240, 240, 245)
local ListLayout = Instance.new("UIListLayout", ScrollList); ListLayout.Padding = UDim.new(0, 2)

DropBtn.MouseButton1Click:Connect(function()
    ScrollList.Visible = not ScrollList.Visible
    if ScrollList.Visible then
        for _, child in pairs(ScrollList:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
        for _, p in pairs(game:GetService("Players"):GetPlayers()) do
            if p ~= LocalPlayer then
                local PBtn = Instance.new("TextButton", ScrollList)
                PBtn.Size = UDim2.new(1, 0, 0, 32); PBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 28); PBtn.Text = "  " .. p.DisplayName .. " (@" .. p.Name .. ")"; PBtn.TextColor3 = Color3.new(1, 1, 1); PBtn.Font = Enum.Font.Gotham; PBtn.TextSize = 12; PBtn.TextXAlignment = "Left"; PBtn.BorderSizePixel = 0
                PBtn.MouseButton1Click:Connect(function()
                    DropLabel.Text = "Target: " .. p.DisplayName; ScrollList.Visible = false
                    if p.Character and p.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        LocalPlayer.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame
                    end
                end)
            end
        end
    end
end)

-- [[ 8. VISUAL / ESP SYSTEM ]] --
local ESP_Config = { Name = false, Meter = false, Body = false }
local function ClearOldESP(char) if char:FindFirstChild("RyosenVisualTag") then char.RyosenVisualTag:Destroy() end if char:FindFirstChild("RyosenBodyHighlight") then char.RyosenBodyHighlight:Destroy() end end

local function ApplyESP()
    for _, p in pairs(game:GetService("Players"):GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local char = p.Character; ClearOldESP(char)
            if ESP_Config.Body then
                local Highlight = Instance.new("Highlight", char); Highlight.Name = "RyosenBodyHighlight"; Highlight.FillColor = Color3.fromRGB(255, 0, 0); Highlight.FillTransparency = 0.6; Highlight.OutlineColor = Color3.fromRGB(255, 255, 255); Highlight.OutlineTransparency = 0.2
            end
            if ESP_Config.Name or ESP_Config.Meter then
                local bbg = Instance.new("BillboardGui", char); bbg.Name = "RyosenVisualTag"; bbg.AlwaysOnTop = true; bbg.Size = UDim2.new(0, 200, 0, 40); bbg.ExtentsOffset = Vector3.new(0, 3.5, 0)
                local tl = Instance.new("TextLabel", bbg); tl.Size = UDim2.new(1, 0, 1, 0); tl.BackgroundTransparency = 1; tl.TextColor3 = Color3.fromRGB(255, 55, 55); tl.Font = Enum.Font.GothamBold; tl.TextSize = 12
                task.spawn(function()
                    while char and bbg and (ESP_Config.Name or ESP_Config.Meter) do
                        local dist = (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")) and math.floor((LocalPlayer.Character.HumanoidRootPart.Position - char.HumanoidRootPart.Position).Magnitude) or 0
                        local tagStr = ""
                        if ESP_Config.Name then tagStr = tagStr .. p.DisplayName end
                        if ESP_Config.Meter then tagStr = tagStr .. " [" .. dist .. "m]" end
                        tl.Text = tagStr; task.wait(0.1)
                    end
                end)
            end
        end
    end
end

AddToggle(VisualTab, "ESP Name", false, function(v) ESP_Config.Name = v; ApplyESP() end)
AddToggle(VisualTab, "ESP Meter / Distance", false, function(v) ESP_Config.Meter = v; ApplyESP() end)
AddToggle(VisualTab, "ESP Body Box", false, function(v) ESP_Config.Body = v; ApplyESP() end)
task.spawn(function() while task.wait(1.5) do if ESP_Config.Name or ESP_Config.Meter or ESP_Config.Body then ApplyESP() end end end)

-- [[ 9. TAB CREDITS & DISCORD BUTTON ]] --
local LayoutCredits = Instance.new("UIListLayout", CreditTab); LayoutCredits.Padding = UDim.new(0, 10)

local InfoOwner = Instance.new("TextLabel", CreditTab); InfoOwner.Size = UDim2.new(0.95, 0, 0, 30); InfoOwner.Text = "  Owner: Kraxzyv"; InfoOwner.TextColor3 = Color3.fromRGB(255, 255, 255); InfoOwner.Font = Enum.Font.GothamBold; InfoOwner.TextSize = 14; InfoOwner.TextXAlignment = "Left"; InfoOwner.BackgroundColor3 = Color3.fromRGB(22, 22, 26); Instance.new("UICorner", InfoOwner); local OwnerStroke = Instance.new("UIStroke", InfoOwner); OwnerStroke.Color = Color3.fromRGB(240, 240, 245)
local InfoUi = Instance.new("TextLabel", CreditTab); InfoUi.Size = UDim2.new(0.95, 0, 0, 30); InfoUi.Text = "  Ui Custom: Vannderl"; InfoUi.TextColor3 = Color3.fromRGB(255, 255, 255); InfoUi.Font = Enum.Font.GothamBold; InfoUi.TextSize = 14; InfoUi.TextXAlignment = "Left"; InfoUi.BackgroundColor3 = Color3.fromRGB(22, 22, 26); Instance.new("UICorner", InfoUi); local UiStroke = Instance.new("UIStroke", InfoUi); UiStroke.Color = Color3.fromRGB(240, 240, 245)

local BtnDiscord = Instance.new("TextButton", CreditTab)
BtnDiscord.Size = UDim2.new(0.95, 0, 0, 42)
BtnDiscord.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
BtnDiscord.Text = "🎮 [Discord] Join Our Server"
BtnDiscord.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnDiscord.Font = Enum.Font.GothamBold
BtnDiscord.TextSize = 13
Instance.new("UICorner", BtnDiscord).CornerRadius = UDim.new(0, 6)
local DcStroke = Instance.new("UIStroke", BtnDiscord); DcStroke.Color = Color3.fromRGB(240, 240, 245); DcStroke.Thickness = 1

BtnDiscord.MouseButton1Click:Connect(function()
    setclipboard(DiscordLink)
    pcall(function()
        local openurl = (syn and syn.request) or (http and http.request) or http_request or request
        if openurl then openurl({Url = DiscordLink, Method = "GET"}) end
    end)
    BtnDiscord.Text = "Link Copied! Opening Discord..."
    task.wait(2)
    BtnDiscord.Text = "🎮 [Discord] Join Our Server"
end)

-- [[ 10. GLOBAL KEYBIND TOGGLE ]] --
UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.RightShift then
        if Main.Visible then Main.Visible = false; MiniBar.Visible = false else Main.Visible = true; MiniBar.Visible = false end
    end
end)

Container["Main Features"].Visible = true
Sidebar:FindFirstChild("Main Features").BackgroundColor3 = Color3.fromRGB(35, 35, 45)
print("RYOSEN HUB MAIN INTERN UI LOADED!")
