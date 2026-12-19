-- NYEON HUB - 3-BOX UI (AUTO CACHE-BUSTING)
local BASE_URL = "https://raw.githubusercontent.com/SirFask/Nyeon/refs/heads/main/main.lua"
local q = (syn and syn.queue_on_teleport) or queue_on_teleport or (fluxus and fluxus.queue_on_teleport)
if q then q('loadstring(game:HttpGet("'..BASE_URL..'?t="..os.time()))()') end

local Players, UIS, TS = game:GetService("Players"), game:GetService("UserInputService"), game:GetService("TweenService")
local Lighting, RunService, Stats = game:GetService("Lighting"), game:GetService("RunService"), game:GetService("Stats")
local LP = Players.LocalPlayer
local Par = (gethui and gethui()) or game:GetService("CoreGui")
if Par:FindFirstChild("NyeonGUI") then Par.NyeonGUI:Destroy() end

local Gui = Instance.new("ScreenGui", Par)
Gui.Name = "NyeonGUI"; Gui.ResetOnSpawn = false; Gui.IgnoreGuiInset = true

local function UI(c, p, par)
    local o = Instance.new(c)
    for k, v in pairs(p) do o[k] = v end
    if par then o.Parent = par end
    return o
end

local function Notify(t, m)
    local nf = UI("Frame", {Size=UDim2.new(0,175,0,40), Position=UDim2.new(1,10,1,-48), BackgroundColor3=Color3.fromRGB(20,23,29), ZIndex=10}, Gui)
    UI("UICorner", {CornerRadius=UDim.new(0,6)}, nf); UI("UIStroke", {Color=Color3.fromRGB(37,99,235)}, nf)
    UI("TextLabel", {Size=UDim2.new(1,-8,0,16), Position=UDim2.new(0,4,0,2), BackgroundTransparency=1, Text=t, TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamBold, TextSize=11, TextXAlignment=0, TextTruncate=1}, nf)
    UI("TextLabel", {Size=UDim2.new(1,-8,0,16), Position=UDim2.new(0,4,0,19), BackgroundTransparency=1, Text=m, TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.Gotham, TextSize=10, TextXAlignment=0, TextTruncate=1}, nf)
    TS:Create(nf, TweenInfo.new(0.25), {Position=UDim2.new(1,-182,1,-48)}):Play()
    task.delay(2.5, function() if nf then nf:Destroy() end end)
end

local W, H = 450, 225
local Main = UI("Frame", {Size=UDim2.new(0,W,0,H), Position=UDim2.new(0.5,0,0.5,0), AnchorPoint=Vector2.new(0.5,0.5), BackgroundColor3=Color3.fromRGB(13,15,19), Active=true, Draggable=true, ClipsDescendants=true}, Gui)
UI("UICorner", {CornerRadius=UDim.new(0,7)}, Main); UI("UIStroke", {Color=Color3.fromRGB(45,50,60)}, Main)

local Sc = UI("UIScale", {Scale=1}, Main)
local function Fit() local v = Gui.AbsoluteSize; if v.X > 0 then Sc.Scale = math.clamp(math.min((v.X-20)/W, (v.Y-20)/H), 0.45, 1) end end
Fit(); Gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(Fit)

local Top = UI("Frame", {Size=UDim2.new(1,0,0,26), BackgroundColor3=Color3.fromRGB(22,25,31), BorderSizePixel=0}, Main)
UI("TextLabel", {Size=UDim2.new(1,-60,1,0), Position=UDim2.new(0,10,0,0), BackgroundTransparency=1, Text="NYEON HUB | 3-BOX UI", TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamBold, TextSize=12, TextXAlignment=0}, Top)

local min = false
local MinB = UI("TextButton", {Size=UDim2.new(0,26,0,26), Position=UDim2.new(1,-52,0,0), BackgroundTransparency=1, Text="-", TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamBold, TextSize=15}, Top)
MinB.MouseButton1Click:Connect(function() min = not min; MinB.Text = min and "+" or "-"; TS:Create(Main, TweenInfo.new(0.2), {Size=UDim2.new(0,W,0,min and 26 or H)}):Play() end)
UI("TextButton", {Size=UDim2.new(0,26,0,26), Position=UDim2.new(1,-26,0,0), BackgroundTransparency=1, Text="X", TextColor3=Color3.fromRGB(220,85,85), Font=Enum.Font.GothamBold, TextSize=12}, Top).MouseButton1Click:Connect(function() Gui:Destroy() end)
UIS.InputBegan:Connect(function(i, g) if not g and i.KeyCode == Enum.KeyCode.RightControl then Main.Visible = not Main.Visible end end)

