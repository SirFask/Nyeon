-- NYEON HUB - ONYX EDITION (UI TEMPLATE)
local RAW_URL = "https://raw.githubusercontent.com/SirFask/Nyeon/refs/heads/main/main.lua"
local q = (syn and syn.queue_on_teleport) or queue_on_teleport or (fluxus and fluxus.queue_on_teleport)
if q then q('loadstring(game:HttpGet("'..RAW_URL..'"))()') end

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local LP = Players.LocalPlayer

local Parent = (gethui and gethui()) or game:GetService("CoreGui")
if Parent:FindFirstChild("NyeonGUI") then Parent.NyeonGUI:Destroy() end

local Gui = Instance.new("ScreenGui", Parent)
Gui.Name = "NyeonGUI"
Gui.ResetOnSpawn = false

local function UI(cls, props, parent)
    local obj = Instance.new(cls)
    for k, v in pairs(props) do obj[k] = v end
    if parent then obj.Parent = parent end
    return obj
end

-- ระบบแจ้งเตือนมุมขวาล่าง
local function Notify(title, msg)
    local nf = UI("Frame", {Size=UDim2.new(0,250,0,60), Position=UDim2.new(1,20,1,-75), BackgroundColor3=Color3.fromRGB(20,23,29)}, Gui)
    UI("UICorner", {CornerRadius=UDim.new(0,8)}, nf)
    UI("UIStroke", {Color=Color3.fromRGB(37,99,235), Thickness=1.2}, nf)
    UI("TextLabel", {Size=UDim2.new(1,-20,0,22), Position=UDim2.new(0,10,0,5), BackgroundTransparency=1, Text=title, TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamBold, TextSize=13, TextXAlignment=0}, nf)
    UI("TextLabel", {Size=UDim2.new(1,-20,0,28), Position=UDim2.new(0,10,0,26), BackgroundTransparency=1, Text=msg, TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.Gotham, TextSize=11, TextXAlignment=0, TextWrapped=true}, nf)
    TS:Create(nf, TweenInfo.new(0.3), {Position=UDim2.new(1,-265,1,-75)}):Play()
    task.delay(3, function() if nf then nf:Destroy() end end)
end

-- หน้าต่างหลัก
local Main = UI("Frame", {Size=UDim2.new(0,460,0,280), Position=UDim2.new(0.5,-230,0.5,-140), BackgroundColor3=Color3.fromRGB(15,17,21), Active=true, Draggable=true, ClipsDescendants=true}, Gui)
UI("UICorner", {CornerRadius=UDim.new(0,8)}, Main)
UI("UIStroke", {Color=Color3.fromRGB(45,50,60), Thickness=1.2}, Main)

local Top = UI("Frame", {Size=UDim2.new(1,0,0,36), BackgroundColor3=Color3.fromRGB(22,25,31), BorderSizePixel=0}, Main)
UI("TextLabel", {Size=UDim2.new(1,-80,1,0), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, Text="NYEON HUB | ONYX UI", TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamBold, TextSize=13, TextXAlignment=0}, Top)

-- ปุ่มย่อ/ขยาย & ปิด
local min = false
local MinBtn = UI("TextButton", {Size=UDim2.new(0,36,0,36), Position=UDim2.new(1,-72,0,0), BackgroundTransparency=1, Text="-", TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamBold, TextSize=16}, Top)
MinBtn.MouseButton1Click:Connect(function()
    min = not min; MinBtn.Text = min and "+" or "-"
    TS:Create(Main, TweenInfo.new(0.2), {Size = min and UDim2.new(0,460,0,36) or UDim2.new(0,460,0,280)}):Play()
end)
UI("TextButton", {Size=UDim2.new(0,36,0,36), Position=UDim2.new(1,-36,0,0), BackgroundTransparency=1, Text="X", TextColor3=Color3.fromRGB(220,85,85), Font=Enum.Font.GothamBold, TextSize=14}, Top).MouseButton1Click:Connect(function() Gui:Destroy() end)

UIS.InputBegan:Connect(function(i, g)
    if not g and i.KeyCode == Enum.KeyCode.RightControl then
        Main.Visible = not Main.Visible
        if not Main.Visible then Notify("ซ่อนหน้าต่าง", "กด RightControl เพื่อเปิดใหม่") end
    end
end)

-- ระบบแท็บเมนู
local Side = UI("Frame", {Size=UDim2.new(0,120,1,-36), Position=UDim2.new(0,0,0,36), BackgroundColor3=Color3.fromRGB(19,22,27), BorderSizePixel=0}, Main)
UI("UIListLayout", {Padding=UDim.new(0,5), HorizontalAlignment=0}, Side); UI("UIPadding", {PaddingTop=UDim.new(0,8)}, Side)

