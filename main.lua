-- NYEON HUB - 3-BOX UI (FIXED PART 1/2)
local URL = "https://raw." .. "githubusercontent" .. ".com/SirFask/Nyeon/refs/heads/main/main.lua"
local q = (syn and syn.queue_on_teleport) or queue_on_teleport or (fluxus and fluxus.queue_on_teleport)
if q then q('loadstring(game:HttpGet("'..URL..'?t="..os.time()))()') end

local P, UIS, TS, L, RS, ST, VU = game:GetService("Players"), game:GetService("UserInputService"), game:GetService("TweenService"), game:GetService("Lighting"), game:GetService("RunService"), game:GetService("Stats"), game:GetService("VirtualUser")
local LP = P.LocalPlayer
local Par = (gethui and gethui()) or game:GetService("CoreGui")
if Par:FindFirstChild("NyeonGUI") then Par.NyeonGUI:Destroy() end

local Conns = {}
local Gui = Instance.new("ScreenGui", Par)
Gui.Name = "NyeonGUI"; Gui.ResetOnSpawn = false; Gui.IgnoreGuiInset = true

Gui.Destroying:Connect(function()
    for _, c in ipairs(Conns) do if c then c:Disconnect() end end
end)

local function UI(c, p, par)
    local o = Instance.new(c)
    for k, v in pairs(p) do o[k] = v end
    if par then o.Parent = par end
    return o
end

local curNotify
local function Notify(t, m)
    if curNotify then curNotify:Destroy() end
    local nf = UI("Frame", {Size=UDim2.new(0,175,0,38), Position=UDim2.new(1,10,1,-46), BackgroundColor3=Color3.fromRGB(20,23,29), ZIndex=10}, Gui)
    curNotify = nf
    UI("UICorner", {CornerRadius=UDim.new(0,5)}, nf); UI("UIStroke", {Color=Color3.fromRGB(37,99,235)}, nf)
    UI("TextLabel", {Size=UDim2.new(1,-8,0,15), Position=UDim2.new(0,4,0,3), BackgroundTransparency=1, Text=t, TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamBold, TextSize=10, TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd}, nf)
    UI("TextLabel", {Size=UDim2.new(1,-8,0,15), Position=UDim2.new(0,4,0,18), BackgroundTransparency=1, Text=m, TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.Gotham, TextSize=9, TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd}, nf)
    TS:Create(nf, TweenInfo.new(0.25), {Position=UDim2.new(1,-182,1,-46)}):Play()
    task.delay(2.5, function() if nf and nf.Parent then nf:Destroy() end end)
end

local function MakeDraggable(handle, target, onClick)
    local drag, moved, dInp, dStart, sPos
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag, moved, dStart, sPos = true, false, i.Position, target.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then
                    drag = false
                    if not moved and onClick then onClick() end
                end
            end)
        end
    end)
    handle.InputChanged:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then dInp = i end
    end)
    table.insert(Conns, UIS.InputChanged:Connect(function(i)
        if i == dInp and drag then
            local d = i.Position - dStart
            if d.Magnitude > 4 then moved = true end
            target.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + d.X, sPos.Y.Scale, sPos.Y.Offset + d.Y)
        end
    end))
end

local W, H = 430, 215
local Main = UI("Frame", {Size=UDim2.new(0,W,0,H), Position=UDim2.new(0.5,0,0.5,0), AnchorPoint=Vector2.new(0.5,0.5), BackgroundColor3=Color3.fromRGB(13,15,19), Active=true, ClipsDescendants=true}, Gui)
UI("UICorner", {CornerRadius=UDim.new(0,7)}, Main); UI("UIStroke", {Color=Color3.fromRGB(45,50,60)}, Main)

local Sc = UI("UIScale", {Scale=1}, Main)
local function Fit() local v = Gui.AbsoluteSize; if v.X > 0 then Sc.Scale = math.clamp(math.min((v.X-24)/W, (v.Y-24)/H), 0.45, 1) end end
Fit(); table.insert(Conns, Gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(Fit))

local Top = UI("Frame", {Size=UDim2.new(1,0,0,25), BackgroundColor3=Color3.fromRGB(22,25,31), BorderSizePixel=0}, Main)
UI("TextLabel", {Size=UDim2.new(1,-56,1,0), Position=UDim2.new(0,8,0,0), BackgroundTransparency=1, Text="NYEON HUB | 3-BOX PRO", TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamBold, TextSize=11, TextXAlignment=Enum.TextXAlignment.Left}, Top)
MakeDraggable(Top, Main)