local Ctn = UI("Frame", {Size=UDim2.new(1,-10,1,-34), Position=UDim2.new(0,5,0,30), BackgroundTransparency=1}, Main)
local function Box(s, p)
    local b = UI("Frame", {Size=s, Position=p, BackgroundColor3=Color3.fromRGB(19,22,27), ClipsDescendants=true}, Ctn)
    UI("UICorner", {CornerRadius=UDim.new(0,6)}, b); UI("UIStroke", {Color=Color3.fromRGB(35,40,48)}, b)
    local sf = UI("ScrollingFrame", {Size=UDim2.new(1,-6,1,-6), Position=UDim2.new(0,3,0,3), BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=2, AutomaticCanvasSize=2, CanvasSize=UDim2.new()}, b)
    UI("UIListLayout", {Padding=UDim.new(0,4)}, sf)
    return sf
end

local B1, B2, B3 = Box(UDim2.new(0,88,1,0), UDim2.new()), Box(UDim2.new(0,194,1,0), UDim2.new(0,93,0,0)), Box(UDim2.new(1,-292,1,0), UDim2.new(0,292,0,0))
local Tabs, Pages = {}, {}

local function Tab(n)
    local tb = UI("TextButton", {Size=UDim2.new(1,0,0,25), BackgroundColor3=Color3.fromRGB(26,29,36), Text=n, TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.GothamSemibold, TextSize=11}, B1)
    UI("UICorner", {CornerRadius=UDim.new(0,4)}, tb)
    local pg = UI("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=2, BackgroundTransparency=1, Visible=false}, B2)
    UI("UIListLayout", {Padding=UDim.new(0,4)}, pg)
    table.insert(Tabs, tb); table.insert(Pages, pg)
    tb.MouseButton1Click:Connect(function()
        for i, b in ipairs(Tabs) do b.BackgroundColor3=Color3.fromRGB(26,29,36); b.TextColor3=Color3.fromRGB(180,185,195); Pages[i].Visible=false end
        tb.BackgroundColor3=Color3.fromRGB(37,99,235); tb.TextColor3=Color3.new(1,1,1); pg.Visible=true
    end)
    if #Tabs == 1 then tb.BackgroundColor3=Color3.fromRGB(37,99,235); tb.TextColor3=Color3.new(1,1,1); pg.Visible=true end
    return pg
end

local function Toggle(pg, txt, cb)
    local on = false
    local b = UI("TextButton", {Size=UDim2.new(1,0,0,25), BackgroundColor3=Color3.fromRGB(26,29,36), Text="  "..txt.." : OFF", TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.GothamMedium, TextSize=11, TextXAlignment=0, TextTruncate=1}, pg)
    UI("UICorner", {CornerRadius=UDim.new(0,4)}, b)
    b.MouseButton1Click:Connect(function() on = not on; b.Text = "  "..txt..(on and " : ON" or " : OFF"); b.BackgroundColor3 = on and Color3.fromRGB(37,99,235) or Color3.fromRGB(26,29,36); b.TextColor3 = on and Color3.new(1,1,1) or Color3.fromRGB(180,185,195); pcall(cb, on) end)
end

local function Btn(pg, txt, cb)
    local b = UI("TextButton", {Size=UDim2.new(1,0,0,25), BackgroundColor3=Color3.fromRGB(32,36,45), Text="  "..txt, TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamMedium, TextSize=11, TextXAlignment=0, TextTruncate=1}, pg)
    UI("UICorner", {CornerRadius=UDim.new(0,4)}, b); b.MouseButton1Click:Connect(function() pcall(cb) end)
end

local function Input(pg, txt, ph, cb)
    local f = UI("Frame", {Size=UDim2.new(1,0,0,36), BackgroundColor3=Color3.fromRGB(26,29,36)}, pg)
    UI("UICorner", {CornerRadius=UDim.new(0,4)}, f)
    UI("TextLabel", {Size=UDim2.new(1,-6,0,15), Position=UDim2.new(0,4,0,2), BackgroundTransparency=1, Text=txt, TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.GothamMedium, TextSize=10, TextXAlignment=0}, f)
    local bx = UI("TextBox", {Size=UDim2.new(1,-8,0,15), Position=UDim2.new(0,4,0,18), BackgroundColor3=Color3.fromRGB(13,15,19), Text="", PlaceholderText=ph, TextColor3=Color3.new(1,1,1), Font=Enum.Font.Gotham, TextSize=10}, f)
    UI("UICorner", {CornerRadius=UDim.new(0,3)}, bx); bx.FocusLost:Connect(function(e) if e and bx.Text ~= "" then pcall(cb, bx.Text) end end)
end

local T1, T2, T3, T4 = Tab("หน้าหลัก"), Tab("ตัวละคร"), Tab("มุมมอง"), Tab("ตั้งค่า")
local afk, walkV, jumpV, spd, jmp = false, 16, 50, false, false

Toggle(T1, "ป้องกันหลุด (AFK)", function(s) afk = s; if s then task.spawn(function() while afk do task.wait(60) pcall(function() LP.Character.Humanoid.Jump = true end) end end) end end)
Btn(T1, "ดูพิกัด (XYZ)", function() local h = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if h then local c = string.format("X:%.0f Y:%.0f Z:%.0f", h.Position.X, h.Position.Y, h.Position.Z); Notify("พิกัด", c); if setclipboard then setclipboard(c) end end end)
Btn(T1, "ปลดล็อก FPS 240", function() if setfpscap then setfpscap(240) Notify("FPS", "ตั้งค่า 240 แล้ว") end end)

Toggle(T2, "วิ่งเร็ว (Speed)", function(s) spd = s; task.spawn(function() while spd do pcall(function() LP.Character.Humanoid.WalkSpeed = walkV end) task.wait(0.2) end pcall(function() LP.Character.Humanoid.WalkSpeed = 16 end) end) end)
Toggle(T2, "กระโดดสูง (Jump)", function(s) jmp = s; task.spawn(function() while jmp do pcall(function() LP.Character.Humanoid.UseJumpPower = true; LP.Character.Humanoid.JumpPower = jumpV end) task.wait(0.2) end pcall(function() LP.Character.Humanoid.JumpPower = 50 end) end) end)
Btn(T2, "รีเซ็ตตัวละคร", function() pcall(function() LP.Character:BreakJoints() end) end)

Toggle(T3, "แมพสว่าง", function(s) Lighting.Brightness = s and 2 or 1; Lighting.ClockTime = s and 14 or 12; Lighting.GlobalShadows = not s end)
Toggle(T3, "ลบหมอก", function(s) Lighting.FogEnd = s and 100000 or 1000 end)
Toggle(T3, "มุมมองกว้าง FOV", function(s) workspace.CurrentCamera.FieldOfView = s and 100 or 70 end)

Btn(T4, "รีจอยเซิร์ฟเวอร์", function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
Btn(T4, "คัดลอก JobId", function() if setclipboard then setclipboard(game.JobId) Notify("สำเร็จ", "คัดลอกแล้ว") end end)

local Stat = UI("TextLabel", {Size=UDim2.new(1,0,0,22), BackgroundColor3=Color3.fromRGB(26,29,36), Text="FPS: 60 | Ping: 0", TextColor3=Color3.fromRGB(130,180,255), Font=Enum.Font.GothamBold, TextSize=10}, B3)
UI("UICorner", {CornerRadius=UDim.new(0,4)}, Stat)
task.spawn(function() local f = 0; RunService.RenderStepped:Connect(function() f += 1 end); while Gui.Parent do local ok, p = pcall(function() return math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end); Stat.Text = string.format("FPS: %d | Ping: %d", f, ok and p or 0); f = 0; task.wait(1) end end)

Input(B3, "ความเร็ววิ่ง", "เช่น 100", function(v) local n = tonumber(v); if n then walkV = n Notify("ความเร็ว", "ตั้งค่า = "..n) end end)
Input(B3, "พลังกระโดด", "เช่น 120", function(v) local n = tonumber(v); if n then jumpV = n Notify("กระโดด", "ตั้งค่า = "..n) end end)