local Tabs, Pages = {}, {}
local function AddTab(name)
    local tb = UI("TextButton", {Size=UDim2.new(1,-12,0,32), BackgroundColor3=Color3.fromRGB(26,29,36), Text=name, TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.GothamSemibold, TextSize=12}, Side)
    UI("UICorner", {CornerRadius=UDim.new(0,6)}, tb)
    local pg = UI("ScrollingFrame", {Size=UDim2.new(1,-134,1,-48), Position=UDim2.new(0,127,0,42), BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=2, AutomaticCanvasSize=2, CanvasSize=UDim2.new(0,0,0,0), Visible=false}, Main)
    UI("UIListLayout", {Padding=UDim.new(0,6)}, pg)
    table.insert(Tabs, tb); table.insert(Pages, pg)
    tb.MouseButton1Click:Connect(function()
        for _, b in ipairs(Tabs) do b.BackgroundColor3=Color3.fromRGB(26,29,36); b.TextColor3=Color3.fromRGB(180,185,195) end
        for _, p in ipairs(Pages) do p.Visible=false end
        tb.BackgroundColor3=Color3.fromRGB(37,99,235); tb.TextColor3=Color3.new(1,1,1); pg.Visible=true
    end)
    if #Tabs == 1 then tb.BackgroundColor3=Color3.fromRGB(37,99,235); tb.TextColor3=Color3.new(1,1,1); pg.Visible=true end
    return pg
end

local function AddToggle(pg, txt, cb)
    local on = false
    local b = UI("TextButton", {Size=UDim2.new(1,-4,0,34), BackgroundColor3=Color3.fromRGB(26,29,36), Text="  "..txt.." : OFF", TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.GothamMedium, TextSize=12, TextXAlignment=0}, pg)
    UI("UICorner", {CornerRadius=UDim.new(0,6)}, b)
    b.MouseButton1Click:Connect(function()
        on = not on
        b.Text = "  "..txt..(on and " : ON" or " : OFF")
        b.BackgroundColor3 = on and Color3.fromRGB(37,99,235) or Color3.fromRGB(26,29,36)
        b.TextColor3 = on and Color3.new(1,1,1) or Color3.fromRGB(180,185,195)
        pcall(cb, on)
    end)
end

-- แท็บ 1: หน้าหลัก
local T1 = AddTab("หน้าหลัก")
AddToggle(T1, "ระบบแจ้งเตือนทดสอบ (Test Notify)", function(s)
    Notify("สถานะระบบ", s and "เปิดการทดสอบแล้ว" or "ปิดการทดสอบแล้ว")
end)
AddToggle(T1, "ป้องกันหลุดเมื่อยืนนิ่ง (Anti-AFK)", function(s)
    if s then
        LP.Idled:Connect(function()
            game:GetService("VirtualUser"):CaptureController()
            game:GetService("VirtualUser"):ClickButton2(Vector2.new())
        end)
        Notify("Anti-AFK", "เปิดใช้งานป้องกันหลุดแล้ว")
    end
end)

-- แท็บ 2: ตัวละคร
local T2 = AddTab("ตัวละคร")
local spd, jmp = false, false
AddToggle(T2, "วิ่งเร็ว (Speed 100)", function(s)
    spd = s
    task.spawn(function()
        while spd do
            pcall(function() LP.Character.Humanoid.WalkSpeed = 100 end)
            task.wait(0.2)
        end
        pcall(function() LP.Character.Humanoid.WalkSpeed = 16 end)
    end)
end)
AddToggle(T2, "กระโดดสูง (Jump 120)", function(s)
    jmp = s
    task.spawn(function()
        while jmp do
            pcall(function() LP.Character.Humanoid.UseJumpPower = true; LP.Character.Humanoid.JumpPower = 120 end)
            task.wait(0.2)
        end
        pcall(function() LP.Character.Humanoid.JumpPower = 50 end)
    end)
end)

-- แท็บ 3: ภาพและมุมมอง
local T3 = AddTab("ภาพและมุมมอง")
AddToggle(T3, "ปรับแมพสว่าง (Fullbright)", function(s)
    Lighting.Brightness = s and 2 or 1
    Lighting.ClockTime = s and 14 or 12
    Lighting.GlobalShadows = not s
end)
AddToggle(T3, "มุมมองกว้าง (FOV 100)", function(s)
    workspace.CurrentCamera.FieldOfView = s and 100 or 70
end)

-- แท็บ 4: ตั้งค่า
local T4 = AddTab("ตั้งค่า")
AddToggle(T4, "รีจอยเซิร์ฟเวอร์ (Rejoin)", function(s)
    if s then game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end
end)

Notify("NYEON HUB พร้อมใช้งาน!", "กด RightControl เพื่อซ่อน/แสดงหน้าต่าง")
