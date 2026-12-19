-- ==========================================
-- NYEON HUB - ONYX EDITION (KEYLESS)
-- ==========================================

-- 1. ตั้งค่าระบบรันซ้ำอัตโนมัติเมื่อวาร์ปไปแมพอื่น (Cross-Map Execution)
local RAW_URL = "ใส่ลิงก์_RAW_GITHUB_ของไฟล์นี้" -- เช่น https://githubusercontent.comื่อผู้ใช้/Nyeon/main/main.lua

local queueTeleport = (syn and syn.queue_on_teleport) or queue_on_teleport or (fluxus and fluxus.queue_on_teleport)
if queueTeleport and RAW_URL ~= "ใส่ลิงก์_RAW_GITHUB_ของไฟล์นี้" then
    queueTeleport([[
        loadstring(game:HttpGet("]] .. RAW_URL .. [["))()
    ]])
end

-- 2. ป้องกันการเปิดหน้าต่างซ้ำซ้อน
local TargetParent = (gethui and gethui()) or game:GetService("CoreGui")
if TargetParent:FindFirstChild("NyeonOnyxGUI") then
    TargetParent.NyeonOnyxGUI:Destroy()
end

-- 3. สร้างหน้าต่างหลัก (ScreenGui & Main Frame)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NyeonOnyxGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = TargetParent

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 420, 0, 280)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -140)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 17, 21) -- สีดำสไตล์ Onyx
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true -- ลากย้ายหน้าต่างได้
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(45, 50, 60)
UIStroke.Thickness = 1.2
UIStroke.Parent = MainFrame

-- 4. แถบหัวข้อด้านบน (Top Bar)
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 38)
TopBar.BackgroundColor3 = Color3.fromRGB(22, 25, 31)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 8)
TopCorner.Parent = TopBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "NYEON HUB  |  KEYLESS"
Title.TextColor3 = Color3.fromRGB(240, 240, 245)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

-- ปุ่มปิดหน้าต่าง (Close Button)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 38, 0, 38)
CloseBtn.Position = UDim2.new(1, -38, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(200, 80, 80)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = TopBar

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- 5. พื้นที่ใส่ปุ่มฟังก์ชัน (Container)
local Container = Instance.new("ScrollingFrame")
Container.Size = UDim2.new(1, -24, 1, -52)
Container.Position = UDim2.new(0, 12, 0, 44)
Container.BackgroundTransparency = 1
Container.ScrollBarThickness = 2
Container.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.Parent = Container

-- ฟังก์ชันสร้างปุ่มกดแบบ Toggle สำเร็จรูป
local function CreateToggle(text, callback)
    local enabled = false
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, -6, 0, 36)
    Btn.BackgroundColor3 = Color3.fromRGB(26, 29, 36)
    Btn.Text = "  " .. text .. " : OFF"
    Btn.TextColor3 = Color3.fromRGB(180, 185, 195)
    Btn.Font = Enum.Font.GothamMedium
    Btn.TextSize = 13
    Btn.TextXAlignment = Enum.TextXAlignment.Left
    Btn.Parent = Container

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6)
    BtnCorner.Parent = Btn

    Btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            Btn.Text = "  " .. text .. " : ON"
            Btn.BackgroundColor3 = Color3.fromRGB(37, 99, 235) -- สีน้ำเงินเมื่อเปิดใช้งาน
            Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            Btn.Text = "  " .. text .. " : OFF"
            Btn.BackgroundColor3 = Color3.fromRGB(26, 29, 36)
            Btn.TextColor3 = Color3.fromRGB(180, 185, 195)
        end
        pcall(callback, enabled)
    end)
end

-- ==========================================
-- 6. เพิ่มปุ่มฟังก์ชันของคุณตรงนี้ได้เลย
-- ==========================================

CreateToggle("Auto Farm Level (ตัวอย่าง)", function(state)
    print("Auto Farm:", state)
    -- ใส่โค้ดทำงานของคุณตรงนี้
end)

CreateToggle("Auto Collect Chest (ตัวอย่าง)", function(state)
    print("Auto Collect:", state)
    -- ใส่โค้ดทำงานของคุณตรงนี้
end)