local min = false
local MinB = UI("TextButton", {Size=UDim2.new(0,25,0,25), Position=UDim2.new(1,-50,0,0), BackgroundTransparency=1, Text="-", TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamBold, TextSize=14}, Top)
MinB.MouseButton1Click:Connect(function() min = not min; MinB.Text = min and "+" or "-"; TS:Create(Main, TweenInfo.new(0.2), {Size=UDim2.new(0,W,0,min and 25 or H)}):Play() end)
UI("TextButton", {Size=UDim2.new(0,25,0,25), Position=UDim2.new(1,-25,0,0), BackgroundTransparency=1, Text="X", TextColor3=Color3.fromRGB(220,85,85), Font=Enum.Font.GothamBold, TextSize=11}, Top).MouseButton1Click:Connect(function() Gui:Destroy() end)
table.insert(Conns, UIS.InputBegan:Connect(function(i, g) if not g and i.KeyCode == Enum.KeyCode.RightControl then Main.Visible = not Main.Visible end end))
-- NYEON HUB - 3-BOX UI (FIXED PART 2/2)
local ToggleBubble = UI("TextButton", {Size=UDim2.new(0,38,0,38), Position=UDim2.new(1,-48,0,12), BackgroundColor3=Color3.fromRGB(37,99,235), Text="N", TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamBlack, TextSize=15, ZIndex=20, AutoButtonColor=false}, Gui)
UI("UICorner", {CornerRadius=UDim.new(1,0)}, ToggleBubble); UI("UIStroke", {Color=Color3.new(1,1,1), Thickness=1.5}, ToggleBubble)
MakeDraggable(ToggleBubble, ToggleBubble, function() Main.Visible = not Main.Visible end)

local Ctn = UI("Frame", {Size=UDim2.new(1,-10,1,-32), Position=UDim2.new(0,5,0,28), BackgroundTransparency=1}, Main)
local function MakeBox(s, p, scr)
    local b = UI("Frame", {Size=s, Position=p, BackgroundColor3=Color3.fromRGB(19,22,27), ClipsDescendants=true}, Ctn)
    UI("UICorner", {CornerRadius=UDim.new(0,5)}, b); UI("UIStroke", {Color=Color3.fromRGB(35,40,48)}, b)
    if not scr then return b end
    local sf = UI("ScrollingFrame", {Size=UDim2.new(1,-6,1,-6), Position=UDim2.new(0,3,0,3), BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=2, AutomaticCanvasSize=Enum.AutomaticSize.Y, CanvasSize=UDim2.new()}, b)
    UI("UIListLayout", {Padding=UDim.new(0,4)}, sf); UI("UIPadding", {PaddingBottom=UDim.new(0,4)}, sf); return sf
end

local B1, B2, B3 = MakeBox(UDim2.new(0,82,1,0), UDim2.new(0,0,0,0), true), MakeBox(UDim2.new(0,188,1,0), UDim2.new(0,87,0,0), false), MakeBox(UDim2.new(1,-280,1,0), UDim2.new(0,280,0,0), true)
local Tabs, Pages = {}, {}

local function Tab(n)
    local tb = UI("TextButton", {Size=UDim2.new(1,0,0,24), BackgroundColor3=Color3.fromRGB(26,29,36), Text=n, TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.GothamSemibold, TextSize=10, TextTruncate=Enum.TextTruncate.AtEnd}, B1)
    UI("UICorner", {CornerRadius=UDim.new(0,4)}, tb)
    local pg = UI("ScrollingFrame", {Size=UDim2.new(1,-6,1,-6), Position=UDim2.new(0,3,0,3), BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=2, AutomaticCanvasSize=Enum.AutomaticSize.Y, CanvasSize=UDim2.new(), Visible=false}, B2)
    UI("UIListLayout", {Padding=UDim.new(0,4)}, pg); UI("UIPadding", {PaddingBottom=UDim.new(0,6), PaddingRight=UDim.new(0,3)}, pg)
    table.insert(Tabs, tb); table.insert(Pages, pg)
    tb.MouseButton1Click:Connect(function()
        for i, b in ipairs(Tabs) do b.BackgroundColor3=Color3.fromRGB(26,29,36); b.TextColor3=Color3.fromRGB(180,185,195); Pages[i].Visible=false end
        tb.BackgroundColor3=Color3.fromRGB(37,99,235); tb.TextColor3=Color3.new(1,1,1); pg.Visible=true
    end)
    if #Tabs == 1 then tb.BackgroundColor3=Color3.fromRGB(37,99,235); tb.TextColor3=Color3.new(1,1,1); pg.Visible=true end; return pg
