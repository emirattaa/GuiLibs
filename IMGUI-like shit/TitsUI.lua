--[[
TitsUI / ImStyleUI v3.0 - Dear ImGui Inspired Compact GUI Library (Roblox Luau)
Tek dosya: kütüphane + Live Style Editor + Config/Flags + Watermark + Keybind List + Metrics + Demo.
Resmi Dear ImGui (Dark / Classic / Light) paleti, anlık tepki, canlı tema & DPI ölçekleme.
--]]
​local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local Players = game:GetService("Players")
​local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local IsMobile = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
​--======================================================
-- TEMALAR (Resmi Dear ImGui: Dark / Classic / Light)
--======================================================
local Themes = {
Dark = {
WindowBg = Color3.fromRGB(15, 15, 16),
ChildBg = Color3.fromRGB(19, 19, 21),
PopupBg = Color3.fromRGB(20, 20, 22),
TitleBg = Color3.fromRGB(10, 10, 11),
TitleBgActive = Color3.fromRGB(41, 74, 122),
TitleBgCollapsed = Color3.fromRGB(16, 16, 18),
MenuBarBg = Color3.fromRGB(24, 24, 27),
FrameBg = Color3.fromRGB(36, 46, 61),
FrameBgHover = Color3.fromRGB(52, 74, 104),
FrameBgActive = Color3.fromRGB(64, 96, 138),
Button = Color3.fromRGB(43, 82, 132),
ButtonHover = Color3.fromRGB(66, 130, 210),
ButtonActive = Color3.fromRGB(30, 105, 198),
Border = Color3.fromRGB(62, 62, 70),
BorderActive = Color3.fromRGB(66, 150, 250),
Accent = Color3.fromRGB(66, 150, 250),
AccentHover = Color3.fromRGB(95, 172, 255),
Header = Color3.fromRGB(45, 82, 130),
HeaderHover = Color3.fromRGB(60, 110, 175),
Text = Color3.fromRGB(240, 240, 242),
TextDim = Color3.fromRGB(145, 148, 156),
Separator = Color3.fromRGB(56, 56, 64),
Scrollbar = Color3.fromRGB(78, 78, 86),
Success = Color3.fromRGB(76, 184, 104),
Warning = Color3.fromRGB(230, 180, 54),
Error = Color3.fromRGB(218, 72, 72),
RowAlt = Color3.fromRGB(23, 24, 27),
Font = Enum.Font.Code,
FontSize = IsMobile and 13 or 12,
RowHeight = IsMobile and 22 or 18,
Padding = 5,
},
Classic = {
WindowBg = Color3.fromRGB(16, 16, 20),
ChildBg = Color3.fromRGB(21, 21, 27),
PopupBg = Color3.fromRGB(22, 22, 28),
TitleBg = Color3.fromRGB(44, 44, 70),
TitleBgActive = Color3.fromRGB(68, 68, 124),
TitleBgCollapsed = Color3.fromRGB(34, 34, 54),
MenuBarBg = Color3.fromRGB(30, 30, 44),
FrameBg = Color3.fromRGB(56, 56, 84),
FrameBgHover = Color3.fromRGB(76, 76, 116),
FrameBgActive = Color3.fromRGB(94, 94, 144),
Button = Color3.fromRGB(76, 76, 132),
ButtonHover = Color3.fromRGB(100, 100, 170),
ButtonActive = Color3.fromRGB(116, 116, 196),
Border = Color3.fromRGB(92, 92, 116),
BorderActive = Color3.fromRGB(128, 128, 210),
Accent = Color3.fromRGB(120, 120, 216),
AccentHover = Color3.fromRGB(146, 146, 238),
Header = Color3.fromRGB(70, 70, 120),
HeaderHover = Color3.fromRGB(92, 92, 156),
Text = Color3.fromRGB(236, 236, 240),
TextDim = Color3.fromRGB(154, 154, 172),
Separator = Color3.fromRGB(80, 80, 102),
Scrollbar = Color3.fromRGB(98, 98, 128),
Success = Color3.fromRGB(84, 192, 116),
Warning = Color3.fromRGB(234, 184, 66),
Error = Color3.fromRGB(222, 78, 78),
RowAlt = Color3.fromRGB(24, 24, 33),
Font = Enum.Font.Code,
FontSize = IsMobile and 13 or 12,
RowHeight = IsMobile and 22 or 18,
Padding = 5,
},
Light = {
WindowBg = Color3.fromRGB(238, 238, 240),
ChildBg = Color3.fromRGB(246, 246, 248),
PopupBg = Color3.fromRGB(248, 248, 250),
TitleBg = Color3.fromRGB(214, 214, 218),
TitleBgActive = Color3.fromRGB(186, 206, 234),
TitleBgCollapsed = Color3.fromRGB(222, 222, 226),
MenuBarBg = Color3.fromRGB(224, 224, 228),
FrameBg = Color3.fromRGB(255, 255, 255),
FrameBgHover = Color3.fromRGB(228, 238, 252),
FrameBgActive = Color3.fromRGB(204, 224, 250),
Button = Color3.fromRGB(206, 222, 244),
ButtonHover = Color3.fromRGB(176, 206, 244),
ButtonActive = Color3.fromRGB(142, 188, 244),
Border = Color3.fromRGB(176, 176, 186),
BorderActive = Color3.fromRGB(46, 126, 232),
Accent = Color3.fromRGB(46, 126, 232),
AccentHover = Color3.fromRGB(72, 146, 244),
Header = Color3.fromRGB(196, 216, 242),
HeaderHover = Color3.fromRGB(174, 202, 238),
Text = Color3.fromRGB(22, 22, 26),
TextDim = Color3.fromRGB(104, 108, 118),
Separator = Color3.fromRGB(194, 194, 204),
Scrollbar = Color3.fromRGB(168, 168, 178),
Success = Color3.fromRGB(36, 146, 72),
Warning = Color3.fromRGB(186, 132, 18),
Error = Color3.fromRGB(196, 52, 52),
RowAlt = Color3.fromRGB(230, 232, 236),
Font = Enum.Font.Code,
FontSize = IsMobile and 13 or 12,
RowHeight = IsMobile and 22 or 18,
Padding = 5,
},
}
​local Theme = {}
for k, v in pairs(Themes.Dark) do Theme[k] = v end
local CurrentThemeName = "Dark"
​-- Canlı tema bağlayıcı (tema veya renk değiştiğinde açık tüm widget'lar anında güncellenir)
local ThemeBindings = setmetatable({}, { __mode = "k" })
local ThemeCallbacks = {}
​local function Bind(inst, map)
if not inst then return inst end
ThemeBindings[inst] = ThemeBindings[inst] or {}
for prop, key in pairs(map) do
ThemeBindings[inst][prop] = key
if Theme[key] ~= nil then
inst[prop] = Theme[key]
end
end
return inst
end
​local function ApplyThemeLive()
for inst, map in pairs(ThemeBindings) do
if inst and inst.Parent then
for prop, key in pairs(map) do
if Theme[key] ~= nil then
pcall(function() inst[prop] = Theme[key] end)
end
end
end
end
for i = #ThemeCallbacks, 1, -1 do
local ok = pcall(ThemeCallbacks[i])
if not ok then table.remove(ThemeCallbacks, i) end
end
end
​--======================================================
-- YARDIMCILAR
--======================================================
local function Create(className, props, themeMap)
local inst = Instance.new(className)
for k, v in pairs(props or {}) do
if k ~= "Parent" then inst[k] = v end
end
if themeMap then Bind(inst, themeMap) end
if props and props.Parent then inst.Parent = props.Parent end
return inst
end
​local function Border(parent, keyOrColor)
local isKey = type(keyOrColor) == "string"
local stroke = Create("UIStroke", {
Parent = parent,
Color = isKey and Theme[keyOrColor] or (keyOrColor or Theme.Border),
Thickness = 1,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, isKey and { Color = keyOrColor } or { Color = "Border" })
return stroke
end
​local function RoundStep(val, step, decimals)
if step and step > 0 then val = math.floor((val / step) + 0.5) * step end
if decimals ~= nil then
local m = 10 ^ decimals
val = math.floor(val * m + 0.5) / m
end
return val
end
​local function FormatNum(val, decimals, fmt)
if fmt then
local ok, res = pcall(string.format, fmt, val)
if ok then return res end
end
if decimals and decimals > 0 then
return string.format("%." .. tostring(decimals) .. "f", val)
end
return val == math.floor(val) and tostring(math.floor(val)) or string.format("%.2f", val)
end
​local function ColorToHex(c)
return string.format(
"#%02X%02X%02X",
math.clamp(math.floor(c.R * 255 + 0.5), 0, 255),
math.clamp(math.floor(c.G * 255 + 0.5), 0, 255),
math.clamp(math.floor(c.B * 255 + 0.5), 0, 255)
)
end
​local function HexToColor(hex)
hex = tostring(hex or ""):gsub("#", ""):gsub("%s+", "")
if #hex == 6 then
local r, g, b = tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
if r and g and b then return Color3.fromRGB(r, g, b) end
end
return nil
end
​local function DisconnectAll(list)
if not list then return end
for i = #list, 1, -1 do
local c = list[i]
if c and typeof(c) == "RBXScriptConnection" then pcall(function() c:Disconnect() end) end
list[i] = nil
end
end
​--======================================================
-- CORE / CONTEXT / FLAGS / CONFIG / OVERLAYS
--======================================================
local ImUI = {}
ImUI.__index = ImUI
ImUI.Themes = Themes
ImUI.Theme = Theme
ImUI.Flags = {} -- Flag kayıtlı tüm widget'lar: ImUI.Flags["Hiz"]:Get() / :Set(v) / :OnChanged(fn)
​local ActiveDrag = nil
local RootGui = nil
local RootScale = nil
local TooltipLabel = nil
local NotifyHolder = nil
local ActiveContextMenu = nil
local WatermarkFrame, WatermarkLbl, WatermarkConn = nil, nil, nil
local KeybindOverlay, KeybindListHolder = nil, nil
local MobileToggleBtn = nil
local RegisteredKeybinds = {}
local Windows = {}
local TopZIndex = 10
local ToggleKeyCode = nil
local ToggleKeyConn = nil
local GlobalVisible = true
local CurrentDPIScale = 1
​local function CloseContextMenu()
if ActiveContextMenu and ActiveContextMenu.Parent then
ActiveContextMenu:Destroy()
end
ActiveContextMenu = nil
end
​local function EnsureRootGui()
if RootGui and RootGui.Parent then return RootGui end
​RootGui = Create("ScreenGui", {
Name = "ImStyleUI_Host",
Parent = PlayerGui,
ResetOnSpawn = false,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
​-- Paylaşılan Tooltip
TooltipLabel = Create("TextLabel", {
Parent = RootGui,
Size = UDim2.new(0, 80, 0, 18),
AutomaticSize = Enum.AutomaticSize.XY,
Text = "",
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
BorderSizePixel = 0,
Visible = false,
ZIndex = 950,
}, { BackgroundColor3 = "PopupBg", TextColor3 = "Text" })
Create("UIPadding", {
Parent = TooltipLabel,
PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2),
PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6),
})
Border(TooltipLabel, "Border")
​-- Bildirim alanı
NotifyHolder = Create("Frame", {
Parent = RootGui,
AnchorPoint = Vector2.new(1, 1),
Position = UDim2.new(1, -12, 1, -12),
Size = UDim2.new(0, 250, 1, -24),
BackgroundTransparency = 1,
ZIndex = 850,
})
Create("UIListLayout", {
Parent = NotifyHolder,
VerticalAlignment = Enum.VerticalAlignment.Bottom,
HorizontalAlignment = Enum.HorizontalAlignment.Right,
Padding = UDim.new(0, 4),
SortOrder = Enum.SortOrder.LayoutOrder,
})
​-- Sağ tık context menüsünü dışarı tıklayınca kapat
UserInputService.InputBegan:Connect(function(input)
if not ActiveContextMenu then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
local pos = input.Position
local p, s = ActiveContextMenu.AbsolutePosition, ActiveContextMenu.AbsoluteSize
if not (pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y) then
CloseContextMenu()
end
end
end)
​-- Mobil cihazlar için sürüklenebilir küçük UI aç/kapa butonu
if IsMobile then
MobileToggleBtn = Create("TextButton", {
Parent = RootGui,
Size = UDim2.new(0, 42, 0, 24),
Position = UDim2.new(0, 10, 0, 54),
Text = "UI",
Font = Theme.Font,
TextSize = 12,
BorderSizePixel = 0,
ZIndex = 980,
}, { BackgroundColor3 = "TitleBgActive", TextColor3 = "Text" })
Border(MobileToggleBtn, "BorderActive")
MobileToggleBtn.MouseButton1Click:Connect(function()
ImUI:ToggleAll()
end)
end
​return RootGui
end
​-- Sürüklenebilir mini overlay yardımcısı (Watermark & Keybind List için)
local function MakeOverlayDraggable(frame)
local dragging, dragStart, startPos = false, nil, nil
frame.InputBegan:Connect(function(i)
if ActiveDrag ~= nil then return end
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
ActiveDrag = frame; dragging = true; dragStart = i.Position; startPos = frame.Position
end
end)
UserInputService.InputChanged:Connect(function(i)
if dragging and ActiveDrag == frame and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - dragStart
frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
end
end)
UserInputService.InputEnded:Connect(function(i)
if dragging and ActiveDrag == frame and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
dragging = false; ActiveDrag = nil
end
end)
end
​local function FocusWindow(target)
if not target or not target.MainFrame or not target.MainFrame.Parent then return end
TopZIndex = TopZIndex + 2
if TopZIndex > 700 then
table.sort(Windows, function(a, b)
return (a.MainFrame and a.MainFrame.ZIndex or 0) < (b.MainFrame and b.MainFrame.ZIndex or 0)
end)
TopZIndex = 10
for _, w in ipairs(Windows) do
if w.MainFrame and w.MainFrame.Parent then
TopZIndex = TopZIndex + 2
w.MainFrame.ZIndex = TopZIndex
end
end
TopZIndex = TopZIndex + 2
end
target.MainFrame.ZIndex = TopZIndex
for _, w in ipairs(Windows) do
if w.TitleBar and w.TitleBar.Parent then
local active = (w == target)
w._focused = active
w.TitleBar.BackgroundColor3 = active and Theme.TitleBgActive or (w._collapsed and Theme.TitleBgCollapsed or Theme.TitleBg)
if w._border then w._border.Color = active and Theme.BorderActive or Theme.Border end
end
end
end
​-- Tema yönetimi (CANLI güncelleme!)
function ImUI:SetTheme(themeOrName)
local src = type(themeOrName) == "string" and Themes[themeOrName] or themeOrName
if type(src) ~= "table" then return end
if type(themeOrName) == "string" then CurrentThemeName = themeOrName end
for k, v in pairs(src) do Theme[k] = v end
ApplyThemeLive()
for _, w in ipairs(Windows) do
if w.TitleBar and w.TitleBar.Parent then
w.TitleBar.BackgroundColor3 = w._focused and Theme.TitleBgActive or (w._collapsed and Theme.TitleBgCollapsed or Theme.TitleBg)
if w._border then w._border.Color = w._focused and Theme.BorderActive or Theme.Border end
end
end
end
​function ImUI:SetThemeColor(key, color)
if Theme[key] == nil then return end
Theme[key] = color
ApplyThemeLive()
end
​function ImUI:GetTheme() return Theme, CurrentThemeName end
​-- DPI Ölçekleme (0.75 - 1.50)
function ImUI:SetDPIScale(scale)
CurrentDPIScale = math.clamp(scale or 1, 0.7, 1.5)
for _, w in ipairs(Windows) do
if w._uiScale then w._uiScale.Scale = CurrentDPIScale end
end
end
​function ImUI:GetDPIScale() return CurrentDPIScale end
​function ImUI:SetToggleKey(keyCode)
ToggleKeyCode = keyCode
if ToggleKeyConn then ToggleKeyConn:Disconnect(); ToggleKeyConn = nil end
if not keyCode or keyCode == Enum.KeyCode.Unknown then return end
ToggleKeyConn = UserInputService.InputBegan:Connect(function(input, gpe)
if not gpe and input.KeyCode == ToggleKeyCode then ImUI:ToggleAll() end
end)
end
​function ImUI:SetAllVisible(v)
GlobalVisible = v
for _, w in ipairs(Windows) do
if w.MainFrame and w.MainFrame.Parent then w.MainFrame.Visible = v end
end
end
​function ImUI:ToggleAll() ImUI:SetAllVisible(not GlobalVisible) end
​function ImUI:DestroyAll()
CloseContextMenu()
if WatermarkConn then WatermarkConn:Disconnect(); WatermarkConn = nil end
for i = #Windows, 1, -1 do
if Windows[i] and Windows[i].Destroy then Windows[i]:Destroy() end
end
table.clear(Windows)
table.clear(ImUI.Flags)
table.clear(RegisteredKeybinds)
if RootGui then
RootGui:Destroy()
RootGui, TooltipLabel, NotifyHolder, WatermarkFrame, KeybindOverlay, MobileToggleBtn = nil, nil, nil, nil, nil, nil
end
end
​--======================================================
-- WATERMARK & KEYBIND LIST OVERLAYS
--======================================================
function ImUI:SetWatermarkVisible(visible, titlePrefix)
EnsureRootGui()
if not WatermarkFrame then
WatermarkFrame = Create("Frame", {
Parent = RootGui,
Position = UDim2.new(0, 12, 0, 12),
Size = UDim2.new(0, 0, 0, 20),
AutomaticSize = Enum.AutomaticSize.X,
BorderSizePixel = 0,
ZIndex = 820,
}, { BackgroundColor3 = "WindowBg" })
Border(WatermarkFrame, "Border")
Create("Frame", { Parent = WatermarkFrame, Size = UDim2.new(1, 0, 0, 2), BorderSizePixel = 0, ZIndex = 821 }, { BackgroundColor3 = "Accent" })
WatermarkLbl = Create("TextLabel", {
Parent = WatermarkFrame,
Size = UDim2.new(0, 0, 1, 0),
AutomaticSize = Enum.AutomaticSize.X,
BackgroundTransparency = 1,
Text = titlePrefix or "TitsUI",
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
ZIndex = 821,
}, { TextColor3 = "Text" })
Create("UIPadding", { Parent = WatermarkLbl, PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7), PaddingTop = UDim.new(0, 1) })
MakeOverlayDraggable(WatermarkFrame)
​local prefix = titlePrefix or "TitsUI"
local acc, frames = 0, 0
WatermarkConn = RunService.RenderStepped:Connect(function(dt)
if not WatermarkFrame or not WatermarkFrame.Visible then return end
acc = acc + dt; frames = frames + 1
if acc >= 0.5 then
local fps = math.floor(frames / acc + 0.5)
local ping = 0
pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
WatermarkLbl.Text = string.format("%s | %d fps | %d ms | %s", prefix, fps, ping, os.date("%H:%M:%S"))
acc, frames = 0, 0
end
end)
end
WatermarkFrame.Visible = visible
end
​local function RefreshKeybindList()
if not KeybindListHolder or not KeybindListHolder.Parent then return end
for _, ch in ipairs(KeybindListHolder:GetChildren()) do
if ch:IsA("TextLabel") then ch:Destroy() end
end
local count = 0
for _, kb in ipairs(RegisteredKeybinds) do
if kb.Active and kb.Key ~= Enum.KeyCode.Unknown then
count = count + 1
Create("TextLabel", {
Parent = KeybindListHolder,
Size = UDim2.new(1, 0, 0, 16),
BackgroundTransparency = 1,
Text = string.format("%s [%s] (%s)", kb.Text, kb.Key.Name, kb.Mode),
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left,
LayoutOrder = count,
ZIndex = 822,
}, { TextColor3 = "Text" })
end
end
if count == 0 then
Create("TextLabel", {
Parent = KeybindListHolder,
Size = UDim2.new(1, 0, 0, 15),
BackgroundTransparency = 1,
Text = "(aktif tuş yok)",
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 822,
}, { TextColor3 = "TextDim" })
end
end
​function ImUI:SetKeybindListVisible(visible)
EnsureRootGui()
if not KeybindOverlay then
KeybindOverlay = Create("Frame", {
Parent = RootGui,
Position = UDim2.new(0, 12, 0, 42),
Size = UDim2.new(0, 185, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BorderSizePixel = 0,
ZIndex = 820,
}, { BackgroundColor3 = "WindowBg" })
Border(KeybindOverlay, "Border")
local Head = Create("Frame", { Parent = KeybindOverlay, Size = UDim2.new(1, 0, 0, 18), BorderSizePixel = 0, ZIndex = 821 }, { BackgroundColor3 = "TitleBgActive" })
Create("TextLabel", {
Parent = Head, Size = UDim2.new(1, -8, 1, 0), Position = UDim2.new(0, 5, 0, 0), BackgroundTransparency = 1,
Text = "Keybinds", Font = Theme.Font, TextSize = Theme.FontSize - 1, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 822,
}, { TextColor3 = "Text" })
KeybindListHolder = Create("Frame", {
Parent = KeybindOverlay, Position = UDim2.new(0, 0, 0, 18), Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 821,
})
Create("UIListLayout", { Parent = KeybindListHolder, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = KeybindListHolder, PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) })
MakeOverlayDraggable(KeybindOverlay)
end
KeybindOverlay.Visible = visible
RefreshKeybindList()
end
​--======================================================
-- CONFIG / FLAGS SİSTEMİ (JSON Export/Import + Dosya Kaydet/Yükle)
--======================================================
local function RegisterFlag(flag, ctrl)
if not flag or flag == "" then return ctrl end
ImUI.Flags[flag] = ctrl
return ctrl
end
​function ImUI:ExportConfig()
local data = {}
for flag, ctrl in pairs(ImUI.Flags) do
if ctrl and ctrl.Get then
local v = ctrl.Get()
local t = typeof(v)
if t == "Color3" then
data[flag] = { __t = "Color3", v = ColorToHex(v) }
elseif t == "Vector3" then
data[flag] = { __t = "Vector3", x = v.X, y = v.Y, z = v.Z }
elseif t == "EnumItem" then
data[flag] = { __t = "KeyCode", v = v.Name }
elseif type(v) == "boolean" or type(v) == "number" or type(v) == "string" or type(v) == "table" then
data[flag] = v
end
end
end
return HttpService:JSONEncode(data)
end
​function ImUI:ImportConfig(jsonStr)
local ok, data = pcall(function() return HttpService:JSONDecode(jsonStr) end)
if not ok or type(data) ~= "table" then return false, "Geçersiz JSON" end
for flag, raw in pairs(data) do
local ctrl = ImUI.Flags[flag]
if ctrl and ctrl.Set then
if type(raw) == "table" and raw.__t == "Color3" then
local c = HexToColor(raw.v)
if c then ctrl.Set(c) end
elseif type(raw) == "table" and raw.__t == "Vector3" then
ctrl.Set(Vector3.new(raw.x or 0, raw.y or 0, raw.z or 0))
elseif type(raw) == "table" and raw.__t == "KeyCode" then
local kc = Enum.KeyCode[raw.v]
if kc then ctrl.Set(kc) end
else
pcall(ctrl.Set, raw)
end
end
end
return true
end
​function ImUI:SaveConfig(name)
name = (name or "default"):gsub("[^%w_%-]", "")
local json = ImUI:ExportConfig()
if type(writefile) == "function" then
if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("TitsUI_Configs") then
pcall(makefolder, "TitsUI_Configs")
end
local ok, err = pcall(writefile, "TitsUI_Configs/" .. name .. ".json", json)
return ok, ok and json or err
end
return false, json
end
​function ImUI:LoadConfig(name)
name = (name or "default"):gsub("[^%w_%-]", "")
if type(readfile) == "function" and type(isfile) == "function" then
local path = "TitsUI_Configs/" .. name .. ".json"
if isfile(path) then
return ImUI:ImportConfig(readfile(path))
end
return false, "Config bulunamadı"
end
return false, "Dosya sistemi yok (ImportConfig kullan)"
end
​--======================================================
-- SAĞ TIK CONTEXT MENU (ImGui::BeginPopupContextItem)
--======================================================
function ImUI:AddContextMenu(target, items)
if type(target) == "table" and target.Instance then target = target.Instance end
if not target or not target:IsA("GuiObject") then return end
EnsureRootGui()
​target.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton2 then return end
CloseContextMenu()
local list = type(items) == "function" and items() or items
if not list or #list == 0 then return end
​local Menu = Create("Frame", {
Parent = RootGui,
Position = UDim2.new(0, input.Position.X + 2, 0, input.Position.Y + 2),
Size = UDim2.new(0, 145, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BorderSizePixel = 0,
ZIndex = 940,
}, { BackgroundColor3 = "PopupBg" })
Border(Menu, "Border")
Create("UIListLayout", { Parent = Menu, SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = Menu, PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2) })
ActiveContextMenu = Menu
​for idx, it in ipairs(list) do
if it == "-" or it.Separator then
local W = Create("Frame", { Parent = Menu, Size = UDim2.new(1, 0, 0, 5), BackgroundTransparency = 1, LayoutOrder = idx, ZIndex = 941 })
Create("Frame", { Parent = W, Size = UDim2.new(1, -8, 0, 1), Position = UDim2.new(0, 4, 0.5, 0), BorderSizePixel = 0, ZIndex = 942 }, { BackgroundColor3 = "Separator" })
else
local B = Create("TextButton", {
Parent = Menu,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
Text = "  " .. tostring(it.Text or ""),
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
BorderSizePixel = 0,
AutoButtonColor = false,
LayoutOrder = idx,
ZIndex = 941,
}, { BackgroundColor3 = "PopupBg", TextColor3 = "Text" })
B.MouseEnter:Connect(function() B.BackgroundColor3 = Theme.Header end)
B.MouseLeave:Connect(function() B.BackgroundColor3 = Theme.PopupBg end)
B.MouseButton1Click:Connect(function()
CloseContextMenu()
if it.Callback then it.Callback() end
end)
end
end
end)
end
​--======================================================
-- İÇ YARDIMCILAR (Konteyner / Widget Kaydı / Arama Filtresi)
--======================================================
function ImUI:_track(conn)
if self._connections and conn then table.insert(self._connections, conn) end
return conn
end
​function ImUI:_next() self._order = self._order + 1; return self._order end
​function ImUI:_registerSearch(label, inst)
if self._window and self._window._searchItems and inst and label then
table.insert(self._window._searchItems, { Text = tostring(label):lower(), Instance = inst })
end
end
​function ImUI:_spawnContainer(contentFrame)
return setmetatable({
ScreenGui = self.ScreenGui,
MainFrame = self.MainFrame,
Content = contentFrame,
_order = 0,
_connections = self._connections,
_window = self._window or self,
}, ImUI)
end
​--======================================================
-- BİLDİRİM (Toast Notification)
--======================================================
function ImUI:Notify(config)
config = config or {}
EnsureRootGui()
local title = config.Title or "Bildirim"
local msg = config.Text or config.Message or ""
local duration = config.Duration or 3
local kind = (config.Type or "Info"):lower()
local accent = kind == "success" and Theme.Success or (kind == "warn" or kind == "warning") and Theme.Warning or kind == "error" and Theme.Error or Theme.Accent
​local Card = Create("Frame", {
Parent = NotifyHolder,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BorderSizePixel = 0,
ZIndex = 860,
}, { BackgroundColor3 = "PopupBg" })
Border(Card, "Border")
Create("Frame", { Parent = Card, Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = accent, BorderSizePixel = 0, ZIndex = 862 })
​local Inner = Create("Frame", {
Parent = Card, Size = UDim2.new(1, -10, 0, 0), Position = UDim2.new(0, 8, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 861,
})
Create("UIListLayout", { Parent = Inner, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = Inner, PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 5), PaddingRight = UDim.new(0, 6) })
​Create("TextLabel", {
Parent = Inner, Size = UDim2.new(1, 0, 0, 14), BackgroundTransparency = 1,
Text = title, TextColor3 = accent, Font = Theme.Font, TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, ZIndex = 862,
})
if msg ~= "" then
Create("TextLabel", {
Parent = Inner, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1, Text = tostring(msg), Font = Theme.Font,
TextSize = Theme.FontSize - 1, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, ZIndex = 862,
}, { TextColor3 = "Text" })
end
​task.delay(duration, function()
if Card and Card.Parent then Card:Destroy() end
end)
return Card
end
​--======================================================
-- PENCERE (ImGui::Begin)
--======================================================
function ImUI:CreateWindow(config)
config = config or {}
local title = config.Title or "Window"
local w = config.Width or (IsMobile and 230 or 260)
local h = config.Height or (IsMobile and 270 or 300)
local noClose = config.NoClose or false
local noResize = config.NoResize or false
local noCollapse = config.NoCollapse or false
local noMove = config.NoMove or false
​local ScreenGui = EnsureRootGui()
local conns = {}
local cascade = (#Windows % 6) * 22
local startPos = config.Position or UDim2.new(0.5, -w / 2 + cascade, 0.5, -h / 2 + cascade)
​local MainFrame = Create("Frame", {
Name = "ImWindow_" .. title:gsub("[^%w_]", ""),
Parent = ScreenGui,
Size = UDim2.new(0, w, 0, h),
Position = startPos,
BorderSizePixel = 0,
ClipsDescendants = true,
ZIndex = TopZIndex + 2,
}, { BackgroundColor3 = "WindowBg" })
local MainBorder = Border(MainFrame, "BorderActive")
local UIScaleObj = Create("UIScale", { Parent = MainFrame, Scale = CurrentDPIScale })
​local titleBarH = IsMobile and 22 or 19
local TitleBar = Create("Frame", {
Parent = MainFrame,
Size = UDim2.new(1, 0, 0, titleBarH),
BackgroundColor3 = Theme.TitleBgActive,
BorderSizePixel = 0,
ZIndex = 2,
})
Create("Frame", {
Parent = TitleBar, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1),
BorderSizePixel = 0, ZIndex = 3,
}, { BackgroundColor3 = "Border" })
​local CollapseBtn = Create("TextButton", {
Parent = TitleBar, Size = UDim2.new(0, 17, 1, 0), Position = UDim2.new(0, 2, 0, 0),
BackgroundTransparency = 1, Text = "▾", Font = Theme.Font, TextSize = Theme.FontSize,
Visible = not noCollapse, ZIndex = 3,
}, { TextColor3 = "Text" })
local TitleLabel = Create("TextLabel", {
Parent = TitleBar,
Size = UDim2.new(1, noCollapse and -24 or -40, 1, 0),
Position = UDim2.new(0, noCollapse and 6 or 19, 0, 0),
BackgroundTransparency = 1, Text = title, Font = Theme.Font, TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
}, { TextColor3 = "Text" })
local CloseBtn = Create("TextButton", {
Parent = TitleBar, Size = UDim2.new(0, 17, 1, -2), Position = UDim2.new(1, -18, 0, 1),
BackgroundTransparency = 1, Text = "x", Font = Theme.Font, TextSize = Theme.FontSize,
BorderSizePixel = 0, AutoButtonColor = false, Visible = not noClose, ZIndex = 3,
}, { BackgroundColor3 = "Error", TextColor3 = "Text" })
​local menuBarH, searchBarH, statusBarH = 0, 0, 0
local Content = Create("ScrollingFrame", {
Parent = MainFrame,
Size = UDim2.new(1, -4, 1, -(titleBarH + 2)),
Position = UDim2.new(0, 2, 0, titleBarH + 1),
BackgroundTransparency = 1, BorderSizePixel = 0,
ScrollBarThickness = IsMobile and 4 or 3,
CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
ZIndex = 2,
}, { ScrollBarImageColor3 = "Scrollbar" })
Create("UIListLayout", { Parent = Content, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", {
Parent = Content,
PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 10),
PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 5),
})
​local function updateBounds()
local topY = titleBarH + menuBarH + searchBarH + 1
Content.Position = UDim2.new(0, 2, 0, topY)
Content.Size = UDim2.new(1, -4, 1, -(topY + statusBarH + 1))
end
​local ResizeHandle = Create("TextButton", {
Parent = MainFrame,
Size = UDim2.new(0, IsMobile and 18 or 14, 0, IsMobile and 18 or 14),
Position = UDim2.new(1, -(IsMobile and 18 or 14), 1, -(IsMobile and 18 or 14)),
BackgroundTransparency = 1, Text = "◢", Font = Theme.Font, TextSize = IsMobile and 14 or 10,
Visible = not noResize, ZIndex = 10,
}, { TextColor3 = "Border" })
​local win = setmetatable({
ScreenGui = ScreenGui, MainFrame = MainFrame, TitleBar = TitleBar,
TitleLabel = TitleLabel, Content = Content, _order = 0, _connections = conns,
_border = MainBorder, _uiScale = UIScaleObj, _collapsed = false, _expandedH = h,
_focused = true, _searchItems = {},
}, ImUI)
win._window = win
table.insert(Windows, win)
FocusWindow(win)
​table.insert(conns, MainFrame.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then FocusWindow(win) end
end))
table.insert(conns, CloseBtn.MouseEnter:Connect(function() CloseBtn.BackgroundTransparency = 0 end))
table.insert(conns, CloseBtn.MouseLeave:Connect(function() CloseBtn.BackgroundTransparency = 1 end))
table.insert(conns, CloseBtn.MouseButton1Click:Connect(function()
if config.OnClose then config.OnClose(win) end
win:Destroy()
end))
​local function setCollapsed(state)
if noCollapse then return end
win._collapsed = state
CollapseBtn.Text = state and "▸" or "▾"
Content.Visible = not state
if win._menuBar then win._menuBar.Visible = not state end
if win._searchBar then win._searchBar.Visible = not state end
if win._statusBar then win._statusBar.Visible = not state end
ResizeHandle.Visible = (not noResize) and (not state)
MainFrame.Size = UDim2.new(0, MainFrame.AbsoluteSize.X / CurrentDPIScale, 0, state and titleBarH or win._expandedH)
end
table.insert(conns, CollapseBtn.MouseButton1Click:Connect(function() setCollapsed(not win._collapsed) end))
​local dragging, dragStart, startPosDrag = false, nil, nil
local resizing, resizeStart, sizeStart = false, nil, nil
local lastClick = 0
local MIN_W, MIN_H = config.MinWidth or 160, config.MinHeight or 80
​table.insert(conns, TitleBar.InputBegan:Connect(function(i)
if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
FocusWindow(win)
local now = os.clock()
if (now - lastClick) < 0.28 and not noCollapse then lastClick = 0; setCollapsed(not win._collapsed); return end
lastClick = now
if noMove or ActiveDrag ~= nil then return end
ActiveDrag = TitleBar; dragging = true; dragStart = i.Position; startPosDrag = MainFrame.Position
end))
​table.insert(conns, ResizeHandle.MouseEnter:Connect(function() ResizeHandle.TextColor3 = Theme.Accent end))
table.insert(conns, ResizeHandle.MouseLeave:Connect(function() if not resizing then ResizeHandle.TextColor3 = Theme.Border end end))
table.insert(conns, ResizeHandle.InputBegan:Connect(function(i)
if noResize or win._collapsed or ActiveDrag ~= nil then return end
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
FocusWindow(win)
ActiveDrag = ResizeHandle; resizing = true; resizeStart = i.Position; sizeStart = MainFrame.Size
ResizeHandle.TextColor3 = Theme.AccentHover
end
end))
​table.insert(conns, UserInputService.InputChanged:Connect(function(i)
if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
if dragging and ActiveDrag == TitleBar then
local d = i.Position - dragStart
MainFrame.Position = UDim2.new(startPosDrag.X.Scale, startPosDrag.X.Offset + d.X, startPosDrag.Y.Scale, startPosDrag.Y.Offset + d.Y)
elseif resizing and ActiveDrag == ResizeHandle then
local d = (i.Position - resizeStart) / CurrentDPIScale
local nw, nh = math.max(MIN_W, sizeStart.X.Offset + d.X), math.max(MIN_H, sizeStart.Y.Offset + d.Y)
MainFrame.Size = UDim2.new(0, nw, 0, nh)
if not win._collapsed then win._expandedH = nh end
end
end))
​table.insert(conns, UserInputService.InputEnded:Connect(function(i)
if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
if dragging and ActiveDrag == TitleBar then dragging = false; ActiveDrag = nil end
if resizing and ActiveDrag == ResizeHandle then resizing = false; ActiveDrag = nil; ResizeHandle.TextColor3 = Theme.Border end
end))
​function win:SetTitle(t) TitleLabel.Text = tostring(t) end
function win:SetVisible(v) MainFrame.Visible = v; if v then FocusWindow(win) end end
function win:Toggle() win:SetVisible(not MainFrame.Visible) end
function win:SetCollapsed(s) setCollapsed(s) end
function win:SetSize(nw, nh) win._expandedH = nh; MainFrame.Size = UDim2.new(0, nw, 0, win._collapsed and titleBarH or nh) end
function win:SetPosition(x, y) MainFrame.Position = typeof(x) == "UDim2" and x or UDim2.new(0, x, 0, y) end
function win:Focus() FocusWindow(win) end
​-- Canlı Arama Çubuğu (penceredeki tüm widget'ları anlık filtreler)
function win:AddSearchBar(placeholder)
if win._searchBar then return win._searchBar end
searchBarH = 21
local SBar = Create("Frame", {
Parent = MainFrame, Size = UDim2.new(1, 0, 0, searchBarH),
Position = UDim2.new(0, 0, 0, titleBarH + menuBarH), BorderSizePixel = 0, ZIndex = 15,
}, { BackgroundColor3 = "MenuBarBg" })
Create("Frame", { Parent = SBar, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BorderSizePixel = 0, ZIndex = 16 }, { BackgroundColor3 = "Border" })
local Box = Create("TextBox", {
Parent = SBar, Size = UDim2.new(1, -8, 1, -4), Position = UDim2.new(0, 4, 0, 2),
Text = "", PlaceholderText = placeholder or "Ara...", Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, BorderSizePixel = 0, ZIndex = 16,
}, { BackgroundColor3 = "WindowBg", TextColor3 = "Text", PlaceholderColor3 = "TextDim" })
Create("UIPadding", { Parent = Box, PaddingLeft = UDim.new(0, 5) })
Box:GetPropertyChangedSignal("Text"):Connect(function()
local q = Box.Text:lower()
for _, it in ipairs(win._searchItems) do
if it.Instance and it.Instance.Parent then
it.Instance.Visible = (q == "" or it.Text:find(q, 1, true) ~= nil)
end
end
end)
win._searchBar = SBar
updateBounds()
return Box
end
​-- ImGui::BeginMenuBar
function win:AddMenuBar()
if win._menuBar then return win._menuBarApi end
menuBarH = IsMobile and 20 or 18
local Bar = Create("Frame", {
Parent = MainFrame, Size = UDim2.new(1, 0, 0, menuBarH),
Position = UDim2.new(0, 0, 0, titleBarH), BorderSizePixel = 0, ZIndex = 20,
}, { BackgroundColor3 = "MenuBarBg" })
Create("UIListLayout", { Parent = Bar, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = Bar, PaddingLeft = UDim.new(0, 4) })
Create("Frame", { Parent = Bar, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BorderSizePixel = 0, ZIndex = 21 }, { BackgroundColor3 = "Border" })
win._menuBar = Bar
if win._searchBar then win._searchBar.Position = UDim2.new(0, 0, 0, titleBarH + menuBarH) end
updateBounds()
​local openMenu = nil
local function closeMenus() if openMenu then openMenu.Visible = false; openMenu = nil end end
​win:_track(UserInputService.InputBegan:Connect(function(i)
if not openMenu then return end
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
local pos = i.Position
local function inside(f)
local p, s = f.AbsolutePosition, f.AbsoluteSize
return pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y
end
if not inside(openMenu) and not inside(Bar) then closeMenus() end
end
end))
​local api, order = {}, 0
function api:AddMenu(label)
order = order + 1
local Btn = Create("TextButton", {
Parent = Bar, Size = UDim2.new(0, math.max(38, #label * 7 + 12), 1, -1),
Text = label, Font = Theme.Font, TextSize = Theme.FontSize - 1, BorderSizePixel = 0,
AutoButtonColor = false, LayoutOrder = order, ZIndex = 22,
}, { BackgroundColor3 = "MenuBarBg", TextColor3 = "Text" })
local Drop = Create("Frame", {
Parent = ScreenGui, Size = UDim2.new(0, 158, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
BorderSizePixel = 0, Visible = false, ZIndex = 880,
}, { BackgroundColor3 = "PopupBg" })
Border(Drop, "Border")
Create("UIListLayout", { Parent = Drop, SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = Drop, PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2) })
​win:_track(Btn.MouseEnter:Connect(function()
Btn.BackgroundColor3 = Theme.Header
if openMenu and openMenu ~= Drop then
openMenu.Visible = false
Drop.Position = UDim2.new(0, Btn.AbsolutePosition.X, 0, Btn.AbsolutePosition.Y + menuBarH * CurrentDPIScale)
Drop.Visible = true
openMenu = Drop
end
end))
win:_track(Btn.MouseLeave:Connect(function() Btn.BackgroundColor3 = Theme.MenuBarBg end))
win:_track(Btn.MouseButton1Click:Connect(function()
if openMenu == Drop then closeMenus()
else
closeMenus()
Drop.Position = UDim2.new(0, Btn.AbsolutePosition.X, 0, Btn.AbsolutePosition.Y + menuBarH * CurrentDPIScale)
Drop.Visible = true
openMenu = Drop
end
end))
win:_track(MainFrame.Destroying:Connect(function() if Drop and Drop.Parent then Drop:Destroy() end end))
​local m, mOrder = {}, 0
function m:AddItem(text, cb, shortcut)
mOrder = mOrder + 1
local It = Create("TextButton", {
Parent = Drop, Size = UDim2.new(1, 0, 0, Theme.RowHeight), Text = "",
BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = mOrder, ZIndex = 881,
}, { BackgroundColor3 = "PopupBg" })
Create("TextLabel", {
Parent = It, Size = UDim2.new(1, shortcut and -50 or -10, 1, 0), Position = UDim2.new(0, 7, 0, 0),
BackgroundTransparency = 1, Text = text, Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 882,
}, { TextColor3 = "Text" })
if shortcut then
Create("TextLabel", {
Parent = It, Size = UDim2.new(0, 46, 1, 0), Position = UDim2.new(1, -50, 0, 0),
BackgroundTransparency = 1, Text = shortcut, Font = Theme.Font, TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 882,
}, { TextColor3 = "TextDim" })
end
It.MouseEnter:Connect(function() It.BackgroundColor3 = Theme.Header end)
It.MouseLeave:Connect(function() It.BackgroundColor3 = Theme.PopupBg end)
It.MouseButton1Click:Connect(function() closeMenus(); if cb then cb() end end)
return It
end
function m:AddCheckbox(text, default, cb)
mOrder = mOrder + 1
local st = default or false
local It = Create("TextButton", {
Parent = Drop, Size = UDim2.new(1, 0, 0, Theme.RowHeight), Text = "",
BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = mOrder, ZIndex = 881,
}, { BackgroundColor3 = "PopupBg" })
local Chk = Create("TextLabel", {
Parent = It, Size = UDim2.new(0, 15, 1, 0), Position = UDim2.new(0, 4, 0, 0),
BackgroundTransparency = 1, Text = st and "✓" or "", Font = Theme.Font, TextSize = Theme.FontSize - 1, ZIndex = 882,
}, { TextColor3 = "Accent" })
Create("TextLabel", {
Parent = It, Size = UDim2.new(1, -22, 1, 0), Position = UDim2.new(0, 19, 0, 0),
BackgroundTransparency = 1, Text = text, Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 882,
}, { TextColor3 = "Text" })
It.MouseEnter:Connect(function() It.BackgroundColor3 = Theme.Header end)
It.MouseLeave:Connect(function() It.BackgroundColor3 = Theme.PopupBg end)
It.MouseButton1Click:Connect(function() st = not st; Chk.Text = st and "✓" or ""; if cb then cb(st) end end)
return { Set = function(v) st = v; Chk.Text = v and "✓" or "" end, Get = function() return st end }
end
function m:AddSeparator()
mOrder = mOrder + 1
local W = Create("Frame", { Parent = Drop, Size = UDim2.new(1, 0, 0, 5), BackgroundTransparency = 1, LayoutOrder = mOrder, ZIndex = 881 })
Create("Frame", { Parent = W, Size = UDim2.new(1, -8, 0, 1), Position = UDim2.new(0, 4, 0.5, 0), BorderSizePixel = 0, ZIndex = 882 }, { BackgroundColor3 = "Separator" })
end
return m
end
win._menuBarApi = api
return api
end
​function win:SetStatus(text)
if not win._statusBar then
statusBarH = 17
local Bar = Create("Frame", {
Parent = MainFrame, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, statusBarH), BorderSizePixel = 0, ZIndex = 4,
}, { BackgroundColor3 = "MenuBarBg" })
Create("Frame", { Parent = Bar, Size = UDim2.new(1, 0, 0, 1), BorderSizePixel = 0, ZIndex = 5 }, { BackgroundColor3 = "Border" })
win._statusLabel = Create("TextLabel", {
Parent = Bar, Size = UDim2.new(1, -20, 1, 0), Position = UDim2.new(0, 6, 0, 0),
BackgroundTransparency = 1, Text = tostring(text or ""), Font = Theme.Font,
TextSize = Theme.FontSize - 2, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5,
}, { TextColor3 = "TextDim" })
win._statusBar = Bar
updateBounds()
else
win._statusLabel.Text = tostring(text or "")
end
end
​function win:Destroy()
DisconnectAll(conns)
for i, item in ipairs(Windows) do
if item == win then table.remove(Windows, i); break end
end
if MainFrame and MainFrame.Parent then MainFrame:Destroy() end
end
​table.insert(conns, MainFrame.Destroying:Connect(function() DisconnectAll(conns) end))
return win
end
​--======================================================
-- LAYOUT (Row / Child / CollapsingHeader / TreeNode / TabBar)
--======================================================
function ImUI:AddRow(config)
config = config or {}
local Row = Create("Frame", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, config.Height or Theme.RowHeight),
BackgroundTransparency = 1, LayoutOrder = self:_next(),
})
Create("UIListLayout", {
Parent = Row, FillDirection = Enum.FillDirection.Horizontal,
VerticalAlignment = Enum.VerticalAlignment.Center,
Padding = UDim.new(0, config.Padding or 4), SortOrder = Enum.SortOrder.LayoutOrder,
})
local obj = self:_spawnContainer(Row)
obj._isRow = true
return obj
end
​function ImUI:AddChild(config)
config = config or {}
local Child = Create("ScrollingFrame", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, config.Height or 100),
BorderSizePixel = 0, ScrollBarThickness = 3,
CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
LayoutOrder = self:_next(),
}, { BackgroundColor3 = "ChildBg", ScrollBarImageColor3 = "Scrollbar" })
if config.Border ~= false then Border(Child, "Border") end
Create("UIListLayout", { Parent = Child, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = Child, PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 5) })
return self:_spawnContainer(Child)
end
​function ImUI:AddCollapsingHeader(config)
config = config or {}
local open = config.DefaultOpen or false
local Holder = Create("Frame", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1, ClipsDescendants = true,
LayoutOrder = self:_next(), AutomaticSize = Enum.AutomaticSize.Y,
})
local Btn = Create("TextButton", {
Parent = Holder, Size = UDim2.new(1, 0, 0, Theme.RowHeight),
Text = "", BorderSizePixel = 0, AutoButtonColor = false,
}, { BackgroundColor3 = "Header" })
Border(Btn, "Border")
local Arrow = Create("TextLabel", {
Parent = Btn, Size = UDim2.new(0, 15, 1, 0), Position = UDim2.new(0, 3, 0, 0),
Rotation = open and 90 or 0, BackgroundTransparency = 1, Text = "▸",
Font = Theme.Font, TextSize = Theme.FontSize,
}, { TextColor3 = "Text" })
Create("TextLabel", {
Parent = Btn, Size = UDim2.new(1, -20, 1, 0), Position = UDim2.new(0, 18, 0, 0),
BackgroundTransparency = 1, Text = config.Text or "Header", Font = Theme.Font,
TextSize = Theme.FontSize, TextXAlignment = Enum.TextXAlignment.Left,
}, { TextColor3 = "Text" })
local Sub = Create("Frame", {
Parent = Holder, Size = UDim2.new(1, -4, 0, 0), Position = UDim2.new(0, 2, 0, Theme.RowHeight + 3),
BackgroundTransparency = 1, Visible = open, AutomaticSize = Enum.AutomaticSize.Y,
})
Create("UIListLayout", { Parent = Sub, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = Sub, PaddingBottom = UDim.new(0, 3) })
​Btn.MouseEnter:Connect(function() Btn.BackgroundColor3 = Theme.HeaderHover end)
Btn.MouseLeave:Connect(function() Btn.BackgroundColor3 = Theme.Header end)
Btn.MouseButton1Click:Connect(function() open = not open; Sub.Visible = open; Arrow.Rotation = open and 90 or 0 end)
self:_registerSearch(config.Text, Holder)
return self:_spawnContainer(Sub)
end
​function ImUI:AddTreeNode(config)
config = config or {}
local open = config.DefaultOpen or false
local Holder = Create("Frame", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1, ClipsDescendants = true,
LayoutOrder = self:_next(), AutomaticSize = Enum.AutomaticSize.Y,
})
local Btn = Create("TextButton", {
Parent = Holder, Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1, Text = "", BorderSizePixel = 0, AutoButtonColor = false,
}, { BackgroundColor3 = "FrameBgHover" })
local Arrow = Create("TextLabel", {
Parent = Btn, Size = UDim2.new(0, 14, 1, 0), Position = UDim2.new(0, 2, 0, 0),
Rotation = open and 90 or 0, BackgroundTransparency = 1, Text = "▸",
Font = Theme.Font, TextSize = Theme.FontSize,
}, { TextColor3 = "TextDim" })
Create("TextLabel", {
Parent = Btn, Size = UDim2.new(1, -18, 1, 0), Position = UDim2.new(0, 16, 0, 0),
BackgroundTransparency = 1, Text = config.Text or "Node", Font = Theme.Font,
TextSize = Theme.FontSize, TextXAlignment = Enum.TextXAlignment.Left,
}, { TextColor3 = "Text" })
local SubWrap = Create("Frame", {
Parent = Holder, Size = UDim2.new(1, 0, 0, 0), Position = UDim2.new(0, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1, Visible = open, AutomaticSize = Enum.AutomaticSize.Y,
})
Create("Frame", { Parent = SubWrap, Size = UDim2.new(0, 1, 1, -4), Position = UDim2.new(0, 7, 0, 2), BorderSizePixel = 0 }, { BackgroundColor3 = "Separator" })
local Sub = Create("Frame", {
Parent = SubWrap, Size = UDim2.new(1, -12, 0, 0), Position = UDim2.new(0, 12, 0, 0),
BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
})
Create("UIListLayout", { Parent = Sub, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = Sub, PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 3) })
​Btn.MouseEnter:Connect(function() Btn.BackgroundTransparency = 0 end)
Btn.MouseLeave:Connect(function() Btn.BackgroundTransparency = 1 end)
Btn.MouseButton1Click:Connect(function() open = not open; SubWrap.Visible = open; Arrow.Rotation = open and 90 or 0 end)
self:_registerSearch(config.Text, Holder)
return self:_spawnContainer(Sub)
end
​function ImUI:AddTabBar(tabNames)
tabNames = tabNames or {}
local Holder = Create("Frame", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1, LayoutOrder = self:_next(), AutomaticSize = Enum.AutomaticSize.Y,
})
local HeaderArea = Create("Frame", { Parent = Holder, Size = UDim2.new(1, 0, 0, Theme.RowHeight + 2), BackgroundTransparency = 1 })
local TabButtons = Create("Frame", { Parent = HeaderArea, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1 })
Create("UIListLayout", { Parent = TabButtons, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder })
Create("Frame", { Parent = HeaderArea, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BorderSizePixel = 0 }, { BackgroundColor3 = "Header" })
local Underline = Create("Frame", { Parent = HeaderArea, Size = UDim2.new(0, 0, 0, 2), Position = UDim2.new(0, 0, 1, -2), BorderSizePixel = 0, ZIndex = 3 }, { BackgroundColor3 = "Accent" })
local PagesHolder = Create("Frame", { Parent = Holder, Size = UDim2.new(1, 0, 0, 0), Position = UDim2.new(0, 0, 0, Theme.RowHeight + 4), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y })
​local tabs, count, activeName = {}, 0, nil
local function refreshTabs()
for n, t in pairs(tabs) do
local sel = (n == activeName)
t.Page.Visible = sel
t.Button.BackgroundColor3 = sel and Theme.Header or Theme.FrameBg
t.Button.TextColor3 = sel and Theme.Text or Theme.TextDim
end
end
table.insert(ThemeCallbacks, refreshTabs)
​local function selectTab(name)
if not tabs[name] then return end
activeName = name
refreshTabs()
local btn = tabs[name].Button
task.defer(function()
if btn and btn.Parent then
Underline.Size = UDim2.new(0, btn.AbsoluteSize.X / CurrentDPIScale, 0, 2)
Underline.Position = UDim2.new(0, (btn.AbsolutePosition.X - HeaderArea.AbsolutePosition.X) / CurrentDPIScale, 1, -2)
end
end)
end
​local function addTab(name)
count = count + 1
local first = (count == 1)
local Btn = Create("TextButton", {
Parent = TabButtons, Size = UDim2.new(0, math.max(46, #name * 7 + 12), 1, 0),
BackgroundColor3 = first and Theme.Header or Theme.FrameBg, Text = name,
TextColor3 = first and Theme.Text or Theme.TextDim, Font = Theme.Font,
TextSize = Theme.FontSize - 1, BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = count,
})
local Page = Create("Frame", {
Parent = PagesHolder, Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1,
Visible = first, AutomaticSize = Enum.AutomaticSize.Y,
})
Create("UIListLayout", { Parent = Page, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder })
local obj = self:_spawnContainer(Page)
tabs[name] = { Button = Btn, Page = Page, Obj = obj }
Btn.MouseButton1Click:Connect(function() selectTab(name) end)
if first then selectTab(name) end
return obj
end
​for _, n in ipairs(tabNames) do addTab(n) end
return { Tab = function(n) return tabs[n] and tabs[n].Obj end, AddTab = addTab, Select = selectTab, GetActive = function() return activeName end }
end
​--======================================================
-- METİN & AYIRICILAR
--======================================================
function ImUI:AddSeparatorText(text)
local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, 15), BackgroundTransparency = 1, LayoutOrder = self:_next() })
Create("Frame", { Parent = Holder, Size = UDim2.new(0, 8, 0, 1), Position = UDim2.new(0, 0, 0.5, 0), BorderSizePixel = 0 }, { BackgroundColor3 = "Separator" })
local Lbl = Create("TextLabel", {
Parent = Holder, Size = UDim2.new(0, 0, 1, 0), Position = UDim2.new(0, 12, 0, 0),
AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Text = tostring(text),
Font = Theme.Font, TextSize = Theme.FontSize - 1, TextXAlignment = Enum.TextXAlignment.Left,
}, { TextColor3 = "TextDim" })
local Line = Create("Frame", { Parent = Holder, Size = UDim2.new(1, -18, 0, 1), Position = UDim2.new(0, 16, 0.5, 0), BorderSizePixel = 0 }, { BackgroundColor3 = "Separator" })
local function sync()
local w = Lbl.AbsoluteSize.X / CurrentDPIScale
Line.Position = UDim2.new(0, 16 + w, 0.5, 0)
Line.Size = UDim2.new(1, -(18 + w), 0, 1)
end
Lbl:GetPropertyChangedSignal("AbsoluteSize"):Connect(sync)
task.defer(sync)
return Holder
end
​function ImUI:AddSeparator()
local W = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, 5), BackgroundTransparency = 1, LayoutOrder = self:_next() })
Create("Frame", { Parent = W, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0.5, 0), BorderSizePixel = 0 }, { BackgroundColor3 = "Separator" })
return W
end
​function ImUI:AddSpacing(size)
return Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, size or 5), BackgroundTransparency = 1, LayoutOrder = self:_next() })
end
​function ImUI:AddLabel(text, color)
local isTbl = type(text) == "table"
local txt = isTbl and (text.Text or "") or tostring(text)
local col = isTbl and text.Color or color
local wrap = isTbl and text.Wrapped or false
return Create("TextLabel", {
Parent = self.Content,
Size = self._isRow and UDim2.new(0, 0, 1, 0) or UDim2.new(1, 0, 0, wrap and 0 or Theme.RowHeight - 2),
AutomaticSize = self._isRow and Enum.AutomaticSize.X or (wrap and Enum.AutomaticSize.Y or Enum.AutomaticSize.None),
BackgroundTransparency = 1, Text = txt, TextColor3 = col or Theme.Text, Font = Theme.Font,
TextSize = Theme.FontSize, TextWrapped = wrap, RichText = true,
TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = self:_next(),
}, col == nil and { TextColor3 = "Text" } or nil)
end
​function ImUI:AddTextWrapped(text, color) return self:AddLabel({ Text = tostring(text), Color = color, Wrapped = true }) end
function ImUI:AddBulletText(text, color) return self:AddLabel({ Text = "• " .. tostring(text), Color = color, Wrapped = true }) end
​--======================================================
-- TEMEL WIDGET'LAR (Button, Checkbox, Toggle, Slider, DragNumber)
--======================================================
function ImUI:AddButton(config)
config = config or {}
local text, cb = config.Text or "Button", config.Callback or function() end
local customCol = config.Color
local sz = (config.FullWidth and not self._isRow) and UDim2.new(1, 0, 0, Theme.RowHeight)
or (config.Width and UDim2.new(0, config.Width, 0, Theme.RowHeight) or UDim2.new(0, math.max(56, #text * 7 + 14), 0, Theme.RowHeight))
​local Btn = Create("TextButton", {
Parent = self.Content, Size = sz, BackgroundColor3 = customCol or Theme.Button, Text = text,
Font = Theme.Font, TextSize = Theme.FontSize, BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = self:_next(),
}, customCol and { TextColor3 = "Text" } or { BackgroundColor3 = "Button", TextColor3 = "Text" })
Border(Btn, "Border")
Btn.MouseEnter:Connect(function() Btn.BackgroundColor3 = Theme.ButtonHover end)
Btn.MouseLeave:Connect(function() Btn.BackgroundColor3 = customCol or Theme.Button end)
Btn.MouseButton1Down:Connect(function() Btn.BackgroundColor3 = Theme.ButtonActive end)
Btn.MouseButton1Up:Connect(function() Btn.BackgroundColor3 = Theme.ButtonHover end)
Btn.MouseButton1Click:Connect(cb)
self:_registerSearch(text, Btn)
return Btn
end
​function ImUI:AddCheckbox(config)
config = config or {}
local text, state, cb = config.Text or "Checkbox", config.Default or false, config.Callback or function() end
local listeners = { cb }
local bs = IsMobile and 16 or 14
local Holder = Create("Frame", {
Parent = self.Content,
Size = self._isRow and UDim2.new(0, bs + #text * 7 + 10, 0, Theme.RowHeight) or UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1, LayoutOrder = self:_next(),
})
local Box = Create("Frame", {
Parent = Holder, Size = UDim2.new(0, bs, 0, bs), Position = UDim2.new(0, 1, 0.5, -bs / 2),
BackgroundColor3 = state and Theme.FrameBgActive or Theme.FrameBg, BorderSizePixel = 0,
})
Border(Box, "Border")
local Check = Create("TextLabel", {
Parent = Box, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
Text = state and "✓" or "", Font = Theme.Font, TextSize = Theme.FontSize,
}, { TextColor3 = "Accent" })
Create("TextLabel", {
Parent = Holder, Size = UDim2.new(1, -(bs + 7), 1, 0), Position = UDim2.new(0, bs + 6, 0, 0),
BackgroundTransparency = 1, Text = text, Font = Theme.Font, TextSize = Theme.FontSize, TextXAlignment = Enum.TextXAlignment.Left,
}, { TextColor3 = "Text" })
local Hit = Create("TextButton", { Parent = Holder, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "" })
​local function render() Check.Text = state and "✓" or ""; Box.BackgroundColor3 = state and Theme.FrameBgActive or Theme.FrameBg end
table.insert(ThemeCallbacks, render)
local function set(v, silent)
state = v == true; render()
if not silent then for _, fn in ipairs(listeners) do fn(state) end end
end
Hit.MouseEnter:Connect(function() Box.BackgroundColor3 = Theme.FrameBgHover end)
Hit.MouseLeave:Connect(function() Box.BackgroundColor3 = state and Theme.FrameBgActive or Theme.FrameBg end)
Hit.MouseButton1Click:Connect(function() set(not state) end)
​self:_registerSearch(text, Holder)
local ctrl = {
Set = function(v) set(v, false) end,
Get = function() return state end,
OnChanged = function(selfCtrl, fn) table.insert(listeners, fn); return selfCtrl end,
SetVisible = function(v) Holder.Visible = v end,
Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​function ImUI:AddToggle(config)
config = config or {}
local text, state, cb = config.Text or "Toggle", config.Default or false, config.Callback or function() end
local listeners = { cb }
local tw, th = IsMobile and 30 or 26, IsMobile and 15 or 13
local ks = th - 4
local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, LayoutOrder = self:_next() })
Create("TextLabel", {
Parent = Holder, Size = UDim2.new(1, -(tw + 8), 1, 0), BackgroundTransparency = 1,
Text = text, Font = Theme.Font, TextSize = Theme.FontSize, TextXAlignment = Enum.TextXAlignment.Left,
}, { TextColor3 = "Text" })
local Track = Create("Frame", {
Parent = Holder, Size = UDim2.new(0, tw, 0, th), Position = UDim2.new(1, -tw, 0.5, -th / 2),
BackgroundColor3 = state and Theme.FrameBgActive or Theme.FrameBg, BorderSizePixel = 0,
})
Border(Track, "Border")
local Knob = Create("Frame", {
Parent = Track, Size = UDim2.new(0, ks, 0, ks), AnchorPoint = Vector2.new(0, 0.5),
Position = state and UDim2.new(1, -ks - 2, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
BackgroundColor3 = state and Theme.Accent or Theme.TextDim, BorderSizePixel = 0,
})
local Hit = Create("TextButton", { Parent = Holder, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "" })
​local function render()
Knob.Position = state and UDim2.new(1, -ks - 2, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
Knob.BackgroundColor3 = state and Theme.Accent or Theme.TextDim
Track.BackgroundColor3 = state and Theme.FrameBgActive or Theme.FrameBg
end
table.insert(ThemeCallbacks, render)
local function set(v, silent)
state = v == true; render()
if not silent then for _, fn in ipairs(listeners) do fn(state) end end
end
Hit.MouseButton1Click:Connect(function() set(not state) end)
​self:_registerSearch(text, Holder)
local ctrl = {
Set = function(v) set(v, false) end,
Get = function() return state end,
OnChanged = function(selfCtrl, fn) table.insert(listeners, fn); return selfCtrl end,
SetVisible = function(v) Holder.Visible = v end,
Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​function ImUI:AddSlider(config)
config = config or {}
local text = config.Text or "Slider"
local min, max = config.Min or 0, config.Max or 100
if max == min then max = min + 1 end
local step = config.Step or 1
local decimals = config.Decimals ~= nil and config.Decimals or (step < 1 and 2 or 0)
local fmt = config.Format
local defaultVal = math.clamp(config.Default ~= nil and config.Default or min, min, max)
local value = defaultVal
local listeners = { config.Callback or function() end }
​local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, LayoutOrder = self:_next() })
local Bar = Create("Frame", { Parent = Holder, Size = UDim2.new(0.62, -4, 1, 0), BorderSizePixel = 0, ClipsDescendants = true }, { BackgroundColor3 = "FrameBg" })
local Stroke = Border(Bar, "Border")
local Fill = Create("Frame", { Parent = Bar, Size = UDim2.new((value - min) / (max - min), 0, 1, 0), BorderSizePixel = 0, ZIndex = 1 }, { BackgroundColor3 = "Header" })
local Grab = Create("Frame", {
Parent = Bar, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 7, 1, -4),
Position = UDim2.new((value - min) / (max - min), 0, 0.5, 0), BorderSizePixel = 0, ZIndex = 2,
}, { BackgroundColor3 = "Accent" })
local ValLbl = Create("TextLabel", {
Parent = Bar, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
Text = FormatNum(value, decimals, fmt), Font = Theme.Font, TextSize = Theme.FontSize - 1, ZIndex = 3,
}, { TextColor3 = "Text" })
local EditBox = Create("TextBox", {
Parent = Bar, Size = UDim2.new(1, -4, 1, 0), Position = UDim2.new(0, 2, 0, 0),
Text = "", Font = Theme.Font, TextSize = Theme.FontSize - 1, Visible = false, ClearTextOnFocus = false, ZIndex = 5,
}, { BackgroundColor3 = "WindowBg", TextColor3 = "Text" })
Create("TextLabel", {
Parent = Holder, Size = UDim2.new(0.38, 0, 1, 0), Position = UDim2.new(0.62, 2, 0, 0),
BackgroundTransparency = 1, Text = text, Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, { TextColor3 = "Text" })
​local function render(v)
local rel = math.clamp((v - min) / (max - min), 0, 1)
Fill.Size = UDim2.new(rel, 0, 1, 0)
Grab.Position = UDim2.new(rel, 0, 0.5, 0)
ValLbl.Text = FormatNum(v, decimals, fmt)
end
local function set(v, fire)
local nv = math.clamp(RoundStep(v, step, decimals), min, max)
value = nv; render(value)
if fire then for _, fn in ipairs(listeners) do fn(value) end end
end
local function setFromX(x)
if Bar.AbsoluteSize.X <= 0 then return end
local rel = math.clamp((x - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
local nv = math.clamp(RoundStep(min + (max - min) * rel, step, decimals), min, max)
if nv ~= value then set(nv, true) end
end
​-- Sağ tıkla varsayılana sıfırla / değer gir (Dear ImGui UX)
ImUI:AddContextMenu(Bar, {
{ Text = "Varsayılana Sıfırla", Callback = function() set(defaultVal, true) end },
{ Text = "Değer Yaz...", Callback = function() EditBox.Text = FormatNum(value, decimals); EditBox.Visible = true; EditBox:CaptureFocus() end },
})
​local lastClick = 0
self:_track(Bar.InputBegan:Connect(function(i)
if ActiveDrag ~= nil then return end
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
local now = os.clock()
local ctrlKey = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
if ctrlKey or (now - lastClick) < 0.28 then
lastClick = 0; EditBox.Text = FormatNum(value, decimals); EditBox.Visible = true; EditBox:CaptureFocus(); return
end
lastClick = now; ActiveDrag = Bar; Stroke.Color = Theme.Accent; Grab.BackgroundColor3 = Theme.AccentHover
setFromX(i.Position.X)
end
end))
self:_track(EditBox.FocusLost:Connect(function()
EditBox.Visible = false
local n = tonumber(EditBox.Text)
if n then set(n, true) end
end))
self:_track(UserInputService.InputChanged:Connect(function(i)
if ActiveDrag == Bar and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then setFromX(i.Position.X) end
end))
self:_track(UserInputService.InputEnded:Connect(function(i)
if ActiveDrag == Bar and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
ActiveDrag = nil; Stroke.Color = Theme.Border; Grab.BackgroundColor3 = Theme.Accent
end
end))
​self:_registerSearch(text, Holder)
local ctrl = {
Set = function(v) set(v, true) end,
Get = function() return value end,
OnChanged = function(s, fn) table.insert(listeners, fn); return s end,
SetVisible = function(v) Holder.Visible = v end,
Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​function ImUI:AddDragNumber(config)
config = config or {}
local text, defaultVal = config.Text or "Drag", config.Default or 0
local value, speed, min, max = defaultVal, config.Speed or 0.5, config.Min, config.Max
local decimals = config.Decimals ~= nil and config.Decimals or 2
local listeners = { config.Callback or function() end }
​local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, LayoutOrder = self:_next() })
local Box = Create("Frame", { Parent = Holder, Size = UDim2.new(0.62, -4, 1, 0), BorderSizePixel = 0 }, { BackgroundColor3 = "FrameBg" })
local Stroke = Border(Box, "Border")
local ValLbl = Create("TextLabel", { Parent = Box, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = FormatNum(value, decimals), Font = Theme.Font, TextSize = Theme.FontSize - 1 }, { TextColor3 = "Text" })
local EditBox = Create("TextBox", {
Parent = Box, Size = UDim2.new(1, -4, 1, 0), Position = UDim2.new(0, 2, 0, 0),
Text = "", Font = Theme.Font, TextSize = Theme.FontSize - 1, Visible = false, ClearTextOnFocus = false, ZIndex = 5,
}, { BackgroundColor3 = "WindowBg", TextColor3 = "Text" })
Create("TextLabel", {
Parent = Holder, Size = UDim2.new(0.38, 0, 1, 0), Position = UDim2.new(0.62, 2, 0, 0),
BackgroundTransparency = 1, Text = text, Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, { TextColor3 = "Text" })
​local function apply(v, fire)
if min ~= nil then v = math.max(min, v) end
if max ~= nil then v = math.min(max, v) end
value = RoundStep(v, nil, decimals); ValLbl.Text = FormatNum(value, decimals)
if fire then for _, fn in ipairs(listeners) do fn(value) end end
end
​ImUI:AddContextMenu(Box, {
{ Text = "Varsayılana Sıfırla", Callback = function() apply(defaultVal, true) end },
{ Text = "Değer Yaz...", Callback = function() EditBox.Text = FormatNum(value, decimals); EditBox.Visible = true; EditBox:CaptureFocus() end },
})
​local startX, startVal, lastClick = 0, 0, 0
self:_track(Box.InputBegan:Connect(function(i)
if ActiveDrag ~= nil then return end
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
local now = os.clock()
if (now - lastClick) < 0.28 then lastClick = 0; EditBox.Text = FormatNum(value, decimals); EditBox.Visible = true; EditBox:CaptureFocus(); return end
lastClick = now; ActiveDrag = Box; startX = i.Position.X; startVal = value
Stroke.Color = Theme.Accent; Box.BackgroundColor3 = Theme.FrameBgActive
end
end))
self:_track(EditBox.FocusLost:Connect(function() EditBox.Visible = false; local n = tonumber(EditBox.Text); if n then apply(n, true) end end))
self:_track(UserInputService.InputChanged:Connect(function(i)
if ActiveDrag == Box and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local mult = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) and 0.1 or 1
apply(startVal + (i.Position.X - startX) * speed * 0.2 * mult, true)
end
end))
self:_track(UserInputService.InputEnded:Connect(function(i)
if ActiveDrag == Box and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
ActiveDrag = nil; Stroke.Color = Theme.Border; Box.BackgroundColor3 = Theme.FrameBg
end
end))
​self:_registerSearch(text, Holder)
local ctrl = {
Set = function(v) apply(v, true) end,
Get = function() return value end,
OnChanged = function(s, fn) table.insert(listeners, fn); return s end,
SetVisible = function(v) Holder.Visible = v end,
Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​--======================================================
-- GİRİŞLER & SEÇİCİLER (InputText, InputNumber, InputVec3, Combo, MultiCombo, Radio, Keybind)
--======================================================
function ImUI:AddInputText(config)
config = config or {}
local listeners = { config.Callback or function() end }
local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, LayoutOrder = self:_next() })
local Box = Create("Frame", { Parent = Holder, Size = UDim2.new(0.62, -4, 1, 0), BorderSizePixel = 0 }, { BackgroundColor3 = "FrameBg" })
local Stroke = Border(Box, "Border")
local TB = Create("TextBox", {
Parent = Box, Size = UDim2.new(1, -6, 1, 0), Position = UDim2.new(0, 3, 0, 0), BackgroundTransparency = 1,
Text = config.Default or "", PlaceholderText = config.Placeholder or "", Font = Theme.Font, TextSize = Theme.FontSize - 1,
ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
}, { TextColor3 = "Text", PlaceholderColor3 = "TextDim" })
Create("TextLabel", {
Parent = Holder, Size = UDim2.new(0.38, 0, 1, 0), Position = UDim2.new(0.62, 2, 0, 0), BackgroundTransparency = 1,
Text = config.Text or "Input", Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, { TextColor3 = "Text" })
TB.Focused:Connect(function() Stroke.Color = Theme.Accent end)
TB.FocusLost:Connect(function(enter) Stroke.Color = Theme.Border; for _, fn in ipairs(listeners) do fn(TB.Text, enter) end end)
self:_registerSearch(config.Text, Holder)
local ctrl = {
Set = function(v) TB.Text = tostring(v) end, Get = function() return TB.Text end,
OnChanged = function(s, fn) table.insert(listeners, fn); return s end,
SetVisible = function(v) Holder.Visible = v end, Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​function ImUI:AddInputNumber(config)
config = config or {}
local value, step, min, max = config.Default or 0, config.Step or 1, config.Min, config.Max
local listeners = { config.Callback or function() end }
local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, LayoutOrder = self:_next() })
local Box = Create("Frame", { Parent = Holder, Size = UDim2.new(0.62, -4, 1, 0), BorderSizePixel = 0 }, { BackgroundColor3 = "FrameBg" })
Border(Box, "Border")
local bw = IsMobile and 22 or 18
local Minus = Create("TextButton", { Parent = Box, Size = UDim2.new(0, bw, 1, 0), Text = "-", Font = Theme.Font, TextSize = Theme.FontSize, BorderSizePixel = 0 }, { BackgroundColor3 = "Button", TextColor3 = "Text" })
local VB = Create("TextBox", { Parent = Box, Size = UDim2.new(1, -bw * 2, 1, 0), Position = UDim2.new(0, bw, 0, 0), BackgroundTransparency = 1, Text = tostring(value), Font = Theme.Font, TextSize = Theme.FontSize - 1, ClearTextOnFocus = false }, { TextColor3 = "Text" })
local Plus = Create("TextButton", { Parent = Box, Size = UDim2.new(0, bw, 1, 0), Position = UDim2.new(1, -bw, 0, 0), Text = "+", Font = Theme.Font, TextSize = Theme.FontSize, BorderSizePixel = 0 }, { BackgroundColor3 = "Button", TextColor3 = "Text" })
Create("TextLabel", {
Parent = Holder, Size = UDim2.new(0.38, 0, 1, 0), Position = UDim2.new(0.62, 2, 0, 0), BackgroundTransparency = 1,
Text = config.Text or "Number", Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, { TextColor3 = "Text" })
local function setV(v)
if min ~= nil then v = math.max(min, v) end
if max ~= nil then v = math.min(max, v) end
value = v; VB.Text = tostring(v)
for _, fn in ipairs(listeners) do fn(v) end
end
Minus.MouseButton1Click:Connect(function() setV(value - step) end)
Plus.MouseButton1Click:Connect(function() setV(value + step) end)
VB.FocusLost:Connect(function() setV(tonumber(VB.Text) or value) end)
self:_registerSearch(config.Text, Holder)
local ctrl = {
Set = setV, Get = function() return value end,
OnChanged = function(s, fn) table.insert(listeners, fn); return s end,
SetVisible = function(v) Holder.Visible = v end, Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​function ImUI:AddInputVec3(config)
config = config or {}
local vec = config.Default or Vector3.new(0, 0, 0)
local decimals = config.Decimals ~= nil and config.Decimals or 2
local listeners = { config.Callback or function() end }
local vals = { vec.X, vec.Y, vec.Z }
local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, LayoutOrder = self:_next() })
local Fields = Create("Frame", { Parent = Holder, Size = UDim2.new(0.62, -4, 1, 0), BackgroundTransparency = 1 })
local colors = { Color3.fromRGB(205, 68, 68), Color3.fromRGB(76, 178, 92), Color3.fromRGB(66, 140, 232) }
local boxes = {}
for i = 1, 3 do
local Cell = Create("Frame", { Parent = Fields, Size = UDim2.new(1 / 3, -2, 1, 0), Position = UDim2.new((i - 1) / 3, i - 1, 0, 0), BorderSizePixel = 0 }, { BackgroundColor3 = "FrameBg" })
Border(Cell, "Border")
Create("Frame", { Parent = Cell, Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = colors[i], BorderSizePixel = 0 })
local TB = Create("TextBox", {
Parent = Cell, Size = UDim2.new(1, -4, 1, 0), Position = UDim2.new(0, 3, 0, 0), BackgroundTransparency = 1,
Text = FormatNum(vals[i], decimals), Font = Theme.Font, TextSize = Theme.FontSize - 2, ClearTextOnFocus = false,
}, { TextColor3 = "Text" })
boxes[i] = TB
TB.FocusLost:Connect(function()
local n = tonumber(TB.Text)
if n then
vals[i] = RoundStep(n, nil, decimals)
local out = Vector3.new(vals[1], vals[2], vals[3])
for _, fn in ipairs(listeners) do fn(out) end
end
TB.Text = FormatNum(vals[i], decimals)
end)
end
Create("TextLabel", {
Parent = Holder, Size = UDim2.new(0.38, 0, 1, 0), Position = UDim2.new(0.62, 2, 0, 0), BackgroundTransparency = 1,
Text = config.Text or "Vector3", Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, { TextColor3 = "Text" })
self:_registerSearch(config.Text, Holder)
local ctrl = {
Set = function(v) vals[1], vals[2], vals[3] = v.X, v.Y, v.Z; for i = 1, 3 do boxes[i].Text = FormatNum(vals[i], decimals) end end,
Get = function() return Vector3.new(vals[1], vals[2], vals[3]) end,
OnChanged = function(s, fn) table.insert(listeners, fn); return s end,
SetVisible = function(v) Holder.Visible = v end, Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​function ImUI:AddCombo(config)
config = config or {}
local text, options = config.Text or "Combo", config.Options or {}
local selected = config.Default or options[1] or ""
local searchable = config.Searchable or (#options >= 8)
local listeners, open = { config.Callback or function() end }, false
​local Holder = Create("Frame", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = self:_next(), ZIndex = 3,
}, { BackgroundColor3 = "FrameBg" })
Border(Holder, "Border")
local Header = Create("TextButton", { Parent = Holder, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, Text = "", ZIndex = 3 })
local Disp = Create("TextLabel", {
Parent = Header, Size = UDim2.new(1, -20, 1, 0), Position = UDim2.new(0, 5, 0, 0), BackgroundTransparency = 1,
Text = text .. ": " .. tostring(selected), Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
}, { TextColor3 = "Text" })
local Arrow = Create("TextLabel", { Parent = Header, Size = UDim2.new(0, 16, 1, 0), Position = UDim2.new(1, -18, 0, 0), BackgroundTransparency = 1, Text = "▾", Font = Theme.Font, TextSize = Theme.FontSize, ZIndex = 3 }, { TextColor3 = "TextDim" })
​local searchH = searchable and Theme.RowHeight or 0
local SearchBox
if searchable then
SearchBox = Create("TextBox", {
Parent = Holder, Size = UDim2.new(1, -4, 0, Theme.RowHeight - 2), Position = UDim2.new(0, 2, 0, Theme.RowHeight + 1),
Text = "", PlaceholderText = "Filtrele...", Font = Theme.Font, TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, BorderSizePixel = 0, ZIndex = 4,
}, { BackgroundColor3 = "WindowBg", TextColor3 = "Text", PlaceholderColor3 = "TextDim" })
Create("UIPadding", { Parent = SearchBox, PaddingLeft = UDim.new(0, 5) })
end
​local maxH = Theme.RowHeight * 6
local List = Create("ScrollingFrame", {
Parent = Holder, Size = UDim2.new(1, 0, 0, math.min(maxH, #options * Theme.RowHeight)),
Position = UDim2.new(0, 0, 0, Theme.RowHeight + searchH), BorderSizePixel = 0,
ScrollBarThickness = 3, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 4,
}, { BackgroundColor3 = "PopupBg", ScrollBarImageColor3 = "Scrollbar" })
Create("UIListLayout", { Parent = List, SortOrder = Enum.SortOrder.LayoutOrder })
​local btns = {}
local function openHeight()
local vis = 0
for _, it in ipairs(btns) do if it.Btn.Visible then vis = vis + 1 end end
local lh = math.min(maxH, math.max(1, vis) * Theme.RowHeight)
List.Size = UDim2.new(1, 0, 0, lh)
return Theme.RowHeight + searchH + lh
end
​local function rebuild(opts)
options = opts or {}
for _, it in ipairs(btns) do it.Btn:Destroy() end
table.clear(btns)
for i, opt in ipairs(options) do
local sel = (opt == selected)
local B = Create("TextButton", {
Parent = List, Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = sel and Theme.Header or Theme.PopupBg, Text = "  " .. tostring(opt),
TextColor3 = sel and Theme.Text or Theme.TextDim, Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = i, ZIndex = 5,
})
B.MouseEnter:Connect(function() B.BackgroundColor3 = Theme.HeaderHover; B.TextColor3 = Theme.Text end)
B.MouseLeave:Connect(function() local s = (opt == selected); B.BackgroundColor3 = s and Theme.Header or Theme.PopupBg; B.TextColor3 = s and Theme.Text or Theme.TextDim end)
B.MouseButton1Click:Connect(function()
selected = opt; Disp.Text = text .. ": " .. tostring(selected)
for _, it in ipairs(btns) do local s = (it.Val == selected); it.Btn.BackgroundColor3 = s and Theme.Header or Theme.PopupBg; it.Btn.TextColor3 = s and Theme.Text or Theme.TextDim end
for _, fn in ipairs(listeners) do fn(selected) end
open = false; Arrow.Rotation = 0; Holder.Size = UDim2.new(1, 0, 0, Theme.RowHeight)
end)
table.insert(btns, { Btn = B, Val = opt })
end
end
rebuild(options)
​if SearchBox then
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
local q = SearchBox.Text:lower()
for _, it in ipairs(btns) do it.Btn.Visible = (q == "" or tostring(it.Val):lower():find(q, 1, true) ~= nil) end
if open then Holder.Size = UDim2.new(1, 0, 0, openHeight()) end
end)
end
Header.MouseButton1Click:Connect(function()
open = not open; Arrow.Rotation = open and 180 or 0
Holder.Size = UDim2.new(1, 0, 0, open and openHeight() or Theme.RowHeight)
end)
​self:_registerSearch(text, Holder)
local ctrl = {
Set = function(v)
selected = v; Disp.Text = text .. ": " .. tostring(v)
for _, it in ipairs(btns) do local s = (it.Val == selected); it.Btn.BackgroundColor3 = s and Theme.Header or Theme.PopupBg; it.Btn.TextColor3 = s and Theme.Text or Theme.TextDim end
end,
Get = function() return selected end, SetOptions = rebuild,
OnChanged = function(s, fn) table.insert(listeners, fn); return s end,
SetVisible = function(v) Holder.Visible = v end, Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​function ImUI:AddMultiCombo(config)
config = config or {}
local text, options = config.Text or "MultiCombo", config.Options or {}
local map = {}
for _, v in ipairs(config.Default or {}) do map[v] = true end
local listeners, open = { config.Callback or function() end }, false
​local function summary()
local arr = {}
for _, o in ipairs(options) do if map[o] then table.insert(arr, tostring(o)) end end
if #arr == 0 then return "Yok" end
return #arr <= 2 and table.concat(arr, ", ") or (tostring(#arr) .. " seçili")
end
local function getArr()
local out = {}
for _, o in ipairs(options) do if map[o] then table.insert(out, o) end end
return out
end
​local Holder = Create("Frame", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = self:_next(), ZIndex = 3,
}, { BackgroundColor3 = "FrameBg" })
Border(Holder, "Border")
local Header = Create("TextButton", { Parent = Holder, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, Text = "", ZIndex = 3 })
local Disp = Create("TextLabel", {
Parent = Header, Size = UDim2.new(1, -20, 1, 0), Position = UDim2.new(0, 5, 0, 0), BackgroundTransparency = 1,
Text = text .. ": " .. summary(), Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
}, { TextColor3 = "Text" })
local Arrow = Create("TextLabel", { Parent = Header, Size = UDim2.new(0, 16, 1, 0), Position = UDim2.new(1, -18, 0, 0), BackgroundTransparency = 1, Text = "▾", Font = Theme.Font, TextSize = Theme.FontSize, ZIndex = 3 }, { TextColor3 = "TextDim" })
local maxH = Theme.RowHeight * 6
local List = Create("ScrollingFrame", {
Parent = Holder, Size = UDim2.new(1, 0, 0, math.min(maxH, #options * Theme.RowHeight)),
Position = UDim2.new(0, 0, 0, Theme.RowHeight), BorderSizePixel = 0,
ScrollBarThickness = 3, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 4,
}, { BackgroundColor3 = "PopupBg", ScrollBarImageColor3 = "Scrollbar" })
Create("UIListLayout", { Parent = List, SortOrder = Enum.SortOrder.LayoutOrder })
​local optBtns = {}
for i, opt in ipairs(options) do
local B = Create("TextButton", {
Parent = List, Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = map[opt] and Theme.Header or Theme.PopupBg,
Text = (map[opt] and " [✓] " or " [ ] ") .. tostring(opt),
TextColor3 = map[opt] and Theme.Text or Theme.TextDim, Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = i, ZIndex = 5,
})
optBtns[opt] = B
B.MouseButton1Click:Connect(function()
map[opt] = not map[opt]
local s = map[opt]
B.Text = (s and " [✓] " or " [ ] ") .. tostring(opt)
B.BackgroundColor3 = s and Theme.Header or Theme.PopupBg
B.TextColor3 = s and Theme.Text or Theme.TextDim
Disp.Text = text .. ": " .. summary()
for _, fn in ipairs(listeners) do fn(getArr(), map) end
end)
end
Header.MouseButton1Click:Connect(function()
open = not open; Arrow.Rotation = open and 180 or 0
Holder.Size = UDim2.new(1, 0, 0, open and (Theme.RowHeight + math.min(maxH, #options * Theme.RowHeight)) or Theme.RowHeight)
end)
​self:_registerSearch(text, Holder)
local ctrl = {
Set = function(arr)
table.clear(map)
for _, v in ipairs(arr or {}) do map[v] = true end
for opt, B in pairs(optBtns) do
local s = map[opt] == true
B.Text = (s and " [✓] " or " [ ] ") .. tostring(opt)
B.BackgroundColor3 = s and Theme.Header or Theme.PopupBg
B.TextColor3 = s and Theme.Text or Theme.TextDim
end
Disp.Text = text .. ": " .. summary()
end,
Get = getArr, GetMap = function() return map end,
OnChanged = function(s, fn) table.insert(listeners, fn); return s end,
SetVisible = function(v) Holder.Visible = v end, Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​function ImUI:AddRadioButtons(config)
config = config or {}
local options = config.Options or {}
local selected, horiz = config.Default or options[1], config.Horizontal or false
local listeners = { config.Callback or function() end }
local dots = {}
if config.Text then self:AddSeparatorText(config.Text) end
local parent = self.Content
if horiz then
local Row = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, LayoutOrder = self:_next() })
Create("UIListLayout", { Parent = Row, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder })
parent = Row
end
for idx, opt in ipairs(options) do
local cs = IsMobile and 15 or 13
local Holder = Create("Frame", {
Parent = parent,
Size = horiz and UDim2.new(0, cs + #tostring(opt) * 7 + 8, 0, Theme.RowHeight) or UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1, LayoutOrder = horiz and idx or self:_next(),
})
local Circle = Create("Frame", { Parent = Holder, Size = UDim2.new(0, cs, 0, cs), Position = UDim2.new(0, 2, 0.5, -cs / 2), BorderSizePixel = 0 }, { BackgroundColor3 = "FrameBg" })
Create("UICorner", { Parent = Circle, CornerRadius = UDim.new(1, 0) })
Border(Circle, "Border")
local ds = cs - 5
local Dot = Create("Frame", {
Parent = Circle, Size = UDim2.new(0, ds, 0, ds), Position = UDim2.new(0.5, -ds / 2, 0.5, -ds / 2),
BackgroundTransparency = (opt == selected) and 0 or 1, BorderSizePixel = 0,
}, { BackgroundColor3 = "Accent" })
Create("UICorner", { Parent = Dot, CornerRadius = UDim.new(1, 0) })
Create("TextLabel", {
Parent = Holder, Size = UDim2.new(1, -(cs + 7), 1, 0), Position = UDim2.new(0, cs + 6, 0, 0),
BackgroundTransparency = 1, Text = tostring(opt), Font = Theme.Font, TextSize = Theme.FontSize, TextXAlignment = Enum.TextXAlignment.Left,
}, { TextColor3 = "Text" })
local Hit = Create("TextButton", { Parent = Holder, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "" })
dots[opt] = Dot
Hit.MouseButton1Click:Connect(function()
selected = opt
for k, d in pairs(dots) do d.BackgroundTransparency = (k == selected) and 0 or 1 end
for _, fn in ipairs(listeners) do fn(selected) end
end)
end
local ctrl = {
Set = function(v) selected = v; for k, d in pairs(dots) do d.BackgroundTransparency = (k == selected) and 0 or 1 end end,
Get = function() return selected end,
OnChanged = function(s, fn) table.insert(listeners, fn); return s end,
}
return RegisterFlag(config.Flag, ctrl)
end
​-- Keybind (Toggle / Hold / Always modları + Sağ tık menü + Keybind List entegrasyonu)
function ImUI:AddKeybind(config)
config = config or {}
local text = config.Text or "Keybind"
local key = config.Default or Enum.KeyCode.Unknown
local mode = config.Mode or "Toggle" -- Toggle | Hold | Always
local active = (mode == "Always")
local cb, onChanged = config.Callback or function() end, config.OnChanged
local listening = false
​local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, LayoutOrder = self:_next() })
Create("TextLabel", {
Parent = Holder, Size = UDim2.new(0.58, 0, 1, 0), BackgroundTransparency = 1,
Text = text, Font = Theme.Font, TextSize = Theme.FontSize, TextXAlignment = Enum.TextXAlignment.Left,
}, { TextColor3 = "Text" })
local Btn = Create("TextButton", {
Parent = Holder, Size = UDim2.new(0.42, 0, 1, -2), Position = UDim2.new(0.58, 0, 0, 1),
Text = "[" .. key.Name .. "]", Font = Theme.Font, TextSize = Theme.FontSize - 1, BorderSizePixel = 0,
}, { BackgroundColor3 = "FrameBg", TextColor3 = "Text" })
local Stroke = Border(Btn, "Border")
​local entry = { Text = text, Key = key, Mode = mode, Active = active }
table.insert(RegisteredKeybinds, entry)
RefreshKeybindList()
​-- Sağ tık ile Toggle / Hold / Always değiştir veya tuşu temizle
ImUI:AddContextMenu(Btn, {
{ Text = "Mod: Toggle", Callback = function() mode = "Toggle"; entry.Mode = mode; RefreshKeybindList() end },
{ Text = "Mod: Hold", Callback = function() mode = "Hold"; active = false; entry.Mode = mode; entry.Active = false; RefreshKeybindList() end },
{ Text = "Mod: Always", Callback = function() mode = "Always"; active = true; entry.Mode = mode; entry.Active = true; RefreshKeybindList() end },
"-",
{ Text = "Tuşu Temizle", Callback = function() key = Enum.KeyCode.Unknown; entry.Key = key; Btn.Text = "[Unknown]"; RefreshKeybindList() end },
})
​Btn.MouseButton1Click:Connect(function() listening = true; Btn.Text = "[...]"; Stroke.Color = Theme.Accent end)
​self:_track(UserInputService.InputBegan:Connect(function(i, gpe)
if listening and i.UserInputType == Enum.UserInputType.Keyboard then
key = (i.KeyCode == Enum.KeyCode.Escape or i.KeyCode == Enum.KeyCode.Backspace) and Enum.KeyCode.Unknown or i.KeyCode
entry.Key = key; Btn.Text = "[" .. key.Name .. "]"; listening = false; Stroke.Color = Theme.Border
RefreshKeybindList()
if onChanged then onChanged(key) end
elseif not gpe and key ~= Enum.KeyCode.Unknown and i.KeyCode == key then
if mode == "Toggle" then
active = not active; entry.Active = active; RefreshKeybindList(); cb(active)
elseif mode == "Hold" then
active = true; entry.Active = true; RefreshKeybindList(); cb(true)
end
end
end))
​self:_track(UserInputService.InputEnded:Connect(function(i)
if mode == "Hold" and key ~= Enum.KeyCode.Unknown and i.KeyCode == key and active then
active = false; entry.Active = false; RefreshKeybindList(); cb(false)
end
end))
​self:_registerSearch(text, Holder)
local ctrl = {
Set = function(v) key = v; entry.Key = v; Btn.Text = "[" .. v.Name .. "]"; RefreshKeybindList() end,
Get = function() return key end,
GetState = function() return active end,
SetVisible = function(v) Holder.Visible = v end,
Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​--======================================================
-- GÖRSEL & VERİ WIDGET'LARI (ProgressBar, ColorPicker, ListBox, Plot, Sortable Table, Modal, 3DView)
--======================================================
function ImUI:AddProgressBar(config)
config = config or {}
local text, val = config.Text or "", math.clamp(config.Default or 0, 0, 1)
local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BorderSizePixel = 0, LayoutOrder = self:_next() }, { BackgroundColor3 = "FrameBg" })
Border(Holder, "Border")
local Fill = Create("Frame", { Parent = Holder, Size = UDim2.new(val, 0, 1, 0), BackgroundColor3 = config.Color or Theme.Accent, BorderSizePixel = 0 }, config.Color == nil and { BackgroundColor3 = "Accent" } or nil)
local Lbl = Create("TextLabel", {
Parent = Holder, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
Text = text ~= "" and (text .. " (" .. math.floor(val * 100) .. "%)") or (math.floor(val * 100) .. "%"),
Font = Theme.Font, TextSize = Theme.FontSize - 1, ZIndex = 2,
}, { TextColor3 = "Text" })
return {
Set = function(v, custom)
v = math.clamp(v, 0, 1); Fill.Size = UDim2.new(v, 0, 1, 0)
Lbl.Text = custom ~= nil and tostring(custom) or (text ~= "" and (text .. " (" .. math.floor(v * 100) .. "%)") or (math.floor(v * 100) .. "%"))
end,
SetVisible = function(v) Holder.Visible = v end, Instance = Holder,
}
end
​local CopiedColor = nil
function ImUI:AddColorPicker(config)
config = config or {}
local text, color = config.Text or "Color", config.Default or Color3.fromRGB(66, 150, 250)
local listeners = { config.Callback or function() end }
local h, s, v = color:ToHSV()
local open = config.DefaultOpen or false
​local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, Theme.RowHeight), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = self:_next() })
Create("UIListLayout", { Parent = Holder, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder })
local Header = Create("Frame", { Parent = Holder, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, LayoutOrder = 1 })
local Swatch = Create("TextButton", { Parent = Header, Size = UDim2.new(0, Theme.RowHeight, 1, -2), Position = UDim2.new(0, 0, 0, 1), BackgroundColor3 = color, Text = "", BorderSizePixel = 0, AutoButtonColor = false })
Border(Swatch, "Border")
local HexBox = Create("TextBox", {
Parent = Header, Size = UDim2.new(0, 68, 1, 0), Position = UDim2.new(0, Theme.RowHeight + 4, 0, 0),
Text = ColorToHex(color), Font = Theme.Font, TextSize = Theme.FontSize - 2, BorderSizePixel = 0, ClearTextOnFocus = false,
}, { BackgroundColor3 = "FrameBg", TextColor3 = "Text" })
Border(HexBox, "Border")
local TitleBtn = Create("TextButton", {
Parent = Header, Size = UDim2.new(1, -(Theme.RowHeight + 76), 1, 0), Position = UDim2.new(0, Theme.RowHeight + 76, 0, 0),
BackgroundTransparency = 1, Text = text, Font = Theme.Font, TextSize = Theme.FontSize - 1, TextXAlignment = Enum.TextXAlignment.Left,
}, { TextColor3 = "Text" })
​local Panel = Create("Frame", { Parent = Holder, Size = UDim2.new(1, 0, 0, 114), BorderSizePixel = 0, Visible = open, LayoutOrder = 2 }, { BackgroundColor3 = "ChildBg" })
Border(Panel, "Border")
Create("UIPadding", { Parent = Panel, PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) })
​local SVBox = Create("Frame", { Parent = Panel, Size = UDim2.new(1, -20, 1, -16), BackgroundColor3 = Color3.fromHSV(h, 1, 1), BorderSizePixel = 0, ClipsDescendants = true })
Border(SVBox, "Border")
local SatF = Create("Frame", { Parent = SVBox, Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 2 })
Create("UIGradient", { Parent = SatF, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }) })
local ValF = Create("Frame", { Parent = SVBox, Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 3 })
Create("UIGradient", { Parent = ValF, Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }) })
local SVKnob = Create("Frame", { Parent = SVBox, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 7, 0, 7), BackgroundTransparency = 1, ZIndex = 5 })
Create("UICorner", { Parent = SVKnob, CornerRadius = UDim.new(1, 0) })
Create("UIStroke", { Parent = SVKnob, Color = Color3.new(1, 1, 1), Thickness = 1.5 })
​local HueBar = Create("Frame", { Parent = Panel, Size = UDim2.new(0, 14, 1, -16), Position = UDim2.new(1, -14, 0, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
Border(HueBar, "Border")
Create("UIGradient", {
Parent = HueBar, Rotation = 90,
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.00, Color3.fromHSV(0.00, 1, 1)), ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)), ColorSequenceKeypoint.new(0.50, Color3.fromHSV(0.50, 1, 1)),
ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)), ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
ColorSequenceKeypoint.new(1.00, Color3.fromHSV(1.00, 1, 1)),
}),
})
local HueCur = Create("Frame", { Parent = HueBar, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(1, 4, 0, 3), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 5 })
local RgbLbl = Create("TextLabel", { Parent = Panel, Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14), BackgroundTransparency = 1, Font = Theme.Font, TextSize = Theme.FontSize - 2, TextXAlignment = Enum.TextXAlignment.Left }, { TextColor3 = "TextDim" })
​local function sync(fire)
color = Color3.fromHSV(h, s, v)
Swatch.BackgroundColor3 = color; SVBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
SVKnob.Position = UDim2.new(s, 0, 1 - v, 0); HueCur.Position = UDim2.new(0.5, 0, h, 0)
HexBox.Text = ColorToHex(color)
RgbLbl.Text = string.format("RGB: %d, %d, %d", math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5))
if fire then for _, fn in ipairs(listeners) do fn(color) end end
end
sync(false)
​-- Sağ tık: Renk Kopyala / Yapıştır (Dear ImGui ColorEdit özelliği)
ImUI:AddContextMenu(Swatch, function()
local m = { { Text = "Rengi Kopyala", Callback = function() CopiedColor = color end } }
if CopiedColor then
table.insert(m, { Text = "Rengi Yapıştır", Callback = function() h, s, v = CopiedColor:ToHSV(); sync(true) end })
end
return m
end)
​local function toggle() open = not open; Panel.Visible = open end
Swatch.MouseButton1Click:Connect(toggle); TitleBtn.MouseButton1Click:Connect(toggle)
​local function setSV(pos)
if SVBox.AbsoluteSize.X <= 0 or SVBox.AbsoluteSize.Y <= 0 then return end
s = math.clamp((pos.X - SVBox.AbsolutePosition.X) / SVBox.AbsoluteSize.X, 0, 1)
v = 1 - math.clamp((pos.Y - SVBox.AbsolutePosition.Y) / SVBox.AbsoluteSize.Y, 0, 1)
sync(true)
end
local function setHue(pos)
if HueBar.AbsoluteSize.Y <= 0 then return end
h = math.clamp((pos.Y - HueBar.AbsolutePosition.Y) / HueBar.AbsoluteSize.Y, 0, 0.999)
sync(true)
end
​self:_track(SVBox.InputBegan:Connect(function(i) if ActiveDrag == nil and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then ActiveDrag = SVBox; setSV(i.Position) end end))
self:_track(HueBar.InputBegan:Connect(function(i) if ActiveDrag == nil and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then ActiveDrag = HueBar; setHue(i.Position) end end))
self:_track(UserInputService.InputChanged:Connect(function(i)
if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
if ActiveDrag == SVBox then setSV(i.Position) elseif ActiveDrag == HueBar then setHue(i.Position) end
end))
self:_track(UserInputService.InputEnded:Connect(function(i)
if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) and (ActiveDrag == SVBox or ActiveDrag == HueBar) then ActiveDrag = nil end
end))
HexBox.FocusLost:Connect(function()
local p = HexToColor(HexBox.Text)
if p then h, s, v = p:ToHSV(); sync(true) else HexBox.Text = ColorToHex(color) end
end)
​self:_registerSearch(text, Holder)
local ctrl = {
Set = function(c) h, s, v = c:ToHSV(); sync(true) end, Get = function() return color end,
OnChanged = function(selfC, fn) table.insert(listeners, fn); return selfC end,
SetVisible = function(vis) Holder.Visible = vis end, Instance = Holder,
}
return RegisterFlag(config.Flag, ctrl)
end
​function ImUI:AddListBox(config)
config = config or {}
local items, selected = config.Items or config.Options or {}, config.Default
local listeners = { config.Callback or function() end }
if selected == nil then selected = items[1] end
if config.Text then self:AddSeparatorText(config.Text) end
local List = Create("ScrollingFrame", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, config.Height or 84),
BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y, LayoutOrder = self:_next(),
}, { BackgroundColor3 = "ChildBg", ScrollBarImageColor3 = "Scrollbar" })
Border(List, "Border")
Create("UIListLayout", { Parent = List, SortOrder = Enum.SortOrder.LayoutOrder })
local btns = {}
local function populate(arr)
items = arr or {}
for _, b in ipairs(btns) do b.Btn:Destroy() end
table.clear(btns)
for i, item in ipairs(items) do
local sel = (item == selected)
local B = Create("TextButton", {
Parent = List, Size = UDim2.new(1, 0, 0, Theme.RowHeight - 1),
BackgroundColor3 = sel and Theme.Header or Theme.ChildBg, Text = " " .. tostring(item),
TextColor3 = sel and Theme.Text or Theme.TextDim, Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = i,
})
B.MouseEnter:Connect(function() if item ~= selected then B.BackgroundColor3 = Theme.FrameBgHover end end)
B.MouseLeave:Connect(function() B.BackgroundColor3 = (item == selected) and Theme.Header or Theme.ChildBg end)
B.MouseButton1Click:Connect(function()
selected = item
for _, e in ipairs(btns) do local s = (e.Val == selected); e.Btn.BackgroundColor3 = s and Theme.Header or Theme.ChildBg; e.Btn.TextColor3 = s and Theme.Text or Theme.TextDim end
for _, fn in ipairs(listeners) do fn(selected, i) end
end)
table.insert(btns, { Btn = B, Val = item })
end
end
populate(items)
local ctrl = {
Set = function(v) selected = v; for _, e in ipairs(btns) do local s = (e.Val == selected); e.Btn.BackgroundColor3 = s and Theme.Header or Theme.ChildBg; e.Btn.TextColor3 = s and Theme.Text or Theme.TextDim end end,
Get = function() return selected end, SetItems = populate,
OnChanged = function(s, fn) table.insert(listeners, fn); return s end,
SetVisible = function(v) List.Visible = v end, Instance = List,
}
return RegisterFlag(config.Flag, ctrl)
end
​function ImUI:AddPlotHistogram(config)
config = config or {}
local maxSamples, minV, maxV = config.MaxSamples or 40, config.Min or 0, config.Max or 100
local autoScale = config.AutoScale or false
local Holder = Create("Frame", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, config.Height or 52),
BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = self:_next(),
}, { BackgroundColor3 = "ChildBg" })
Border(Holder, "Border")
local BarsFrame = Create("Frame", { Parent = Holder, Size = UDim2.new(1, -6, 1, -15), Position = UDim2.new(0, 3, 0, 13), BackgroundTransparency = 1 })
local Lbl = Create("TextLabel", {
Parent = Holder, Size = UDim2.new(1, -6, 0, 12), Position = UDim2.new(0, 4, 0, 1), BackgroundTransparency = 1,
Text = config.Text or "", Font = Theme.Font, TextSize = Theme.FontSize - 2, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4,
}, { TextColor3 = "TextDim" })
local samples, bars, bw = {}, {}, 1 / maxSamples
for i = 1, maxSamples do
samples[i] = minV
bars[i] = Create("Frame", {
Parent = BarsFrame, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new((i - 1) * bw, 0, 1, 0),
Size = UDim2.new(bw, -1, 0, 1), BackgroundColor3 = config.Color or Theme.Accent, BorderSizePixel = 0,
}, config.Color == nil and { BackgroundColor3 = "Accent" } or nil)
end
local function render(txt)
local lo, hi = minV, maxV
if autoScale then
lo, hi = math.huge, -math.huge
for i = 1, maxSamples do if samples[i] < lo then lo = samples[i] end; if samples[i] > hi then hi = samples[i] end end
if hi <= lo then hi = lo + 1 end
end
local span = math.max(0.0001, hi - lo)
for i = 1, maxSamples do bars[i].Size = UDim2.new(bw, -1, math.clamp((samples[i] - lo) / span, 0, 1), 0) end
if txt then Lbl.Text = txt end
end
if config.Values then
for _, v in ipairs(config.Values) do table.remove(samples, 1); table.insert(samples, v) end
render(config.Text)
end
return {
Push = function(v, txt) table.remove(samples, 1); table.insert(samples, v); render(txt) end,
SetValues = function(arr, txt) for i = 1, maxSamples do samples[i] = arr[i] or minV end; render(txt) end,
Instance = Holder,
}
end
​-- Sıralanabilir Tablo (ImGui::BeginTable - sütun başlığına tıklayınca A-Z / Z-A sıralar)
function ImUI:AddTable(config)
config = config or {}
local cols = config.Columns or { "Col 1", "Col 2" }
local sortable = config.Sortable ~= false
local colCount = math.max(1, #cols)
local Wrap = Create("Frame", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, config.Height or 100),
BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = self:_next(),
}, { BackgroundColor3 = "ChildBg" })
Border(Wrap, "Border")
local Head = Create("Frame", { Parent = Wrap, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BorderSizePixel = 0 }, { BackgroundColor3 = "Header" })
local Body = Create("ScrollingFrame", {
Parent = Wrap, Size = UDim2.new(1, 0, 1, -Theme.RowHeight), Position = UDim2.new(0, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, { ScrollBarImageColor3 = "Scrollbar" })
Create("UIListLayout", { Parent = Body, SortOrder = Enum.SortOrder.LayoutOrder })
​local rowData, rowFrames, headBtns = {}, {}, {}
local sortCol, sortAsc = nil, true
​local function renderRows()
for _, r in ipairs(rowFrames) do if r and r.Parent then r:Destroy() end end
table.clear(rowFrames)
for idx, entry in ipairs(rowData) do
local Row = Create("Frame", {
Parent = Body, Size = UDim2.new(1, 0, 0, Theme.RowHeight - 1),
BackgroundColor3 = entry.Color or ((idx % 2 == 0) and Theme.RowAlt or Theme.ChildBg),
BorderSizePixel = 0, LayoutOrder = idx,
})
for i = 1, colCount do
Create("TextLabel", {
Parent = Row, Size = UDim2.new(1 / colCount, -6, 1, 0), Position = UDim2.new((i - 1) / colCount, 4, 0, 0),
BackgroundTransparency = 1, Text = tostring(entry.Cells[i] ~= nil and entry.Cells[i] or ""),
Font = Theme.Font, TextSize = Theme.FontSize - 2, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, { TextColor3 = "Text" })
end
table.insert(rowFrames, Row)
end
end
​for i, name in ipairs(cols) do
local B = Create("TextButton", {
Parent = Head, Size = UDim2.new(1 / colCount, -4, 1, 0), Position = UDim2.new((i - 1) / colCount, 3, 0, 0),
BackgroundTransparency = 1, Text = tostring(name), Font = Theme.Font, TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
}, { TextColor3 = "Text" })
headBtns[i] = B
if sortable then
B.MouseButton1Click:Connect(function()
if sortCol == i then sortAsc = not sortAsc else sortCol = i; sortAsc = true end
for j, hb in ipairs(headBtns) do
hb.Text = tostring(cols[j]) .. (j == sortCol and (sortAsc and " ▲" or " ▼") or "")
end
table.sort(rowData, function(a, b)
local va, vb = a.Cells[i], b.Cells[i]
local na, nb = tonumber(va), tonumber(vb)
if na and nb then return sortAsc and (na < nb) or (na > nb) end
local sa, sb = tostring(va or ""):lower(), tostring(vb or ""):lower()
return sortAsc and (sa < sb) or (sa > sb)
end)
renderRows()
end)
end
end
​local api = { Instance = Wrap }
function api:AddRow(cells, rowCol)
table.insert(rowData, { Cells = cells, Color = rowCol })
renderRows()
end
function api:Clear() table.clear(rowData); renderRows() end
if config.Rows then for _, r in ipairs(config.Rows) do table.insert(rowData, { Cells = r }) end; renderRows() end
return api
end
​function ImUI:ShowModal(config)
config = config or {}
local ScreenGui = EnsureRootGui()
local buttons = config.Buttons or {
{ Text = "Tamam", Color = Theme.Button, Callback = config.OnConfirm },
{ Text = "İptal", Color = Theme.FrameBg, Callback = config.OnCancel },
}
local Backdrop = Create("TextButton", {
Parent = ScreenGui, Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 0.55, Text = "", AutoButtonColor = false, ZIndex = 920,
})
local Dialog = Create("Frame", {
Parent = Backdrop, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(0, config.Width or 240, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
BorderSizePixel = 0, ZIndex = 921,
}, { BackgroundColor3 = "WindowBg" })
Border(Dialog, "BorderActive")
local TBar = Create("Frame", { Parent = Dialog, Size = UDim2.new(1, 0, 0, 19), BorderSizePixel = 0, ZIndex = 922 }, { BackgroundColor3 = "TitleBgActive" })
Create("TextLabel", {
Parent = TBar, Size = UDim2.new(1, -12, 1, 0), Position = UDim2.new(0, 6, 0, 0), BackgroundTransparency = 1,
Text = config.Title or "Onay", Font = Theme.Font, TextSize = Theme.FontSize, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 923,
}, { TextColor3 = "Text" })
local Body = Create("Frame", { Parent = Dialog, Size = UDim2.new(1, 0, 0, 0), Position = UDim2.new(0, 0, 0, 19), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 922 })
Create("UIListLayout", { Parent = Body, Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = Body, PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) })
if config.Text and config.Text ~= "" then
Create("TextLabel", {
Parent = Body, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
Text = config.Text, Font = Theme.Font, TextSize = Theme.FontSize, TextWrapped = true,
TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, ZIndex = 923,
}, { TextColor3 = "Text" })
end
local Row = Create("Frame", { Parent = Body, Size = UDim2.new(1, 0, 0, Theme.RowHeight), BackgroundTransparency = 1, LayoutOrder = 2, ZIndex = 923 })
Create("UIListLayout", { Parent = Row, FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 5) })
local function close() if Backdrop and Backdrop.Parent then Backdrop:Destroy() end end
for _, b in ipairs(buttons) do
local B = Create("TextButton", {
Parent = Row, Size = UDim2.new(0, math.max(60, #(b.Text or "OK") * 7 + 14), 0, Theme.RowHeight),
BackgroundColor3 = b.Color or Theme.Button, Text = b.Text or "OK", Font = Theme.Font,
TextSize = Theme.FontSize, BorderSizePixel = 0, ZIndex = 924,
}, { TextColor3 = "Text" })
Border(B, "Border")
B.MouseButton1Click:Connect(function() close(); if b.Callback then b.Callback() end end)
end
return { Close = close }
end
​function ImUI:Add3DView(config)
config = config or {}
local model, height = config.Model, config.Height or 180
local autoRot, rotSpeed = config.AutoRotate ~= false, config.RotateSpeed or 35
local Holder = Create("Frame", { Parent = self.Content, Size = UDim2.new(1, 0, 0, height), BorderSizePixel = 0, LayoutOrder = self:_next() }, { BackgroundColor3 = "ChildBg" })
Border(Holder, "Border")
local VP = Create("ViewportFrame", { Parent = Holder, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 })
local cam = Instance.new("Camera"); cam.Parent = VP; VP.CurrentCamera = cam
if not model then return VP end
local clone = model:Clone(); clone.Parent = VP
local center, dist
if clone:IsA("Model") then local cf, sz = clone:GetBoundingBox(); center, dist = cf.Position, math.max(sz.X, sz.Y, sz.Z) * 2.1
elseif clone:IsA("BasePart") then center, dist = clone.Position, math.max(clone.Size.X, clone.Size.Y, clone.Size.Z) * 2.2
else return VP end
local minD, maxD, rx, ry, lastPos = dist * 0.4, dist * 3.0, 0, 15, nil
local function upd() cam.CFrame = CFrame.new(center + CFrame.Angles(0, math.rad(rx), 0) * CFrame.Angles(math.rad(-ry), 0, 0) * Vector3.new(0, 0, dist), center) end
upd()
self:_track(VP.InputBegan:Connect(function(i) if ActiveDrag == nil and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then ActiveDrag = VP; lastPos = i.Position end end))
self:_track(VP.InputChanged:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseWheel then dist = math.clamp(dist - i.Position.Z * (dist * 0.12), minD, maxD); upd() end end))
self:_track(UserInputService.InputChanged:Connect(function(i)
if ActiveDrag == VP and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - lastPos; rx = rx - d.X * 0.6; ry = math.clamp(ry + d.Y * 0.5, -80, 80); lastPos = i.Position; upd()
end
end))
self:_track(UserInputService.InputEnded:Connect(function(i) if ActiveDrag == VP and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then ActiveDrag = nil end end))
self:_track(RunService.RenderStepped:Connect(function(dt) if autoRot and ActiveDrag ~= VP and VP.Parent then rx = rx + rotSpeed * dt; upd() end end))
return VP
end
​function ImUI:AddTooltip(target, text)
if type(target) == "table" and target.Instance then target = target.Instance end
if not target or not target:IsA("GuiObject") then return end
EnsureRootGui()
target.MouseEnter:Connect(function() TooltipLabel.Text = tostring(text); TooltipLabel.Visible = true end)
target.MouseMoved:Connect(function(x, y) TooltipLabel.Position = UDim2.new(0, x + 14, 0, y + 14) end)
target.MouseLeave:Connect(function() TooltipLabel.Visible = false end)
if IsMobile then
target.InputBegan:Connect(function(i)
if i.UserInputType ~= Enum.UserInputType.Touch then return end
TooltipLabel.Text = tostring(text); TooltipLabel.Position = UDim2.new(0, target.AbsolutePosition.X, 0, target.AbsolutePosition.Y - 24)
TooltipLabel.Visible = true; task.delay(1.6, function() TooltipLabel.Visible = false end)
end)
end
return TooltipLabel
end
​function ImUI:AddImage(config)
config = config or {}
local Img = Create("ImageLabel", {
Parent = self.Content, Size = UDim2.new(1, 0, 0, config.Height or 90),
Image = config.Image or "", ScaleType = config.ScaleType or Enum.ScaleType.Fit,
BorderSizePixel = 0, LayoutOrder = self:_next(),
}, { BackgroundColor3 = "ChildBg" })
Border(Img, "Border")
return Img
end
​--======================================================
-- CONSOLE (Ayrı Pencere veya Gömülü + Filtre + Komut + AutoScroll)
--======================================================
function ImUI:AddConsole(config)
config = config or {}
local maxLines, separate = config.MaxLines or 200, config.SeparateWindow == true
local height = config.Height or (separate and 190 or 140)
local onCommand, parentContainer, consoleWin = config.OnCommand, self.Content, nil
​if separate then
consoleWin = ImUI:CreateWindow({ Title = config.Title or "Console", Width = config.Width or 300, Height = height, Position = config.Position })
parentContainer = consoleWin.Content
end
​local Root = Create("Frame", {
Parent = parentContainer,
Size = separate and UDim2.new(1, 0, 0, height - 32) or UDim2.new(1, 0, 0, height),
BorderSizePixel = 0, LayoutOrder = separate and 1 or self:_next(),
}, { BackgroundColor3 = "ChildBg" })
Border(Root, "Border")
​local toolH, inputH = 20, 20
local Bar = Create("Frame", { Parent = Root, Size = UDim2.new(1, 0, 0, toolH), BorderSizePixel = 0 }, { BackgroundColor3 = "MenuBarBg" })
Create("Frame", { Parent = Bar, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BorderSizePixel = 0 }, { BackgroundColor3 = "Border" })
local ClearBtn = Create("TextButton", { Parent = Bar, Size = UDim2.new(0, 42, 1, -4), Position = UDim2.new(0, 3, 0, 2), Text = "Clear", Font = Theme.Font, TextSize = Theme.FontSize - 2, BorderSizePixel = 0 }, { BackgroundColor3 = "FrameBg", TextColor3 = "Text" })
local autoScroll = true
local AutoBtn = Create("TextButton", { Parent = Bar, Size = UDim2.new(0, 52, 1, -4), Position = UDim2.new(0, 48, 0, 2), Text = "Auto:ON", Font = Theme.Font, TextSize = Theme.FontSize - 2, BorderSizePixel = 0 }, { BackgroundColor3 = "Header", TextColor3 = "Text" })
local Filter = Create("TextBox", {
Parent = Bar, Size = UDim2.new(1, -106, 1, -4), Position = UDim2.new(0, 103, 0, 2),
Text = "", PlaceholderText = "Filtrele...", Font = Theme.Font, TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, BorderSizePixel = 0,
}, { BackgroundColor3 = "WindowBg", TextColor3 = "Text", PlaceholderColor3 = "TextDim" })
Create("UIPadding", { Parent = Filter, PaddingLeft = UDim.new(0, 4) })
​local LogHolder = Create("ScrollingFrame", {
Parent = Root, Position = UDim2.new(0, 0, 0, toolH), Size = UDim2.new(1, 0, 1, -(toolH + inputH)),
BackgroundColor3 = Color3.fromRGB(10, 10, 12), BorderSizePixel = 0, AutomaticCanvasSize = Enum.AutomaticSize.Y,
CanvasSize = UDim2.new(), ScrollBarThickness = 3,
}, { ScrollBarImageColor3 = "Scrollbar" })
Create("UIListLayout", { Parent = LogHolder, Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = LogHolder, PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) })
​local CmdBar = Create("Frame", { Parent = Root, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, inputH), BorderSizePixel = 0 }, { BackgroundColor3 = "MenuBarBg" })
Create("Frame", { Parent = CmdBar, Size = UDim2.new(1, 0, 0, 1), BorderSizePixel = 0 }, { BackgroundColor3 = "Border" })
Create("TextLabel", { Parent = CmdBar, Size = UDim2.new(0, 12, 1, 0), Position = UDim2.new(0, 4, 0, 0), BackgroundTransparency = 1, Text = ">", Font = Theme.Font, TextSize = Theme.FontSize - 1 }, { TextColor3 = "Accent" })
local CmdInput = Create("TextBox", {
Parent = CmdBar, Size = UDim2.new(1, -20, 1, -2), Position = UDim2.new(0, 16, 0, 1), BackgroundTransparency = 1,
Text = "", PlaceholderText = "Komut (help, clear)...", Font = Theme.Font, TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false,
}, { TextColor3 = "Text", PlaceholderColor3 = "TextDim" })
​if consoleWin then
consoleWin:_track(consoleWin.MainFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
Root.Size = UDim2.new(1, 0, 0, math.max(80, consoleWin.MainFrame.AbsoluteSize.Y / CurrentDPIScale - 30))
end))
end
​local console, entries, counter = { Window = consoleWin, Instance = Root }, {}, 0
Filter:GetPropertyChangedSignal("Text"):Connect(function()
local q = Filter.Text:lower()
for _, e in ipairs(entries) do e.Label.Visible = (q == "" or e.Raw:find(q, 1, true) ~= nil) end
end)
AutoBtn.MouseButton1Click:Connect(function()
autoScroll = not autoScroll
AutoBtn.Text = autoScroll and "Auto:ON" or "Auto:OFF"
AutoBtn.BackgroundColor3 = autoScroll and Theme.Header or Theme.FrameBg
end)
​local function push(prefix, text, col)
counter = counter + 1
local line = string.format("[%s] [%s] %s", os.date("%H:%M:%S"), prefix, tostring(text))
local q = Filter.Text:lower()
local L = Create("TextLabel", {
Parent = LogHolder, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1, Text = line, TextColor3 = col, Font = Theme.Font, TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, RichText = true,
Visible = (q == "" or line:lower():find(q, 1, true) ~= nil), LayoutOrder = counter,
})
table.insert(entries, { Label = L, Raw = line:lower() })
if #entries > maxLines then local old = table.remove(entries, 1); if old and old.Label then old.Label:Destroy() end end
if autoScroll then
task.defer(function() if LogHolder and LogHolder.Parent then LogHolder.CanvasPosition = Vector2.new(0, math.max(0, LogHolder.AbsoluteCanvasSize.Y)) end end)
end
end
​function console:Log(t) push("INFO", t, Theme.Text) end
function console:Info(t) push("INFO", t, Theme.Text) end
function console:Success(t) push("OK", t, Theme.Success) end
function console:Warn(t) push("WARN", t, Theme.Warning) end
function console:Error(t) push("ERR", t, Theme.Error) end
function console:Clear() for _, e in ipairs(entries) do if e.Label then e.Label:Destroy() end end; table.clear(entries) end
​ClearBtn.MouseButton1Click:Connect(function() console:Clear() end)
CmdInput.FocusLost:Connect(function(enter)
if not enter then return end
local cmd = CmdInput.Text; CmdInput.Text = ""
if cmd:gsub("%s+", "") == "" then return end
push("CMD", "> " .. cmd, Theme.Accent)
local low = cmd:lower():gsub("^%s+", ""):gsub("%s+$", "")
if low == "clear" or low == "cls" then console:Clear()
elseif low == "help" then console:Info("Komutlar: help, clear")
elseif onCommand then onCommand(cmd, console) end
end)
return console
end
​--======================================================
-- DAHİLİ ARAÇLAR (Style Editor, Metrics, Demo)
--======================================================
function ImUI:ShowStyleEditor()
local Win = ImUI:CreateWindow({ Title = "Style Editor", Width = 250, Height = 285 })
Win:AddCombo({
Text = "Tema", Options = { "Dark", "Classic", "Light" }, Default = CurrentThemeName,
Callback = function(v) ImUI:SetTheme(v) end,
})
Win:AddSlider({
Text = "DPI Ölçek", Min = 0.75, Max = 1.4, Step = 0.05, Decimals = 2, Default = CurrentDPIScale,
Callback = function(v) ImUI:SetDPIScale(v) end,
})
Win:AddSeparatorText("Canlı Renkler")
Win:AddColorPicker({ Text = "Accent", Default = Theme.Accent, Callback = function(c) ImUI:SetThemeColor("Accent", c); ImUI:SetThemeColor("BorderActive", c) end })
Win:AddColorPicker({ Text = "TitleBgActive", Default = Theme.TitleBgActive, Callback = function(c) ImUI:SetThemeColor("TitleBgActive", c); ImUI:SetThemeColor("Header", c) end })
Win:AddColorPicker({ Text = "WindowBg", Default = Theme.WindowBg, Callback = function(c) ImUI:SetThemeColor("WindowBg", c) end })
Win:AddColorPicker({ Text = "Border", Default = Theme.Border, Callback = function(c) ImUI:SetThemeColor("Border", c) end })
return Win
end
​function ImUI:ShowMetricsWindow()
local Win = ImUI:CreateWindow({ Title = "Metrics", Width = 230, Height = 155 })
local fpsLbl = Win:AddLabel("FPS: -- | Frame: -- ms")
local memLbl = Win:AddLabel("Mem: -- MB | Win: 0")
local plot = Win:AddPlotHistogram({ Text = "FPS (0-120)", Min = 0, Max = 120, MaxSamples = 40, Height = 48 })
local acc, frames = 0, 0
Win:_track(RunService.RenderStepped:Connect(function(dt)
acc = acc + dt; frames = frames + 1
if acc >= 0.25 then
local fps, ms, mem = math.floor(frames / acc + 0.5), (acc / frames) * 1000, math.floor(Stats:GetTotalMemoryUsageMb())
fpsLbl.Text = string.format("FPS: %d | %.2f ms", fps, ms)
memLbl.Text = string.format("Mem: %d MB | Win: %d", mem, #Windows)
plot.Push(fps, string.format("FPS: %d", fps))
acc, frames = 0, 0
end
end))
return Win
end
​function ImUI:ShowDemoWindow()
local Win = ImUI:CreateWindow({ Title = "TitsUI v3", Width = 275, Height = 325 })
Win:SetStatus("Sağ Shift: gizle/göster")
ImUI:SetToggleKey(Enum.KeyCode.RightShift)
Win:AddSearchBar("Widget ara...")
​local Bar = Win:AddMenuBar()
local Tools = Bar:AddMenu("Tools")
Tools:AddItem("Style Editor", function() ImUI:ShowStyleEditor() end)
Tools:AddItem("Metrics (FPS)", function() ImUI:ShowMetricsWindow() end)
Tools:AddItem("Ayrı Konsol", function()
local c = Win:AddConsole({ SeparateWindow = true, Title = "Console", Width = 290, Height = 185, OnCommand = function(cmd, con) con:Success(cmd) end })
c:Log("Konsol hazır.")
end)
Tools:AddSeparator()
Tools:AddCheckbox("Watermark", false, function(v) ImUI:SetWatermarkVisible(v, "TitsUI") end)
Tools:AddCheckbox("Keybind List", false, function(v) ImUI:SetKeybindListVisible(v) end)
​local CfgMenu = Bar:AddMenu("Config")
CfgMenu:AddItem("Kaydet (default)", function()
local ok, info = ImUI:SaveConfig("default")
ImUI:Notify({ Title = "Config", Text = ok and "Kaydedildi." or "JSON konsola yazıldı.", Type = ok and "Success" or "Info" })
if not ok then print(info) end
end)
CfgMenu:AddItem("Yükle (default)", function()
local ok, err = ImUI:LoadConfig("default")
ImUI:Notify({ Title = "Config", Text = ok and "Yüklendi." or tostring(err), Type = ok and "Success" or "Warn" })
end)
​local Tabs = Win:AddTabBar({ "Main", "Inputs", "Data", "Console" })
​local mTab = Tabs.Tab("Main")
local row = mTab:AddRow()
local b1 = row:AddButton({ Text = "Toast", Callback = function() ImUI:Notify({ Title = "TitsUI", Text = "Bildirim aktif." }) end })
row:AddButton({ Text = "Modal", Callback = function() ImUI:ShowModal({ Title = "Onay", Text = "İşlemi onaylıyor musun?", OnConfirm = function() Win:SetStatus("Onaylandı") end }) end })
Win:AddTooltip(b1, "Sağ altta bildirim açar")
​local depChk = mTab:AddCheckbox({ Text = "Gelişmiş Slider", Flag = "ShowAdv", Default = true })
local prog = mTab:AddProgressBar({ Text = "İlerleme", Default = 0.5 })
local spdSlider = mTab:AddSlider({
Text = "Hız", Flag = "Speed", Min = 0, Max = 100, Step = 0.5, Decimals = 1, Default = 50,
Callback = function(v) prog.Set(v / 100) end,
})
depChk:OnChanged(function(v) spdSlider.SetVisible(v) end)
​mTab:AddToggle({ Text = "Toggle", Flag = "DemoToggle", Default = false })
mTab:AddDragNumber({ Text = "DragFloat", Flag = "DemoDrag", Default = 10, Speed = 0.5, Decimals = 2 })
local node = mTab:AddTreeNode({ Text = "Kısayollar" })
node:AddKeybind({ Text = "Aksiyon", Flag = "ActionKey", Default = Enum.KeyCode.F, Mode = "Toggle", Callback = function(s) Win:SetStatus("Aksiyon: " .. tostring(s)) end })
​local iTab = Tabs.Tab("Inputs")
iTab:AddInputText({ Text = "Oyuncu", Flag = "PlayerName", Default = LocalPlayer.Name })
iTab:AddInputNumber({ Text = "Adet", Flag = "Count", Default = 5, Step = 1, Min = 0, Max = 100 })
iTab:AddInputVec3({ Text = "Pozisyon", Flag = "Pos", Default = Vector3.new(0, 10, 0) })
iTab:AddCombo({ Text = "Mod", Flag = "Mode", Options = { "Kolay", "Orta", "Zor" }, Default = "Orta" })
iTab:AddMultiCombo({ Text = "Katman", Flag = "Layers", Options = { "ESP", "Box", "Name", "Distance" }, Default = { "ESP" } })
iTab:AddRadioButtons({ Text = "Takım", Flag = "Team", Options = { "Kırmızı", "Mavi" }, Default = "Mavi", Horizontal = true })
iTab:AddColorPicker({ Text = "Renk", Flag = "AccentTest", Default = Theme.Accent })
​local dTab = Tabs.Tab("Data")
dTab:AddTable({
Columns = { "Modül", "Durum", "Not" },
Height = 95,
Rows = {
{ "Live Theme", "Aktif", "Anlık" },
{ "Flags/JSON", "Aktif", "Kayıt" },
{ "ContextMenu", "Aktif", "Sağ tık" },
{ "SortableTbl", "Aktif", "Başlık tık" },
},
})
dTab:AddListBox({ Height = 75, Items = { "Workspace", "Players", "Lighting", "ReplicatedStorage" } })
​local cTab = Tabs.Tab("Console")
local con = cTab:AddConsole({ SeparateWindow = false, Height = 165, OnCommand = function(cmd, c) c:Success("Alındı: " .. cmd) end })
con:Log("Gömülü konsol hazır.")
return Win
end
​local RunExample = true
if RunExample then
ImUI:ShowDemoWindow()
else
print("TitsUI loaded")
end
​return ImUI