end

local function Toggle(pg, txt, cb)
    local on = false
    local b = UI("TextButton", {Size=UDim2.new(1,0,0,24), BackgroundColor3=Color3.fromRGB(26,29,36), Text=" "..txt.." : OFF", TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.GothamMedium, TextSize=10, TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd}, pg)
    UI("UICorner", {CornerRadius=UDim.new(0,4)}, b)
    b.MouseButton1Click:Connect(function() on = not on; b.Text = " "..txt..(on and " : ON" or " : OFF"); b.BackgroundColor3 = on and Color3.fromRGB(37,99,235) or Color3.fromRGB(26,29,36); b.TextColor3 = on and Color3.new(1,1,1) or Color3.fromRGB(180,185,195); pcall(cb, on) end)
end

local function Btn(pg, txt, cb)
    local b = UI("TextButton", {Size=UDim2.new(1,0,0,24), BackgroundColor3=Color3.fromRGB(32,36,45), Text=" "..txt, TextColor3=Color3.new(1,1,1), Font=Enum.Font.GothamMedium, TextSize=10, TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd}, pg)
    UI("UICorner", {CornerRadius=UDim.new(0,4)}, b); b.MouseButton1Click:Connect(function() pcall(cb) end)
end

local function Input(pg, txt, ph, cb)
    local f = UI("Frame", {Size=UDim2.new(1,0,0,34), BackgroundColor3=Color3.fromRGB(26,29,36)}, pg); UI("UICorner", {CornerRadius=UDim.new(0,4)}, f)
    UI("TextLabel", {Size=UDim2.new(1,-6,0,14), Position=UDim2.new(0,4,0,1), BackgroundTransparency=1, Text=txt, TextColor3=Color3.fromRGB(180,185,195), Font=Enum.Font.GothamMedium, TextSize=9, TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd}, f)
    local bx = UI("TextBox", {Size=UDim2.new(1,-8,0,15), Position=UDim2.new(0,4,0,16), BackgroundColor3=Color3.fromRGB(13,15,19), Text="", PlaceholderText=ph, TextColor3=Color3.new(1,1,1), Font=Enum.Font.Gotham, TextSize=9, ClipsDescendants=true}, f)
    UI("UICorner", {CornerRadius=UDim.new(0,3)}, bx); bx.FocusLost:Connect(function(e) if e and bx.Text ~= "" then pcall(cb, bx.Text) end end)
end

local T1, T2, T3, T4 = Tab("หน้าหลัก"), Tab("ตัวละคร"), Tab("มุมมอง"), Tab("ตั้งค่า")
local afk, walkV, jumpV, spd, jmp, infJ, flt = false, 16, 50, false, false, false, false

table.insert(Conns, LP.Idled:Connect(function()
    if afk and Gui.Parent then
        pcall(function() VU:CaptureController(); VU:ClickButton2(Vector2.new()) end)
    end
end))
Toggle(T1, "ป้องกันหลุด (AFK)", function(s) afk = s; Notify("Anti-AFK", s and "เปิดใช้งานแล้ว" or "ปิดใช้งานแล้ว") end)
Btn(T1, "ดูพิกัด (XYZ)", function() local h = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if h then local c = string.format("X:%.0f Y:%.0f Z:%.0f", h.Position.X, h.Position.Y, h.Position.Z); Notify("พิกัด", c); if setclipboard then setclipboard(c) end end end)
Btn(T1, "ก๊อปคำสั่งวาร์ป", function() local h = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if h and setclipboard then setclipboard(string.format("game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(%.1f, %.1f, %.1f)", h.Position.X, h.Position.Y, h.Position.Z)); Notify("สำเร็จ", "คัดลอกแล้ว") end end)
Btn(T1, "ปลดล็อก FPS 240", function() if setfpscap then setfpscap(240); Notify("FPS", "ตั้งค่า 240 แล้ว") end end)

Toggle(T2, "วิ่งเร็ว (Speed)", function(s) spd = s; task.spawn(function() while spd and Gui.Parent do pcall(function() LP.Character.Humanoid.WalkSpeed = walkV end); task.wait(0.2) end; pcall(function() LP.Character.Humanoid.WalkSpeed = 16 end) end) end)
Toggle(T2, "กระโดดสูง (Jump)", function(s) jmp = s; task.spawn(function() while jmp and Gui.Parent do pcall(function() LP.Character.Humanoid.UseJumpPower = true; LP.Character.Humanoid.JumpPower = jumpV end); task.wait(0.2) end; pcall(function() LP.Character.Humanoid.JumpPower = 50 end) end) end)
Toggle(T2, "กระโดดไม่จำกัด", function(s) infJ = s end)
table.insert(Conns, UIS.JumpRequest:Connect(function()
    if infJ and Gui.Parent then pcall(function() LP.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end) end
end))
Toggle(T2, "ลอยตัวกลางอากาศ", function(s) flt = s; task.spawn(function() while flt and Gui.Parent do pcall(function() local h = LP.Character.HumanoidRootPart; h.Velocity = Vector3.new(h.Velocity.X, 0.5, h.Velocity.Z) end); task.wait() end end) end)
Btn(T2, "รีเซ็ตตัวละคร", function() pcall(function() LP.Character:BreakJoints() end) end)

Toggle(T3, "แมพสว่าง", function(s) L.Brightness = s and 2 or 1; L.ClockTime = s and 14 or 12; L.GlobalShadows = not s end)
Toggle(T3, "ลบหมอก", function(s) L.FogEnd = s and 100000 or 1000 end)
Toggle(T3, "มุมมองกว้าง FOV", function(s) workspace.CurrentCamera.FieldOfView = s and 100 or 70 end)
Toggle(T3, "ซูมไกล MaxZoom", function(s) LP.CameraMaxZoomDistance = s and 1000 or 128 end)
Btn(T3, "ลดภาพลื่น (Low GFX)", function() for _, v in ipairs(workspace:GetDescendants()) do if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic elseif v:IsA("Decal") or v:IsA("Texture") then v:Destroy() end end; Notify("GFX", "ปรับภาพลื่นแล้ว") end)

Btn(T4, "รีจอยเซิร์ฟเวอร์", function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
Btn(T4, "รีโหลด UI (Reload)", function() loadstring(game:HttpGet(URL.."?t="..os.time()))() end)
Btn(T4, "คัดลอก JobId", function() if setclipboard then setclipboard(game.JobId); Notify("สำเร็จ", "คัดลอกแล้ว") end end)

local Stat = UI("TextLabel", {Size=UDim2.new(1,0,0,20), BackgroundColor3=Color3.fromRGB(26,29,36), Text="FPS: 60 | Ping: 0", TextColor3=Color3.fromRGB(130,180,255), Font=Enum.Font.GothamBold, TextSize=9}, B3); UI("UICorner", {CornerRadius=UDim.new(0,4)}, Stat)
task.spawn(function() local f = 0; local c = RS.RenderStepped:Connect(function() f += 1 end); while Gui.Parent do local ok, p = pcall(function() return math.floor(ST.Network.ServerStatsItem["Data Ping"]:GetValue()) end); Stat.Text = string.format("FPS: %d | Ping: %d", f, ok and p or 0); f = 0; task.wait(1) end; c:Disconnect() end)

Input(B3, "ความเร็ววิ่ง", "เช่น 100", function(v) local n = tonumber(v); if n then walkV = n; Notify("ความเร็ว", "ตั้งค่า = "..n) end end)
Input(B3, "พลังกระโดด", "เช่น 120", function(v) local n = tonumber(v); if n then jumpV = n; Notify("กระโดด", "ตั้งค่า = "..n) end end)
Input(B3, "แรงโน้มถ่วง", "ปกติ 196.2", function(v) local n = tonumber(v); if n then workspace.Gravity = n; Notify("Gravity", "ตั้งค่า = "..n) end end)
Notify("NYEON HUB พร้อมใช้งาน!", "กดหรือลากปุ่ม N เพื่อจัดวางได้อิสระ")
