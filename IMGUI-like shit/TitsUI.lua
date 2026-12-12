--[[
ImStyleUI v2.0 - Dear ImGui / Iris Inspired Compact GUI Library (Roblox Luau)
Tek dosya: kütüphane + dahili Demo & Metrics pencereleri + örnek kullanım.
PC öncelikli, mobil uyumlu, çoklu pencere (multi-window) ve odak (focus) destekli.
​Öne Çıkan Özellikler:
- Gerçek Dear ImGui görünümü: keskin 1px çerçeveler, aktif/pasif başlık rengi,
çift tıkla katlama, köşeden boyutlandırma, pencere odaklama (Z-order), tema motoru.
- Sıfır bellek sızıntısı: tüm event bağlantıları pencere/widget silinince otomatik temizlenir.
- Zengin Widget Seti: Button, Checkbox, Toggle, Slider (Float/Step + çift tıkla değer gir),
DragNumber, InputText, InputNumber, InputVec3, Combo (aramalı), MultiCombo, RadioButtons,
ColorPicker (HSV 2D + Hue + RGB + Hex), ProgressBar, Keybind, Selectable/ListBox,
PlotLines / PlotHistogram, Table, TreeNode, CollapsingHeader, TabBar, Child, Row (SameLine),
MenuBar, StatusBar, Modal/Popup, Tooltip, Notification, 3DView (zoom+orbit), Image, Console.
- Geriye dönük tam uyumlu: eski ImUI API çağrılarının tamamı bozulmadan çalışır.
--]]
​local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Stats = game:GetService("Stats")
local Players = game:GetService("Players")
​local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local IsMobile = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
​--======================================================
-- TEMA PRESETLERİ (Dear ImGui Dark / Classic / Light / Dracula / Cherry)
--======================================================
local Themes = {
Dark = {
WindowBg = Color3.fromRGB(15, 15, 16),
ChildBg = Color3.fromRGB(20, 20, 22),
PopupBg = Color3.fromRGB(20, 20, 23),
TitleBg = Color3.fromRGB(10, 10, 11),
TitleBgActive = Color3.fromRGB(41, 74, 122),
TitleBgCollapsed = Color3.fromRGB(18, 18, 20),
MenuBarBg = Color3.fromRGB(26, 26, 29),
FrameBg = Color3.fromRGB(36, 46, 61),
FrameBgHover = Color3.fromRGB(52, 74, 104),
FrameBgActive = Color3.fromRGB(64, 96, 138),
Button = Color3.fromRGB(45, 86, 138),
ButtonHover = Color3.fromRGB(66, 130, 210),
ButtonActive = Color3.fromRGB(30, 105, 198),
Border = Color3.fromRGB(64, 64, 72),
BorderActive = Color3.fromRGB(66, 150, 250),
Accent = Color3.fromRGB(66, 150, 250),
AccentHover = Color3.fromRGB(95, 172, 255),
Header = Color3.fromRGB(45, 82, 130),
HeaderHover = Color3.fromRGB(60, 110, 175),
HeaderActive = Color3.fromRGB(66, 135, 220),
Text = Color3.fromRGB(240, 240, 242),
TextDim = Color3.fromRGB(145, 148, 156),
Separator = Color3.fromRGB(58, 58, 66),
Scrollbar = Color3.fromRGB(78, 78, 86),
Success = Color3.fromRGB(76, 186, 106),
Warning = Color3.fromRGB(232, 182, 56),
Error = Color3.fromRGB(220, 74, 74),
RowAlt = Color3.fromRGB(23, 24, 28),
CornerRadius = 0,
Font = Enum.Font.Code,
FontSize = IsMobile and 14 or 13,
RowHeight = IsMobile and 26 or 21,
Padding = 6,
},
Classic = {
WindowBg = Color3.fromRGB(16, 16, 20),
ChildBg = Color3.fromRGB(22, 22, 28),
PopupBg = Color3.fromRGB(22, 22, 28),
TitleBg = Color3.fromRGB(45, 45, 72),
TitleBgActive = Color3.fromRGB(70, 70, 128),
TitleBgCollapsed = Color3.fromRGB(36, 36, 56),
MenuBarBg = Color3.fromRGB(32, 32, 46),
FrameBg = Color3.fromRGB(58, 58, 86),
FrameBgHover = Color3.fromRGB(78, 78, 118),
FrameBgActive = Color3.fromRGB(96, 96, 146),
Button = Color3.fromRGB(78, 78, 134),
ButtonHover = Color3.fromRGB(102, 102, 172),
ButtonActive = Color3.fromRGB(116, 116, 198),
Border = Color3.fromRGB(95, 95, 118),
BorderActive = Color3.fromRGB(130, 130, 210),
Accent = Color3.fromRGB(122, 122, 218),
AccentHover = Color3.fromRGB(148, 148, 240),
Header = Color3.fromRGB(72, 72, 122),
HeaderHover = Color3.fromRGB(94, 94, 158),
HeaderActive = Color3.fromRGB(112, 112, 188),
Text = Color3.fromRGB(235, 235, 240),
TextDim = Color3.fromRGB(156, 156, 174),
Separator = Color3.fromRGB(82, 82, 104),
Scrollbar = Color3.fromRGB(100, 100, 130),
Success = Color3.fromRGB(84, 194, 118),
Warning = Color3.fromRGB(236, 186, 68),
Error = Color3.fromRGB(224, 80, 80),
RowAlt = Color3.fromRGB(25, 25, 34),
CornerRadius = 0,
Font = Enum.Font.Code,
FontSize = IsMobile and 14 or 13,
RowHeight = IsMobile and 26 or 21,
Padding = 6,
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
Button = Color3.fromRGB(208, 224, 246),
ButtonHover = Color3.fromRGB(178, 208, 246),
ButtonActive = Color3.fromRGB(142, 188, 244),
Border = Color3.fromRGB(176, 176, 186),
BorderActive = Color3.fromRGB(46, 126, 232),
Accent = Color3.fromRGB(46, 126, 232),
AccentHover = Color3.fromRGB(72, 146, 244),
Header = Color3.fromRGB(196, 216, 242),
HeaderHover = Color3.fromRGB(174, 202, 238),
HeaderActive = Color3.fromRGB(148, 186, 236),
Text = Color3.fromRGB(24, 24, 28),
TextDim = Color3.fromRGB(108, 112, 122),
Separator = Color3.fromRGB(194, 194, 204),
Scrollbar = Color3.fromRGB(168, 168, 178),
Success = Color3.fromRGB(36, 148, 72),
Warning = Color3.fromRGB(188, 134, 18),
Error = Color3.fromRGB(198, 52, 52),
RowAlt = Color3.fromRGB(230, 232, 236),
CornerRadius = 0,
Font = Enum.Font.Code,
FontSize = IsMobile and 14 or 13,
RowHeight = IsMobile and 26 or 21,
Padding = 6,
},
Dracula = {
WindowBg = Color3.fromRGB(30, 31, 41),
ChildBg = Color3.fromRGB(36, 38, 50),
PopupBg = Color3.fromRGB(38, 40, 54),
TitleBg = Color3.fromRGB(24, 25, 34),
TitleBgActive = Color3.fromRGB(68, 71, 90),
TitleBgCollapsed = Color3.fromRGB(28, 29, 38),
MenuBarBg = Color3.fromRGB(34, 36, 48),
FrameBg = Color3.fromRGB(52, 55, 70),
FrameBgHover = Color3.fromRGB(68, 71, 90),
FrameBgActive = Color3.fromRGB(84, 88, 112),
Button = Color3.fromRGB(98, 114, 164),
ButtonHover = Color3.fromRGB(139, 116, 208),
ButtonActive = Color3.fromRGB(189, 147, 249),
Border = Color3.fromRGB(68, 71, 90),
BorderActive = Color3.fromRGB(189, 147, 249),
Accent = Color3.fromRGB(189, 147, 249),
AccentHover = Color3.fromRGB(209, 176, 255),
Header = Color3.fromRGB(68, 71, 90),
HeaderHover = Color3.fromRGB(98, 114, 164),
HeaderActive = Color3.fromRGB(139, 116, 208),
Text = Color3.fromRGB(248, 248, 242),
TextDim = Color3.fromRGB(148, 158, 192),
Separator = Color3.fromRGB(68, 71, 90),
Scrollbar = Color3.fromRGB(98, 114, 164),
Success = Color3.fromRGB(80, 250, 123),
Warning = Color3.fromRGB(241, 250, 140),
Error = Color3.fromRGB(255, 85, 85),
RowAlt = Color3.fromRGB(38, 40, 52),
CornerRadius = 0,
Font = Enum.Font.Code,
FontSize = IsMobile and 14 or 13,
RowHeight = IsMobile and 26 or 21,
Padding = 6,
},
Cherry = {
WindowBg = Color3.fromRGB(18, 14, 16),
ChildBg = Color3.fromRGB(24, 18, 21),
PopupBg = Color3.fromRGB(26, 20, 23),
TitleBg = Color3.fromRGB(22, 16, 19),
TitleBgActive = Color3.fromRGB(118, 30, 54),
TitleBgCollapsed = Color3.fromRGB(24, 18, 21),
MenuBarBg = Color3.fromRGB(30, 22, 26),
FrameBg = Color3.fromRGB(48, 30, 38),
FrameBgHover = Color3.fromRGB(76, 38, 52),
FrameBgActive = Color3.fromRGB(108, 42, 64),
Button = Color3.fromRGB(116, 36, 60),
ButtonHover = Color3.fromRGB(168, 46, 80),
ButtonActive = Color3.fromRGB(204, 58, 96),
Border = Color3.fromRGB(82, 46, 58),
BorderActive = Color3.fromRGB(224, 72, 114),
Accent = Color3.fromRGB(214, 64, 106),
AccentHover = Color3.fromRGB(240, 92, 134),
Header = Color3.fromRGB(98, 34, 54),
HeaderHover = Color3.fromRGB(138, 44, 72),
HeaderActive = Color3.fromRGB(176, 52, 88),
Text = Color3.fromRGB(242, 236, 238),
TextDim = Color3.fromRGB(164, 144, 152),
Separator = Color3.fromRGB(72, 44, 54),
Scrollbar = Color3.fromRGB(116, 56, 74),
Success = Color3.fromRGB(88, 196, 116),
Warning = Color3.fromRGB(238, 186, 66),
Error = Color3.fromRGB(232, 72, 72),
RowAlt = Color3.fromRGB(26, 20, 23),
CornerRadius = 0,
Font = Enum.Font.Code,
FontSize = IsMobile and 14 or 13,
RowHeight = IsMobile and 26 or 21,
Padding = 6,
},
}
​local Theme = {}
for k, v in pairs(Themes.Dark) do
Theme[k] = v
end
local CurrentThemeName = "Dark"
​--======================================================
-- YARDIMCI FONKSİYONLAR
--======================================================
local function Create(className, props)
local inst = Instance.new(className)
for prop, value in pairs(props or {}) do
if prop ~= "Parent" then
inst[prop] = value
end
end
if props and props.Parent then
inst.Parent = props.Parent
end
return inst
end
​local ActiveTweens = setmetatable({}, { __mode = "k" })
local function Tween(instance, props, duration)
if not instance or not instance.Parent then return end
duration = duration or 0.08
if ActiveTweens[instance] then
pcall(function() ActiveTweens[instance]:Cancel() end)
end
local tw = TweenService:Create(
instance,
TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
props
)
ActiveTweens[instance] = tw
tw:Play()
return tw
end
​local function RoundStep(val, step, decimals)
if step and step > 0 then
val = math.floor((val / step) + 0.5) * step
end
if decimals ~= nil then
local mult = 10 ^ decimals
val = math.floor(val * mult + 0.5) / mult
end
return val
end
​local function FormatNumber(val, decimals, fmt)
if fmt then
local ok, res = pcall(string.format, fmt, val)
if ok then return res end
end
if decimals and decimals > 0 then
return string.format("%." .. tostring(decimals) .. "f", val)
end
if val == math.floor(val) then
return tostring(math.floor(val))
end
return string.format("%.2f", val)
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
local r = tonumber(hex:sub(1, 2), 16)
local g = tonumber(hex:sub(3, 4), 16)
local b = tonumber(hex:sub(5, 6), 16)
if r and g and b then
return Color3.fromRGB(r, g, b)
end
end
return nil
end
​local function SafeDisconnect(list)
if not list then return end
for i = #list, 1, -1 do
local conn = list[i]
if conn and typeof(conn) == "RBXScriptConnection" then
pcall(function() conn:Disconnect() end)
end
list[i] = nil
end
end
​--======================================================
-- CORE / WINDOW MANAGER (ImGui Context)
--======================================================
local ImUI = {}
ImUI.__index = ImUI
ImUI.Themes = Themes
ImUI.Theme = Theme
​-- Aynı anda yalnızca TEK bir sürüklenebilir widget/pencere input alır
local ActiveDrag = nil
local RootGui = nil
local TooltipLabel = nil
local NotifyHolder = nil
local Windows = {}
local TopZIndex = 10
local ToggleKeyCode = nil
local ToggleKeyConn = nil
local GlobalVisible = true
​local function EnsureRootGui()
if RootGui and RootGui.Parent then
return RootGui
end
​RootGui = Create("ScreenGui", {
Name = "ImStyleUI_Host",
Parent = PlayerGui,
ResetOnSpawn = false,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
IgnoreGuiInset = false,
})
​-- Paylaşılan Tooltip (ImGui::SetTooltip tek global overlay)
TooltipLabel = Create("TextLabel", {
Name = "GlobalTooltip",
Parent = RootGui,
Size = UDim2.new(0, 120, 0, 20),
AutomaticSize = Enum.AutomaticSize.XY,
BackgroundColor3 = Theme.PopupBg,
Text = "",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
BorderSizePixel = 0,
Visible = false,
ZIndex = 900,
})
Create("UIPadding", {
Parent = TooltipLabel,
PaddingTop = UDim.new(0, 3),
PaddingBottom = UDim.new(0, 3),
PaddingLeft = UDim.new(0, 6),
PaddingRight = UDim.new(0, 6),
})
Create("UIStroke", { Parent = TooltipLabel, Color = Theme.Border, Thickness = 1 })
​-- Sağ alt bildirim (Notification) konteyneri
NotifyHolder = Create("Frame", {
Name = "Notifications",
Parent = RootGui,
AnchorPoint = Vector2.new(1, 1),
Position = UDim2.new(1, -12, 1, -12),
Size = UDim2.new(0, 280, 1, -24),
BackgroundTransparency = 1,
ZIndex = 800,
})
Create("UIListLayout", {
Parent = NotifyHolder,
VerticalAlignment = Enum.VerticalAlignment.Bottom,
HorizontalAlignment = Enum.HorizontalAlignment.Right,
Padding = UDim.new(0, 6),
SortOrder = Enum.SortOrder.LayoutOrder,
})
​return RootGui
end
​local function FocusWindow(targetWin)
if not targetWin or not targetWin.MainFrame or not targetWin.MainFrame.Parent then return end
TopZIndex = TopZIndex + 2
if TopZIndex > 700 then
-- ZIndex taşmasını engelle, pencereleri yeniden sırala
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
​targetWin.MainFrame.ZIndex = TopZIndex
for _, w in ipairs(Windows) do
if w.TitleBar and w.TitleBar.Parent then
local isFocused = (w == targetWin)
w._focused = isFocused
local titleCol = isFocused and Theme.TitleBgActive or Theme.TitleBg
if w._collapsed and not isFocused then
titleCol = Theme.TitleBgCollapsed
end
Tween(w.TitleBar, { BackgroundColor3 = titleCol }, 0.08)
if w._borderStroke then
Tween(w._borderStroke, { Color = isFocused and Theme.BorderActive or Theme.Border }, 0.08)
end
end
end
end
​-- Tema değiştirme (yeni oluşturulan tüm pencere/widget'lara uygulanır)
function ImUI:SetTheme(themeOrName)
local src = type(themeOrName) == "string" and Themes[themeOrName] or themeOrName
if type(src) ~= "table" then return end
if type(themeOrName) == "string" then
CurrentThemeName = themeOrName
end
for k, v in pairs(src) do
Theme[k] = v
end
if TooltipLabel then
TooltipLabel.BackgroundColor3 = Theme.PopupBg
TooltipLabel.TextColor3 = Theme.Text
end
end
​function ImUI:GetTheme()
return Theme, CurrentThemeName
end
​-- Tüm GUI'yi açıp kapatan kısayol tuşu (örn. RightShift / Insert)
function ImUI:SetToggleKey(keyCode)
ToggleKeyCode = keyCode
if ToggleKeyConn then
ToggleKeyConn:Disconnect()
ToggleKeyConn = nil
end
if not keyCode or keyCode == Enum.KeyCode.Unknown then return end
ToggleKeyConn = UserInputService.InputBegan:Connect(function(input, gpe)
if not gpe and input.KeyCode == ToggleKeyCode then
ImUI:ToggleAll()
end
end)
end
​function ImUI:SetAllVisible(visible)
GlobalVisible = visible
if RootGui then
RootGui.Enabled = visible
end
end
​function ImUI:ToggleAll()
ImUI:SetAllVisible(not GlobalVisible)
end
​function ImUI:DestroyAll()
for i = #Windows, 1, -1 do
local w = Windows[i]
if w and w.Destroy then
w:Destroy()
end
end
table.clear(Windows)
if RootGui then
RootGui:Destroy()
RootGui = nil
TooltipLabel = nil
NotifyHolder = nil
end
end
​--======================================================
-- BİLDİRİM (ImGui Tarzı Toast Notification)
--======================================================
function ImUI:Notify(config)
config = config or {}
EnsureRootGui()
local title = config.Title or "Bildirim"
local message = config.Text or config.Message or ""
local duration = config.Duration or 3.5
local kind = (config.Type or "Info"):lower()
​local accent = Theme.Accent
if kind == "success" then accent = Theme.Success
elseif kind == "warn" or kind == "warning" then accent = Theme.Warning
elseif kind == "error" then accent = Theme.Error
end
​local Card = Create("Frame", {
Parent = NotifyHolder,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundColor3 = Theme.PopupBg,
BorderSizePixel = 0,
ClipsDescendants = true,
ZIndex = 810,
})
Create("UIStroke", { Parent = Card, Color = Theme.Border, Thickness = 1 })
​-- Sol renk şeridi
Create("Frame", {
Parent = Card,
Size = UDim2.new(0, 3, 1, 0),
BackgroundColor3 = accent,
BorderSizePixel = 0,
ZIndex = 812,
})
​local Inner = Create("Frame", {
Parent = Card,
Size = UDim2.new(1, -10, 0, 0),
Position = UDim2.new(0, 8, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
ZIndex = 811,
})
Create("UIListLayout", { Parent = Inner, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", {
Parent = Inner,
PaddingTop = UDim.new(0, 6),
PaddingBottom = UDim.new(0, 8),
PaddingRight = UDim.new(0, 6),
})
​Create("TextLabel", {
Parent = Inner,
Size = UDim2.new(1, 0, 0, 15),
BackgroundTransparency = 1,
Text = title,
TextColor3 = accent,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left,
LayoutOrder = 1,
ZIndex = 812,
})
​if message ~= "" then
Create("TextLabel", {
Parent = Inner,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
Text = tostring(message),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextWrapped = true,
TextXAlignment = Enum.TextXAlignment.Left,
LayoutOrder = 2,
ZIndex = 812,
})
end
​local TimerBar = Create("Frame", {
Parent = Card,
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, 2),
BackgroundColor3 = accent,
BorderSizePixel = 0,
ZIndex = 813,
})
​Tween(TimerBar, { Size = UDim2.new(0, 0, 0, 2) }, duration)
task.delay(duration, function()
if Card and Card.Parent then
Tween(Card, { BackgroundTransparency = 1 }, 0.15)
task.delay(0.16, function()
if Card and Card.Parent then Card:Destroy() end
end)
end
end)
​return Card
end
​-- İç bağlantı takip yardımcısı (tüm alt konteynerler kök pencerenin listesini paylaşır)
function ImUI:_track(conn)
if self._connections and conn then
table.insert(self._connections, conn)
end
return conn
end
​function ImUI:_next()
self._order = self._order + 1
return self._order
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
-- PENCERE OLUŞTURMA (ImGui::Begin)
--======================================================
function ImUI:CreateWindow(config)
config = config or {}
local title = config.Title or "Window"
local w = config.Width or (IsMobile and 290 or 340)
local h = config.Height or (IsMobile and 370 or 410)
local noClose = config.NoClose or false
local noResize = config.NoResize or false
local noCollapse = config.NoCollapse or false
local noMove = config.NoMove or false
​local ScreenGui = EnsureRootGui()
local connections = {}
​-- Çoklu pencereler üst üste binmesin diye hafif kademeli başlangıç pozisyonu
local cascade = (#Windows % 6) * 26
local startPos = config.Position or UDim2.new(0.5, -w / 2 + cascade, 0.5, -h / 2 + cascade)
​local MainFrame = Create("Frame", {
Name = "ImWindow_" .. title:gsub("[^%w_]", ""),
Parent = ScreenGui,
Size = UDim2.new(0, w, 0, h),
Position = startPos,
BackgroundColor3 = Theme.WindowBg,
BackgroundTransparency = 0.04,
BorderSizePixel = 0,
ClipsDescendants = true,
ZIndex = TopZIndex + 2,
})
local BorderStroke = Create("UIStroke", {
Parent = MainFrame,
Color = Theme.BorderActive,
Thickness = 1,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
})
if Theme.CornerRadius > 0 then
Create("UICorner", { Parent = MainFrame, CornerRadius = UDim.new(0, Theme.CornerRadius) })
end
​-- Title bar (ince, keskin ImGui başlık çubuğu)
local titleBarH = IsMobile and 26 or 22
local TitleBar = Create("Frame", {
Name = "TitleBar",
Parent = MainFrame,
Size = UDim2.new(1, 0, 0, titleBarH),
BackgroundColor3 = Theme.TitleBgActive,
BorderSizePixel = 0,
ZIndex = 2,
})
-- Başlık alt ayırıcı çizgi
Create("Frame", {
Parent = TitleBar,
Size = UDim2.new(1, 0, 0, 1),
Position = UDim2.new(0, 0, 1, -1),
BackgroundColor3 = Theme.Border,
BorderSizePixel = 0,
ZIndex = 3,
})
​local CollapseBtn = Create("TextButton", {
Parent = TitleBar,
Size = UDim2.new(0, 20, 1, 0),
Position = UDim2.new(0, 2, 0, 0),
BackgroundTransparency = 1,
Text = "▾",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
Visible = not noCollapse,
ZIndex = 3,
})
​local TitleLabel = Create("TextLabel", {
Parent = TitleBar,
Size = UDim2.new(1, noCollapse and -28 or -46, 1, 0),
Position = UDim2.new(0, noCollapse and 8 or 22, 0, 0),
BackgroundTransparency = 1,
Text = title,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 3,
})
​local CloseBtn = Create("TextButton", {
Parent = TitleBar,
Size = UDim2.new(0, 18, 0, 18),
Position = UDim2.new(1, -20, 0.5, -9),
BackgroundColor3 = Theme.TitleBgActive,
BackgroundTransparency = 1,
Text = "×",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize + 2,
BorderSizePixel = 0,
Visible = not noClose,
ZIndex = 3,
})
​-- Menü çubuğu ve durum çubuğu için dinamik yükseklik ofsetleri
local menuBarH = 0
local statusBarH = 0
​local Content = Create("ScrollingFrame", {
Name = "Content",
Parent = MainFrame,
Size = UDim2.new(1, -6, 1, -(titleBarH + 4)),
Position = UDim2.new(0, 3, 0, titleBarH + 2),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ScrollBarThickness = IsMobile and 5 or 4,
ScrollBarImageColor3 = Theme.Scrollbar,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
ZIndex = 2,
})
Create("UIListLayout", {
Parent = Content,
Padding = UDim.new(0, 4),
SortOrder = Enum.SortOrder.LayoutOrder,
})
Create("UIPadding", {
Parent = Content,
PaddingTop = UDim.new(0, 4),
PaddingBottom = UDim.new(0, 14),
PaddingLeft = UDim.new(0, 4),
PaddingRight = UDim.new(0, 6),
})
​local function updateContentBounds()
local topY = titleBarH + menuBarH + 2
Content.Position = UDim2.new(0, 3, 0, topY)
Content.Size = UDim2.new(1, -6, 1, -(topY + statusBarH + 2))
end
​-- Sağ alt köşeden yeniden boyutlandırma (ImGui ResizeGrip üçgeni)
local ResizeHandle = Create("TextButton", {
Parent = MainFrame,
Size = UDim2.new(0, IsMobile and 22 or 16, 0, IsMobile and 22 or 16),
Position = UDim2.new(1, -(IsMobile and 22 or 16), 1, -(IsMobile and 22 or 16)),
BackgroundTransparency = 1,
Text = "◢",
TextColor3 = Theme.Border,
Font = Theme.Font,
TextSize = IsMobile and 16 or 12,
Visible = not noResize,
ZIndex = 10,
})
​local win = setmetatable({
ScreenGui = ScreenGui,
MainFrame = MainFrame,
TitleBar = TitleBar,
TitleLabel = TitleLabel,
Content = Content,
_order = 0,
_connections = connections,
_borderStroke = BorderStroke,
_collapsed = false,
_expandedH = h,
_titleBarH = titleBarH,
_focused = true,
_updateBounds = updateContentBounds,
}, ImUI)
win._window = win
​table.insert(Windows, win)
FocusWindow(win)
​-- Pencereye herhangi bir tıklamada öne getir
table.insert(connections, MainFrame.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
FocusWindow(win)
end
end))
​-- Kapatma butonu hover efekti
table.insert(connections, CloseBtn.MouseEnter:Connect(function()
CloseBtn.BackgroundTransparency = 0
Tween(CloseBtn, { BackgroundColor3 = Theme.Error }, 0.08)
end))
table.insert(connections, CloseBtn.MouseLeave:Connect(function()
Tween(CloseBtn, { BackgroundTransparency = 1 }, 0.08)
end))
table.insert(connections, CloseBtn.MouseButton1Click:Connect(function()
if config.OnClose then
config.OnClose(win)
end
win:Destroy()
end))
​-- Katlama (Collapse) + Başlığa çift tıkla katla
local function setCollapsed(state)
if noCollapse then return end
win._collapsed = state
CollapseBtn.Text = state and "▸" or "▾"
Content.Visible = not state
if win._menuBar then win._menuBar.Visible = not state end
if win._statusBar then win._statusBar.Visible = not state end
ResizeHandle.Visible = (not noResize) and (not state)
Tween(MainFrame, {
Size = UDim2.new(0, MainFrame.AbsoluteSize.X, 0, state and titleBarH or win._expandedH),
}, 0.12)
end
​table.insert(connections, CollapseBtn.MouseButton1Click:Connect(function()
setCollapsed(not win._collapsed)
end))
​-- Sürükleme + çift tıklama ile katlama
local dragging = false
local dragStart, startPosDrag
local lastTitleClick = 0
​table.insert(connections, TitleBar.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
FocusWindow(win)
local now = os.clock()
if (now - lastTitleClick) < 0.28 and not noCollapse then
lastTitleClick = 0
setCollapsed(not win._collapsed)
return
end
lastTitleClick = now
​if noMove or ActiveDrag ~= nil then return end
ActiveDrag = TitleBar
dragging = true
dragStart = input.Position
startPosDrag = MainFrame.Position
end
end))
​-- Yeniden boyutlandırma
local resizing = false
local resizeStart, sizeStart
local MIN_W = config.MinWidth or 210
local MIN_H = config.MinHeight or 110
​table.insert(connections, ResizeHandle.MouseEnter:Connect(function()
Tween(ResizeHandle, { TextColor3 = Theme.Accent }, 0.08)
end))
table.insert(connections, ResizeHandle.MouseLeave:Connect(function()
if not resizing then Tween(ResizeHandle, { TextColor3 = Theme.Border }, 0.08) end
end))
table.insert(connections, ResizeHandle.InputBegan:Connect(function(input)
if noResize or win._collapsed or ActiveDrag ~= nil then return end
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
FocusWindow(win)
ActiveDrag = ResizeHandle
resizing = true
resizeStart = input.Position
sizeStart = MainFrame.Size
ResizeHandle.TextColor3 = Theme.AccentHover
end
end))
​table.insert(connections, UserInputService.InputChanged:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseMovement
and input.UserInputType ~= Enum.UserInputType.Touch then
return
end
if dragging and ActiveDrag == TitleBar then
local delta = input.Position - dragStart
MainFrame.Position = UDim2.new(
startPosDrag.X.Scale, startPosDrag.X.Offset + delta.X,
startPosDrag.Y.Scale, startPosDrag.Y.Offset + delta.Y
)
elseif resizing and ActiveDrag == ResizeHandle then
local delta = input.Position - resizeStart
local newW = math.max(MIN_W, sizeStart.X.Offset + delta.X)
local newH = math.max(MIN_H, sizeStart.Y.Offset + delta.Y)
MainFrame.Size = UDim2.new(0, newW, 0, newH)
if not win._collapsed then
win._expandedH = newH
end
end
end))
​table.insert(connections, UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
if dragging and ActiveDrag == TitleBar then
dragging = false
ActiveDrag = nil
end
if resizing and ActiveDrag == ResizeHandle then
resizing = false
ActiveDrag = nil
Tween(ResizeHandle, { TextColor3 = Theme.Border }, 0.1)
end
end
end))
​-- Pencere kontrol metodları
function win:SetTitle(newTitle)
TitleLabel.Text = tostring(newTitle)
end
function win:SetVisible(v)
MainFrame.Visible = v
if v then FocusWindow(win) end
end
function win:Toggle()
win:SetVisible(not MainFrame.Visible)
end
function win:SetCollapsed(state)
setCollapsed(state)
end
function win:SetSize(newW, newH)
win._expandedH = newH
MainFrame.Size = UDim2.new(0, newW, 0, win._collapsed and titleBarH or newH)
end
function win:SetPosition(x, y)
MainFrame.Position = typeof(x) == "UDim2" and x or UDim2.new(0, x, 0, y)
end
function win:Focus()
FocusWindow(win)
end
​-- ImGui::BeginMenuBar
function win:AddMenuBar()
if win._menuBar then return win._menuBarApi end
menuBarH = IsMobile and 24 or 20
local MenuBar = Create("Frame", {
Name = "MenuBar",
Parent = MainFrame,
Size = UDim2.new(1, 0, 0, menuBarH),
Position = UDim2.new(0, 0, 0, titleBarH),
BackgroundColor3 = Theme.MenuBarBg,
BorderSizePixel = 0,
ZIndex = 20,
})
Create("UIListLayout", {
Parent = MenuBar,
FillDirection = Enum.FillDirection.Horizontal,
Padding = UDim.new(0, 2),
SortOrder = Enum.SortOrder.LayoutOrder,
})
Create("UIPadding", { Parent = MenuBar, PaddingLeft = UDim.new(0, 4) })
Create("Frame", {
Parent = MenuBar,
Size = UDim2.new(1, 0, 0, 1),
Position = UDim2.new(0, 0, 1, -1),
BackgroundColor3 = Theme.Border,
BorderSizePixel = 0,
ZIndex = 21,
})
win._menuBar = MenuBar
updateContentBounds()
​local openMenu = nil
local function closeAllMenus()
if openMenu then
openMenu.Visible = false
openMenu = nil
end
end
​-- Dışarı tıklanınca açık menüyü kapat
win:_track(UserInputService.InputBegan:Connect(function(input)
if not openMenu then return end
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
local pos = input.Position
local p = openMenu.AbsolutePosition
local s = openMenu.AbsoluteSize
local mp = MenuBar.AbsolutePosition
local ms = MenuBar.AbsoluteSize
local insideDropdown = pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y
local insideBar = pos.X >= mp.X and pos.X <= mp.X + ms.X and pos.Y >= mp.Y and pos.Y <= mp.Y + ms.Y
if not insideDropdown and not insideBar then
closeAllMenus()
end
end
end))
​local api = {}
local menuOrder = 0
function api:AddMenu(label)
menuOrder = menuOrder + 1
local Btn = Create("TextButton", {
Parent = MenuBar,
Size = UDim2.new(0, math.max(42, #label * 7 + 16), 1, -1),
BackgroundColor3 = Theme.MenuBarBg,
Text = label,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
BorderSizePixel = 0,
AutoButtonColor = false,
LayoutOrder = menuOrder,
ZIndex = 22,
})
​local Dropdown = Create("Frame", {
Parent = ScreenGui,
Size = UDim2.new(0, 165, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundColor3 = Theme.PopupBg,
BorderSizePixel = 0,
Visible = false,
ZIndex = 850,
})
Create("UIStroke", { Parent = Dropdown, Color = Theme.Border, Thickness = 1 })
Create("UIListLayout", { Parent = Dropdown, SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", {
Parent = Dropdown,
PaddingTop = UDim.new(0, 3),
PaddingBottom = UDim.new(0, 3),
})
​win:_track(Btn.MouseEnter:Connect(function()
Btn.BackgroundColor3 = Theme.Header
if openMenu and openMenu ~= Dropdown then
openMenu.Visible = false
Dropdown.Position = UDim2.new(0, Btn.AbsolutePosition.X, 0, Btn.AbsolutePosition.Y + menuBarH)
Dropdown.Visible = true
openMenu = Dropdown
end
end))
win:_track(Btn.MouseLeave:Connect(function()
Btn.BackgroundColor3 = Theme.MenuBarBg
end))
win:_track(Btn.MouseButton1Click:Connect(function()
if openMenu == Dropdown then
closeAllMenus()
else
closeAllMenus()
Dropdown.Position = UDim2.new(0, Btn.AbsolutePosition.X, 0, Btn.AbsolutePosition.Y + menuBarH)
Dropdown.Visible = true
openMenu = Dropdown
end
end))
​-- Pencere silinince dropdown'u da sil
win:_track(MainFrame.Destroying:Connect(function()
if Dropdown and Dropdown.Parent then Dropdown:Destroy() end
end))
​local menuObj = {}
local itemOrder = 0
function menuObj:AddItem(text, callback, shortcut)
itemOrder = itemOrder + 1
local ItemBtn = Create("TextButton", {
Parent = Dropdown,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = Theme.PopupBg,
Text = "",
BorderSizePixel = 0,
AutoButtonColor = false,
LayoutOrder = itemOrder,
ZIndex = 851,
})
Create("TextLabel", {
Parent = ItemBtn,
Size = UDim2.new(1, shortcut and -56 or -12, 1, 0),
Position = UDim2.new(0, 8, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 852,
})
if shortcut then
Create("TextLabel", {
Parent = ItemBtn,
Size = UDim2.new(0, 50, 1, 0),
Position = UDim2.new(1, -54, 0, 0),
BackgroundTransparency = 1,
Text = shortcut,
TextColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Right,
ZIndex = 852,
})
end
ItemBtn.MouseEnter:Connect(function() ItemBtn.BackgroundColor3 = Theme.Header end)
ItemBtn.MouseLeave:Connect(function() ItemBtn.BackgroundColor3 = Theme.PopupBg end)
ItemBtn.MouseButton1Click:Connect(function()
closeAllMenus()
if callback then callback() end
end)
return ItemBtn
end
​function menuObj:AddCheckbox(text, default, callback)
itemOrder = itemOrder + 1
local state = default or false
local ItemBtn = Create("TextButton", {
Parent = Dropdown,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = Theme.PopupBg,
Text = "",
BorderSizePixel = 0,
AutoButtonColor = false,
LayoutOrder = itemOrder,
ZIndex = 851,
})
local CheckLbl = Create("TextLabel", {
Parent = ItemBtn,
Size = UDim2.new(0, 16, 1, 0),
Position = UDim2.new(0, 4, 0, 0),
BackgroundTransparency = 1,
Text = state and "✓" or "",
TextColor3 = Theme.Accent,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
ZIndex = 852,
})
Create("TextLabel", {
Parent = ItemBtn,
Size = UDim2.new(1, -24, 1, 0),
Position = UDim2.new(0, 20, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 852,
})
ItemBtn.MouseEnter:Connect(function() ItemBtn.BackgroundColor3 = Theme.Header end)
ItemBtn.MouseLeave:Connect(function() ItemBtn.BackgroundColor3 = Theme.PopupBg end)
ItemBtn.MouseButton1Click:Connect(function()
state = not state
CheckLbl.Text = state and "✓" or ""
if callback then callback(state) end
end)
return {
Set = function(v) state = v; CheckLbl.Text = v and "✓" or "" end,
Get = function() return state end,
}
end
​function menuObj:AddSeparator()
itemOrder = itemOrder + 1
local Wrap = Create("Frame", {
Parent = Dropdown,
Size = UDim2.new(1, 0, 0, 5),
BackgroundTransparency = 1,
LayoutOrder = itemOrder,
ZIndex = 851,
})
Create("Frame", {
Parent = Wrap,
Size = UDim2.new(1, -8, 0, 1),
Position = UDim2.new(0, 4, 0.5, 0),
BackgroundColor3 = Theme.Separator,
BorderSizePixel = 0,
ZIndex = 852,
})
end
​return menuObj
end
​win._menuBarApi = api
return api
end
​-- Alt durum çubuğu (StatusBar)
function win:SetStatus(text)
if not win._statusBar then
statusBarH = 18
local Bar = Create("Frame", {
Name = "StatusBar",
Parent = MainFrame,
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, statusBarH),
BackgroundColor3 = Theme.MenuBarBg,
BorderSizePixel = 0,
ZIndex = 4,
})
Create("Frame", {
Parent = Bar,
Size = UDim2.new(1, 0, 0, 1),
BackgroundColor3 = Theme.Border,
BorderSizePixel = 0,
ZIndex = 5,
})
win._statusLabel = Create("TextLabel", {
Parent = Bar,
Size = UDim2.new(1, -24, 1, 0),
Position = UDim2.new(0, 6, 0, 0),
BackgroundTransparency = 1,
Text = tostring(text or ""),
TextColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 5,
})
win._statusBar = Bar
updateContentBounds()
else
win._statusLabel.Text = tostring(text or "")
end
end
​function win:Destroy()
SafeDisconnect(connections)
for i, item in ipairs(Windows) do
if item == win then
table.remove(Windows, i)
break
end
end
if MainFrame and MainFrame.Parent then
MainFrame:Destroy()
end
end
​table.insert(connections, MainFrame.Destroying:Connect(function()
SafeDisconnect(connections)
end))
​return win
end
​--======================================================
-- LAYOUT / GRUPLAMA (SameLine/Row, Child, CollapsingHeader, TreeNode, TabBar)
--======================================================
​-- Yatay Satır (ImGui::SameLine / Columns karşılığı - yan yana widget koymak için)
function ImUI:AddRow(config)
config = config or {}
local height = config.Height or Theme.RowHeight
local padding = config.Padding or 4
​local RowFrame = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, height),
AutomaticSize = config.AutoHeight and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
Create("UIListLayout", {
Parent = RowFrame,
FillDirection = Enum.FillDirection.Horizontal,
VerticalAlignment = Enum.VerticalAlignment.Center,
Padding = UDim.new(0, padding),
SortOrder = Enum.SortOrder.LayoutOrder,
})
​local rowObj = self:_spawnContainer(RowFrame)
rowObj._isRow = true
return rowObj
end
​-- Alt Çerçeve (ImGui::BeginChild - kaydırılabilir veya sabit kenarlıklı iç kutu)
function ImUI:AddChild(config)
config = config or {}
local height = config.Height or 120
local border = config.Border ~= false
​local ChildFrame = Create("ScrollingFrame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, height),
BackgroundColor3 = Theme.ChildBg,
BorderSizePixel = 0,
ScrollBarThickness = 3,
ScrollBarImageColor3 = Theme.Scrollbar,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
LayoutOrder = self:_next(),
})
if border then
Create("UIStroke", { Parent = ChildFrame, Color = Theme.Border, Thickness = 1 })
end
Create("UIListLayout", {
Parent = ChildFrame,
Padding = UDim.new(0, 3),
SortOrder = Enum.SortOrder.LayoutOrder,
})
Create("UIPadding", {
Parent = ChildFrame,
PaddingTop = UDim.new(0, 4),
PaddingBottom = UDim.new(0, 4),
PaddingLeft = UDim.new(0, 5),
PaddingRight = UDim.new(0, 6),
})
​return self:_spawnContainer(ChildFrame)
end
​-- Katlanabilir Başlık (ImGui::CollapsingHeader - tam genişlik renkli başlık)
function ImUI:AddCollapsingHeader(config)
config = config or {}
local text = config.Text or "Header"
local defaultOpen = config.DefaultOpen or false
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
ClipsDescendants = true,
LayoutOrder = self:_next(),
AutomaticSize = Enum.AutomaticSize.Y,
})
​local HeaderBtn = Create("TextButton", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = Theme.Header,
Text = "",
BorderSizePixel = 0,
AutoButtonColor = false,
})
Create("UIStroke", { Parent = HeaderBtn, Color = Theme.Border, Thickness = 1 })
​local Arrow = Create("TextLabel", {
Parent = HeaderBtn,
Size = UDim2.new(0, 16, 1, 0),
Position = UDim2.new(0, 4, 0, 0),
Rotation = defaultOpen and 90 or 0,
BackgroundTransparency = 1,
Text = "▸",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
})
​Create("TextLabel", {
Parent = HeaderBtn,
Size = UDim2.new(1, -24, 1, 0),
Position = UDim2.new(0, 20, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left,
})
​local SubContent = Create("Frame", {
Parent = Holder,
Size = UDim2.new(1, -6, 0, 0),
Position = UDim2.new(0, 4, 0, Theme.RowHeight + 3),
BackgroundTransparency = 1,
Visible = defaultOpen,
AutomaticSize = Enum.AutomaticSize.Y,
})
Create("UIListLayout", { Parent = SubContent, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = SubContent, PaddingBottom = UDim.new(0, 4) })
​local open = defaultOpen
HeaderBtn.MouseEnter:Connect(function() Tween(HeaderBtn, { BackgroundColor3 = Theme.HeaderHover }, 0.08) end)
HeaderBtn.MouseLeave:Connect(function() Tween(HeaderBtn, { BackgroundColor3 = Theme.Header }, 0.08) end)
HeaderBtn.MouseButton1Click:Connect(function()
open = not open
SubContent.Visible = open
Tween(Arrow, { Rotation = open and 90 or 0 }, 0.1)
end)
​return self:_spawnContainer(SubContent)
end
​--======================================================
-- SEPARATOR / TEXT / BULLET / SPACING
--======================================================
function ImUI:AddSeparatorText(text)
local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, 18),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
Create("Frame", {
Parent = Holder,
Size = UDim2.new(0, 12, 0, 1),
Position = UDim2.new(0, 0, 0.5, 0),
BackgroundColor3 = Theme.Separator,
BorderSizePixel = 0,
})
local Lbl = Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(0, 0, 1, 0),
Position = UDim2.new(0, 16, 0, 0),
AutomaticSize = Enum.AutomaticSize.X,
BackgroundTransparency = 1,
Text = tostring(text),
TextColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
})
local RightLine = Create("Frame", {
Parent = Holder,
Size = UDim2.new(1, -24, 0, 1),
Position = UDim2.new(0, 22, 0.5, 0),
BackgroundColor3 = Theme.Separator,
BorderSizePixel = 0,
})
local function syncLine()
local w = Lbl.AbsoluteSize.X
RightLine.Position = UDim2.new(0, 22 + w, 0.5, 0)
RightLine.Size = UDim2.new(1, -(24 + w), 0, 1)
end
Lbl:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncLine)
task.defer(syncLine)
return Holder
end
​function ImUI:AddSeparator()
local Wrap = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, 5),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
Create("Frame", {
Parent = Wrap,
Size = UDim2.new(1, 0, 0, 1),
Position = UDim2.new(0, 0, 0.5, 0),
BackgroundColor3 = Theme.Separator,
BorderSizePixel = 0,
})
return Wrap
end
​function ImUI:AddSpacing(size)
return Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, size or 6),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
end
​function ImUI:AddLabel(text, color)
local isTable = type(text) == "table"
local txt = isTable and (text.Text or "") or tostring(text)
local col = isTable and text.Color or color or Theme.Text
local wrapped = isTable and text.Wrapped or false
​local Lbl = Create("TextLabel", {
Parent = self.Content,
Size = self._isRow and UDim2.new(0, 0, 1, 0) or UDim2.new(1, 0, 0, wrapped and 0 or Theme.RowHeight - 2),
AutomaticSize = self._isRow and Enum.AutomaticSize.X or (wrapped and Enum.AutomaticSize.Y or Enum.AutomaticSize.None),
BackgroundTransparency = 1,
Text = txt,
TextColor3 = col,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextWrapped = wrapped,
RichText = true,
TextXAlignment = Enum.TextXAlignment.Left,
LayoutOrder = self:_next(),
})
return Lbl
end
​function ImUI:AddTextWrapped(text, color)
return self:AddLabel({ Text = tostring(text), Color = color or Theme.Text, Wrapped = true })
end
​function ImUI:AddBulletText(text, color)
return self:AddLabel({ Text = "• " .. tostring(text), Color = color or Theme.Text, Wrapped = true })
end
​--======================================================
-- BUTTON (ImGui::Button)
--======================================================
function ImUI:AddButton(config)
config = config or {}
local text = config.Text or "Button"
local callback = config.Callback or function() end
local fullWidth = config.FullWidth or false
local width = config.Width
​local btnSize
if fullWidth and not self._isRow then
btnSize = UDim2.new(1, 0, 0, Theme.RowHeight)
elseif width then
btnSize = UDim2.new(0, width, 0, Theme.RowHeight)
else
btnSize = UDim2.new(0, math.max(66, #text * 7.5 + 18), 0, Theme.RowHeight)
end
​local Btn = Create("TextButton", {
Parent = self.Content,
Size = btnSize,
BackgroundColor3 = config.Color or Theme.Button,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
BorderSizePixel = 0,
AutoButtonColor = false,
LayoutOrder = self:_next(),
})
if Theme.CornerRadius > 0 then
Create("UICorner", { Parent = Btn, CornerRadius = UDim.new(0, Theme.CornerRadius) })
end
Create("UIStroke", { Parent = Btn, Color = Theme.Border, Thickness = 1 })
​local baseCol = config.Color or Theme.Button
Btn.MouseEnter:Connect(function() Tween(Btn, { BackgroundColor3 = Theme.ButtonHover }, 0.06) end)
Btn.MouseLeave:Connect(function() Tween(Btn, { BackgroundColor3 = baseCol }, 0.08) end)
Btn.MouseButton1Down:Connect(function() Tween(Btn, { BackgroundColor3 = Theme.ButtonActive }, 0.04) end)
Btn.MouseButton1Up:Connect(function() Tween(Btn, { BackgroundColor3 = Theme.ButtonHover }, 0.06) end)
Btn.MouseButton1Click:Connect(callback)
​return Btn
end
​--======================================================
-- CHECKBOX (ImGui::Checkbox)
--======================================================
function ImUI:AddCheckbox(config)
config = config or {}
local text = config.Text or "Checkbox"
local default = config.Default or false
local callback = config.Callback or function() end
local state = default
​local boxSize = IsMobile and 18 or 15
local Holder = Create("Frame", {
Parent = self.Content,
Size = self._isRow and UDim2.new(0, boxSize + #text * 7.5 + 14, 0, Theme.RowHeight) or UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
​local Box = Create("Frame", {
Parent = Holder,
Size = UDim2.new(0, boxSize, 0, boxSize),
Position = UDim2.new(0, 1, 0.5, -boxSize / 2),
BackgroundColor3 = Theme.FrameBg,
BorderSizePixel = 0,
})
Create("UIStroke", { Parent = Box, Color = Theme.Border, Thickness = 1 })
​local Check = Create("TextLabel", {
Parent = Box,
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Text = "✓",
TextTransparency = state and 0 or 1,
TextColor3 = Theme.Accent,
Font = Theme.Font,
TextSize = Theme.FontSize,
})
​Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(1, -(boxSize + 8), 1, 0),
Position = UDim2.new(0, boxSize + 7, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left,
})
​local ClickArea = Create("TextButton", {
Parent = Holder,
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Text = "",
})
​local function render(v, animate)
if animate then
Tween(Check, { TextTransparency = v and 0 or 1 }, 0.08)
Tween(Box, { BackgroundColor3 = v and Theme.FrameBgActive or Theme.FrameBg }, 0.08)
else
Check.TextTransparency = v and 0 or 1
Box.BackgroundColor3 = v and Theme.FrameBgActive or Theme.FrameBg
end
end
​ClickArea.MouseEnter:Connect(function() Tween(Box, { BackgroundColor3 = Theme.FrameBgHover }, 0.06) end)
ClickArea.MouseLeave:Connect(function() Tween(Box, { BackgroundColor3 = state and Theme.FrameBgActive or Theme.FrameBg }, 0.08) end)
ClickArea.MouseButton1Click:Connect(function()
state = not state
render(state, true)
callback(state)
end)
​return {
Set = function(v) state = v; render(v, false) end,
Get = function() return state end,
Instance = Holder,
}
end
​--======================================================
-- TOGGLE (Kompakt keskin ImGui/Iris switch)
--======================================================
function ImUI:AddToggle(config)
config = config or {}
local text = config.Text or "Toggle"
local default = config.Default or false
local callback = config.Callback or function() end
local state = default
​local trackW = IsMobile and 34 or 28
local trackH = IsMobile and 17 or 14
local knobSize = trackH - 4
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
​Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(1, -(trackW + 10), 1, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left,
})
​local Track = Create("Frame", {
Parent = Holder,
Size = UDim2.new(0, trackW, 0, trackH),
Position = UDim2.new(1, -trackW, 0.5, -trackH / 2),
BackgroundColor3 = state and Theme.FrameBgActive or Theme.FrameBg,
BorderSizePixel = 0,
})
Create("UIStroke", { Parent = Track, Color = Theme.Border, Thickness = 1 })
​local Knob = Create("Frame", {
Parent = Track,
Size = UDim2.new(0, knobSize, 0, knobSize),
Position = state and UDim2.new(1, -knobSize - 2, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
AnchorPoint = Vector2.new(0, 0.5),
BackgroundColor3 = state and Theme.Accent or Theme.TextDim,
BorderSizePixel = 0,
})
​local ClickArea = Create("TextButton", {
Parent = Holder,
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Text = "",
})
​local function render(v, animate)
local goalPos = v and UDim2.new(1, -knobSize - 2, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
local goalCol = v and Theme.Accent or Theme.TextDim
local trackCol = v and Theme.FrameBgActive or Theme.FrameBg
if animate then
Tween(Knob, { Position = goalPos, BackgroundColor3 = goalCol }, 0.08)
Tween(Track, { BackgroundColor3 = trackCol }, 0.08)
else
Knob.Position = goalPos
Knob.BackgroundColor3 = goalCol
Track.BackgroundColor3 = trackCol
end
end
​ClickArea.MouseButton1Click:Connect(function()
state = not state
render(state, true)
callback(state)
end)
​return {
Set = function(v) state = v; render(v, false) end,
Get = function() return state end,
Instance = Holder,
}
end
​--======================================================
-- SLIDER (ImGui::SliderInt / SliderFloat - Float, Step + Çift Tıkla Yaz!)
--======================================================
function ImUI:AddSlider(config)
config = config or {}
local text = config.Text or "Slider"
local min = config.Min or 0
local max = config.Max or 100
if max == min then max = min + 1 end
local step = config.Step or 1
local decimals = config.Decimals
if decimals == nil then
decimals = (step < 1) and 2 or 0
end
local fmt = config.Format
local value = math.clamp(config.Default ~= nil and config.Default or min, min, max)
local callback = config.Callback or function() end
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
​-- ImGui stili: sol %65 slider çubuğu, sağ %35 etiket (veya inline)
local Bar = Create("Frame", {
Parent = Holder,
Size = UDim2.new(0.65, -4, 1, 0),
BackgroundColor3 = Theme.FrameBg,
BorderSizePixel = 0,
ClipsDescendants = true,
})
local Stroke = Create("UIStroke", { Parent = Bar, Color = Theme.Border, Thickness = 1 })
​local Fill = Create("Frame", {
Parent = Bar,
Size = UDim2.new((value - min) / (max - min), 0, 1, 0),
BackgroundColor3 = Theme.Header,
BorderSizePixel = 0,
ZIndex = 1,
})
​local Grab = Create("Frame", {
Parent = Bar,
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.new(0, 8, 1, -4),
Position = UDim2.new((value - min) / (max - min), 0, 0.5, 0),
BackgroundColor3 = Theme.Accent,
BorderSizePixel = 0,
ZIndex = 2,
})
​local ValLabel = Create("TextLabel", {
Parent = Bar,
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Text = FormatNumber(value, decimals, fmt),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Center,
ZIndex = 3,
})
​-- Çift tıkla/Ctrl+Tıkla doğrudan değer yazma kutusu (klasik Dear ImGui özelliği!)
local EditBox = Create("TextBox", {
Parent = Bar,
Size = UDim2.new(1, -4, 1, 0),
Position = UDim2.new(0, 2, 0, 0),
BackgroundColor3 = Theme.WindowBg,
Text = "",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Center,
Visible = false,
ClearTextOnFocus = false,
ZIndex = 5,
})
​Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(0.35, 0, 1, 0),
Position = UDim2.new(0.65, 2, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
})
​local function render(v)
local rel = math.clamp((v - min) / (max - min), 0, 1)
Fill.Size = UDim2.new(rel, 0, 1, 0)
Grab.Position = UDim2.new(rel, 0, 0.5, 0)
ValLabel.Text = FormatNumber(v, decimals, fmt)
end
​local function setFromX(x)
if Bar.AbsoluteSize.X <= 0 then return end
local rel = math.clamp((x - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
local raw = min + (max - min) * rel
local nextVal = math.clamp(RoundStep(raw, step, decimals), min, max)
if nextVal ~= value then
value = nextVal
render(value)
callback(value)
end
end
​local lastClick = 0
self:_track(Bar.InputBegan:Connect(function(input)
if ActiveDrag ~= nil then return end
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
local now = os.clock()
local ctrlHeld = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
if ctrlHeld or (now - lastClick) < 0.28 then
lastClick = 0
EditBox.Text = FormatNumber(value, decimals)
EditBox.Visible = true
EditBox:CaptureFocus()
return
end
lastClick = now
ActiveDrag = Bar
Tween(Stroke, { Color = Theme.Accent }, 0.06)
Tween(Grab, { BackgroundColor3 = Theme.AccentHover }, 0.06)
setFromX(input.Position.X)
end
end))
​self:_track(EditBox.FocusLost:Connect(function()
EditBox.Visible = false
local n = tonumber(EditBox.Text)
if n then
value = math.clamp(RoundStep(n, step, decimals), min, max)
render(value)
callback(value)
end
end))
​self:_track(UserInputService.InputChanged:Connect(function(input)
if ActiveDrag ~= Bar then return end
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
setFromX(input.Position.X)
end
end))
​self:_track(UserInputService.InputEnded:Connect(function(input)
if ActiveDrag ~= Bar then return end
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
ActiveDrag = nil
Tween(Stroke, { Color = Theme.Border }, 0.1)
Tween(Grab, { BackgroundColor3 = Theme.Accent }, 0.1)
end
end))
​return {
Set = function(v)
value = math.clamp(RoundStep(v, step, decimals), min, max)
render(value)
end,
Get = function() return value end,
Instance = Holder,
}
end
​--======================================================
-- DRAG NUMBER (ImGui::DragFloat / DragInt - yatay sürükleyerek sayı değiştir)
--======================================================
function ImUI:AddDragNumber(config)
config = config or {}
local text = config.Text or "Drag"
local value = config.Default or 0
local speed = config.Speed or 0.5
local min = config.Min
local max = config.Max
local decimals = config.Decimals ~= nil and config.Decimals or 2
local callback = config.Callback or function() end
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
​local Box = Create("Frame", {
Parent = Holder,
Size = UDim2.new(0.65, -4, 1, 0),
BackgroundColor3 = Theme.FrameBg,
BorderSizePixel = 0,
})
local Stroke = Create("UIStroke", { Parent = Box, Color = Theme.Border, Thickness = 1 })
​local ValLabel = Create("TextLabel", {
Parent = Box,
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Text = FormatNumber(value, decimals),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
})
​local EditBox = Create("TextBox", {
Parent = Box,
Size = UDim2.new(1, -4, 1, 0),
Position = UDim2.new(0, 2, 0, 0),
BackgroundColor3 = Theme.WindowBg,
Text = "",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
Visible = false,
ClearTextOnFocus = false,
ZIndex = 5,
})
​Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(0.35, 0, 1, 0),
Position = UDim2.new(0.65, 2, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
})
​local function apply(v)
if min ~= nil then v = math.max(min, v) end
if max ~= nil then v = math.min(max, v) end
value = RoundStep(v, nil, decimals)
ValLabel.Text = FormatNumber(value, decimals)
callback(value)
end
​local startX, startVal
local lastClick = 0
self:_track(Box.InputBegan:Connect(function(input)
if ActiveDrag ~= nil then return end
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
local now = os.clock()
if (now - lastClick) < 0.28 then
lastClick = 0
EditBox.Text = FormatNumber(value, decimals)
EditBox.Visible = true
EditBox:CaptureFocus()
return
end
lastClick = now
ActiveDrag = Box
startX = input.Position.X
startVal = value
Tween(Stroke, { Color = Theme.Accent }, 0.06)
Tween(Box, { BackgroundColor3 = Theme.FrameBgActive }, 0.06)
end
end))
​self:_track(EditBox.FocusLost:Connect(function()
EditBox.Visible = false
local n = tonumber(EditBox.Text)
if n then apply(n) end
end))
​self:_track(UserInputService.InputChanged:Connect(function(input)
if ActiveDrag ~= Box then return end
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
local mult = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) and 0.1 or 1
local dx = input.Position.X - startX
apply(startVal + dx * speed * 0.2 * mult)
end
end))
​self:_track(UserInputService.InputEnded:Connect(function(input)
if ActiveDrag ~= Box then return end
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
ActiveDrag = nil
Tween(Stroke, { Color = Theme.Border }, 0.1)
Tween(Box, { BackgroundColor3 = Theme.FrameBg }, 0.1)
end
end))
​return {
Set = function(v)
value = RoundStep(v, nil, decimals)
ValLabel.Text = FormatNumber(value, decimals)
end,
Get = function() return value end,
Instance = Holder,
}
end
​--======================================================
-- INPUT VEC3 (ImGui::DragFloat3 - X/Y/Z renkli Vector3 editörü)
--======================================================
function ImUI:AddInputVec3(config)
config = config or {}
local text = config.Text or "Vector3"
local vec = config.Default or Vector3.new(0, 0, 0)
local speed = config.Speed or 0.5
local decimals = config.Decimals ~= nil and config.Decimals or 2
local callback = config.Callback or function() end
local vals = { vec.X, vec.Y, vec.Z }
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
​local Fields = Create("Frame", {
Parent = Holder,
Size = UDim2.new(0.65, -4, 1, 0),
BackgroundTransparency = 1,
})
​local axes = {
{ Name = "X", Color = Color3.fromRGB(210, 68, 68) },
{ Name = "Y", Color = Color3.fromRGB(78, 184, 92) },
{ Name = "Z", Color = Color3.fromRGB(66, 142, 236) },
}
local boxes = {}
​for i, ax in ipairs(axes) do
local cellW = 1 / 3
local Cell = Create("Frame", {
Parent = Fields,
Size = UDim2.new(cellW, -2, 1, 0),
Position = UDim2.new((i - 1) * cellW, (i - 1) * 1, 0, 0),
BackgroundColor3 = Theme.FrameBg,
BorderSizePixel = 0,
})
Create("UIStroke", { Parent = Cell, Color = Theme.Border, Thickness = 1 })
Create("Frame", {
Parent = Cell,
Size = UDim2.new(0, 3, 1, 0),
BackgroundColor3 = ax.Color,
BorderSizePixel = 0,
})
local TB = Create("TextBox", {
Parent = Cell,
Size = UDim2.new(1, -5, 1, 0),
Position = UDim2.new(0, 4, 0, 0),
BackgroundTransparency = 1,
Text = FormatNumber(vals[i], decimals),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
ClearTextOnFocus = false,
})
boxes[i] = TB
​TB.FocusLost:Connect(function()
local n = tonumber(TB.Text)
if n then
vals[i] = RoundStep(n, nil, decimals)
TB.Text = FormatNumber(vals[i], decimals)
callback(Vector3.new(vals[1], vals[2], vals[3]))
else
TB.Text = FormatNumber(vals[i], decimals)
end
end)
end
​Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(0.35, 0, 1, 0),
Position = UDim2.new(0.65, 2, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
})
​return {
Set = function(v)
vals[1], vals[2], vals[3] = v.X, v.Y, v.Z
for i = 1, 3 do
boxes[i].Text = FormatNumber(vals[i], decimals)
end
end,
Get = function() return Vector3.new(vals[1], vals[2], vals[3]) end,
Instance = Holder,
}
end
​--======================================================
-- COMBO / DROPDOWN (ImGui::Combo - seçili vurgu + ok animasyonu + opsiyonel arama)
--======================================================
function ImUI:AddCombo(config)
config = config or {}
local text = config.Text or "Combo"
local options = config.Options or {}
local selected = config.Default or options[1] or ""
local searchable = config.Searchable or (#options >= 8)
local callback = config.Callback or function() end
local open = false
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = Theme.FrameBg,
BorderSizePixel = 0,
ClipsDescendants = true,
LayoutOrder = self:_next(),
ZIndex = 3,
})
Create("UIStroke", { Parent = Holder, Color = Theme.Border, Thickness = 1 })
​local Header = Create("TextButton", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
Text = "",
ZIndex = 3,
})
local DisplayLbl = Create("TextLabel", {
Parent = Header,
Size = UDim2.new(1, -24, 1, 0),
Position = UDim2.new(0, 6, 0, 0),
BackgroundTransparency = 1,
Text = text .. ": " .. tostring(selected),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 3,
})
local Arrow = Create("TextLabel", {
Parent = Header,
Size = UDim2.new(0, 18, 1, 0),
Position = UDim2.new(1, -20, 0, 0),
BackgroundTransparency = 1,
Text = "▾",
TextColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize,
ZIndex = 3,
})
​local searchH = searchable and Theme.RowHeight or 0
local SearchBox
if searchable then
SearchBox = Create("TextBox", {
Parent = Holder,
Size = UDim2.new(1, -4, 0, Theme.RowHeight - 2),
Position = UDim2.new(0, 2, 0, Theme.RowHeight + 1),
BackgroundColor3 = Theme.WindowBg,
Text = "",
PlaceholderText = "Ara...",
TextColor3 = Theme.Text,
PlaceholderColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left,
ClearTextOnFocus = false,
BorderSizePixel = 0,
ZIndex = 4,
})
Create("UIPadding", { Parent = SearchBox, PaddingLeft = UDim.new(0, 6) })
end
​local maxListH = Theme.RowHeight * 6
local List = Create("ScrollingFrame", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, math.min(maxListH, #options * Theme.RowHeight)),
Position = UDim2.new(0, 0, 0, Theme.RowHeight + searchH),
BackgroundColor3 = Theme.PopupBg,
BorderSizePixel = 0,
ScrollBarThickness = 3,
ScrollBarImageColor3 = Theme.Scrollbar,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ZIndex = 4,
})
Create("UIListLayout", { Parent = List, SortOrder = Enum.SortOrder.LayoutOrder })
​local optButtons = {}
local function getOpenHeight()
local visibleCount = 0
for _, item in ipairs(optButtons) do
if item.Btn.Visible then visibleCount = visibleCount + 1 end
end
local listH = math.min(maxListH, math.max(1, visibleCount) * Theme.RowHeight)
List.Size = UDim2.new(1, 0, 0, listH)
return Theme.RowHeight + searchH + listH
end
​local function rebuildOptions(newOpts)
options = newOpts or {}
for _, item in ipairs(optButtons) do
item.Btn:Destroy()
end
table.clear(optButtons)
​for i, opt in ipairs(options) do
local isSel = (opt == selected)
local OptBtn = Create("TextButton", {
Parent = List,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = isSel and Theme.Header or Theme.PopupBg,
Text = "  " .. tostring(opt),
TextColor3 = isSel and Theme.Text or Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
BorderSizePixel = 0,
AutoButtonColor = false,
LayoutOrder = i,
ZIndex = 5,
})
OptBtn.MouseEnter:Connect(function()
OptBtn.BackgroundColor3 = Theme.HeaderHover
OptBtn.TextColor3 = Theme.Text
end)
OptBtn.MouseLeave:Connect(function()
local selNow = (opt == selected)
OptBtn.BackgroundColor3 = selNow and Theme.Header or Theme.PopupBg
OptBtn.TextColor3 = selNow and Theme.Text or Theme.TextDim
end)
OptBtn.MouseButton1Click:Connect(function()
selected = opt
DisplayLbl.Text = text .. ": " .. tostring(selected)
for _, it in ipairs(optButtons) do
local s = (it.Value == selected)
it.Btn.BackgroundColor3 = s and Theme.Header or Theme.PopupBg
it.Btn.TextColor3 = s and Theme.Text or Theme.TextDim
end
callback(selected)
open = false
Tween(Arrow, { Rotation = 0 }, 0.1)
Tween(Holder, { Size = UDim2.new(1, 0, 0, Theme.RowHeight) }, 0.1)
end)
table.insert(optButtons, { Btn = OptBtn, Value = opt })
end
end
​rebuildOptions(options)
​if SearchBox then
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
local q = SearchBox.Text:lower()
for _, item in ipairs(optButtons) do
item.Btn.Visible = (q == "" or tostring(item.Value):lower():find(q, 1, true) ~= nil)
end
if open then
Holder.Size = UDim2.new(1, 0, 0, getOpenHeight())
end
end)
end
​Header.MouseButton1Click:Connect(function()
open = not open
Tween(Arrow, { Rotation = open and 180 or 0 }, 0.1)
Tween(Holder, { Size = UDim2.new(1, 0, 0, open and getOpenHeight() or Theme.RowHeight) }, 0.12)
end)
​return {
Set = function(v)
selected = v
DisplayLbl.Text = text .. ": " .. tostring(v)
for _, it in ipairs(optButtons) do
local s = (it.Value == selected)
it.Btn.BackgroundColor3 = s and Theme.Header or Theme.PopupBg
it.Btn.TextColor3 = s and Theme.Text or Theme.TextDim
end
end,
Get = function() return selected end,
SetOptions = rebuildOptions,
Instance = Holder,
}
end
​--======================================================
-- MULTI COMBO (Çoklu seçimli ImGui açılır listesi)
--======================================================
function ImUI:AddMultiCombo(config)
config = config or {}
local text = config.Text or "MultiCombo"
local options = config.Options or {}
local selectedMap = {}
for _, v in ipairs(config.Default or {}) do
selectedMap[v] = true
end
local callback = config.Callback or function() end
local open = false
​local function summaryText()
local list = {}
for _, opt in ipairs(options) do
if selectedMap[opt] then table.insert(list, tostring(opt)) end
end
if #list == 0 then return "Yok" end
if #list <= 2 then return table.concat(list, ", ") end
return tostring(#list) .. " seçili"
end
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = Theme.FrameBg,
BorderSizePixel = 0,
ClipsDescendants = true,
LayoutOrder = self:_next(),
ZIndex = 3,
})
Create("UIStroke", { Parent = Holder, Color = Theme.Border, Thickness = 1 })
​local Header = Create("TextButton", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
Text = "",
ZIndex = 3,
})
local DisplayLbl = Create("TextLabel", {
Parent = Header,
Size = UDim2.new(1, -24, 1, 0),
Position = UDim2.new(0, 6, 0, 0),
BackgroundTransparency = 1,
Text = text .. ": " .. summaryText(),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 3,
})
local Arrow = Create("TextLabel", {
Parent = Header,
Size = UDim2.new(0, 18, 1, 0),
Position = UDim2.new(1, -20, 0, 0),
BackgroundTransparency = 1,
Text = "▾",
TextColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize,
ZIndex = 3,
})
​local maxListH = Theme.RowHeight * 6
local List = Create("ScrollingFrame", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, math.min(maxListH, #options * Theme.RowHeight)),
Position = UDim2.new(0, 0, 0, Theme.RowHeight),
BackgroundColor3 = Theme.PopupBg,
BorderSizePixel = 0,
ScrollBarThickness = 3,
ScrollBarImageColor3 = Theme.Scrollbar,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ZIndex = 4,
})
Create("UIListLayout", { Parent = List, SortOrder = Enum.SortOrder.LayoutOrder })
​local function getSelectedArray()
local out = {}
for _, opt in ipairs(options) do
if selectedMap[opt] then table.insert(out, opt) end
end
return out
end
​for i, opt in ipairs(options) do
local OptBtn = Create("TextButton", {
Parent = List,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = selectedMap[opt] and Theme.Header or Theme.PopupBg,
Text = (selectedMap[opt] and " [✓] " or " [ ] ") .. tostring(opt),
TextColor3 = selectedMap[opt] and Theme.Text or Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
BorderSizePixel = 0,
AutoButtonColor = false,
LayoutOrder = i,
ZIndex = 5,
})
OptBtn.MouseButton1Click:Connect(function()
selectedMap[opt] = not selectedMap[opt]
local s = selectedMap[opt]
OptBtn.Text = (s and " [✓] " or " [ ] ") .. tostring(opt)
OptBtn.BackgroundColor3 = s and Theme.Header or Theme.PopupBg
OptBtn.TextColor3 = s and Theme.Text or Theme.TextDim
DisplayLbl.Text = text .. ": " .. summaryText()
callback(getSelectedArray(), selectedMap)
end)
end
​Header.MouseButton1Click:Connect(function()
open = not open
Tween(Arrow, { Rotation = open and 180 or 0 }, 0.1)
local targetH = open and (Theme.RowHeight + math.min(maxListH, #options * Theme.RowHeight)) or Theme.RowHeight
Tween(Holder, { Size = UDim2.new(1, 0, 0, targetH) }, 0.12)
end)
​return {
Get = getSelectedArray,
GetMap = function() return selectedMap end,
Instance = Holder,
}
end
​--======================================================
-- INPUT TEXT (ImGui::InputText)
--======================================================
function ImUI:AddInputText(config)
config = config or {}
local text = config.Text or "Input"
local placeholder = config.Placeholder or ""
local default = config.Default or ""
local callback = config.Callback or function() end
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
​local Box = Create("Frame", {
Parent = Holder,
Size = UDim2.new(0.65, -4, 1, 0),
BackgroundColor3 = Theme.FrameBg,
BorderSizePixel = 0,
})
local Stroke = Create("UIStroke", { Parent = Box, Color = Theme.Border, Thickness = 1 })
​local TextBox = Create("TextBox", {
Parent = Box,
Size = UDim2.new(1, -8, 1, 0),
Position = UDim2.new(0, 4, 0, 0),
BackgroundTransparency = 1,
Text = default,
PlaceholderText = placeholder,
TextColor3 = Theme.Text,
PlaceholderColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
ClearTextOnFocus = false,
TextXAlignment = Enum.TextXAlignment.Left,
})
​Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(0.35, 0, 1, 0),
Position = UDim2.new(0.65, 2, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
})
​TextBox.Focused:Connect(function() Tween(Stroke, { Color = Theme.Accent }, 0.08) end)
TextBox.FocusLost:Connect(function(enterPressed)
Tween(Stroke, { Color = Theme.Border }, 0.08)
callback(TextBox.Text, enterPressed)
end)
​return {
Set = function(v) TextBox.Text = tostring(v) end,
Get = function() return TextBox.Text end,
Instance = Holder,
}
end
​--======================================================
-- INPUT NUMBER (ImGui::InputInt / InputFloat)
--======================================================
function ImUI:AddInputNumber(config)
config = config or {}
local text = config.Text or "Number"
local default = config.Default or 0
local step = config.Step or 1
local min = config.Min
local max = config.Max
local callback = config.Callback or function() end
local value = default
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
​local Box = Create("Frame", {
Parent = Holder,
Size = UDim2.new(0.65, -4, 1, 0),
BackgroundColor3 = Theme.FrameBg,
BorderSizePixel = 0,
})
Create("UIStroke", { Parent = Box, Color = Theme.Border, Thickness = 1 })
​local btnW = IsMobile and 24 or 20
local MinusBtn = Create("TextButton", {
Parent = Box,
Size = UDim2.new(0, btnW, 1, 0),
BackgroundColor3 = Theme.Button,
Text = "-",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
BorderSizePixel = 0,
})
local ValueBox = Create("TextBox", {
Parent = Box,
Size = UDim2.new(1, -btnW * 2, 1, 0),
Position = UDim2.new(0, btnW, 0, 0),
BackgroundTransparency = 1,
Text = tostring(value),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Center,
ClearTextOnFocus = false,
})
local PlusBtn = Create("TextButton", {
Parent = Box,
Size = UDim2.new(0, btnW, 1, 0),
Position = UDim2.new(1, -btnW, 0, 0),
BackgroundColor3 = Theme.Button,
Text = "+",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
BorderSizePixel = 0,
})
​Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(0.35, 0, 1, 0),
Position = UDim2.new(0.65, 2, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
})
​local function setValue(v)
if min ~= nil then v = math.max(min, v) end
if max ~= nil then v = math.min(max, v) end
value = v
ValueBox.Text = tostring(value)
callback(value)
end
​MinusBtn.MouseButton1Click:Connect(function() setValue(value - step) end)
PlusBtn.MouseButton1Click:Connect(function() setValue(value + step) end)
ValueBox.FocusLost:Connect(function()
local n = tonumber(ValueBox.Text)
setValue(n or value)
end)
​return { Set = setValue, Get = function() return value end, Instance = Holder }
end
​--======================================================
-- RADIO BUTTON GROUP (ImGui::RadioButton - dikey veya yatay)
--======================================================
function ImUI:AddRadioButtons(config)
config = config or {}
local text = config.Text
local options = config.Options or {}
local selected = config.Default or options[1]
local horizontal = config.Horizontal or false
local callback = config.Callback or function() end
local buttons = {}
​if text then self:AddSeparatorText(text) end
​local parentContainer = self.Content
if horizontal then
local Row = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
Create("UIListLayout", {
Parent = Row,
FillDirection = Enum.FillDirection.Horizontal,
Padding = UDim.new(0, 10),
SortOrder = Enum.SortOrder.LayoutOrder,
})
parentContainer = Row
end
​for idx, opt in ipairs(options) do
local circleSize = IsMobile and 17 or 14
local Holder = Create("Frame", {
Parent = parentContainer,
Size = horizontal and UDim2.new(0, circleSize + #tostring(opt) * 7.5 + 10, 0, Theme.RowHeight) or UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = horizontal and idx or self:_next(),
})
​local Circle = Create("Frame", {
Parent = Holder,
Size = UDim2.new(0, circleSize, 0, circleSize),
Position = UDim2.new(0, 2, 0.5, -circleSize / 2),
BackgroundColor3 = Theme.FrameBg,
BorderSizePixel = 0,
})
Create("UICorner", { Parent = Circle, CornerRadius = UDim.new(1, 0) })
Create("UIStroke", { Parent = Circle, Color = Theme.Border, Thickness = 1 })
​local dotSize = circleSize - 6
local Dot = Create("Frame", {
Parent = Circle,
Size = UDim2.new(0, dotSize, 0, dotSize),
Position = UDim2.new(0.5, -dotSize / 2, 0.5, -dotSize / 2),
BackgroundColor3 = Theme.Accent,
BackgroundTransparency = (opt == selected) and 0 or 1,
BorderSizePixel = 0,
})
Create("UICorner", { Parent = Dot, CornerRadius = UDim.new(1, 0) })
​Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(1, -(circleSize + 8), 1, 0),
Position = UDim2.new(0, circleSize + 7, 0, 0),
BackgroundTransparency = 1,
Text = tostring(opt),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left,
})
​local ClickArea = Create("TextButton", {
Parent = Holder,
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Text = "",
})
​buttons[opt] = Dot
ClickArea.MouseButton1Click:Connect(function()
selected = opt
for k, d in pairs(buttons) do
d.BackgroundTransparency = (k == selected) and 0 or 1
end
callback(selected)
end)
end
​return {
Set = function(v)
selected = v
for k, d in pairs(buttons) do d.BackgroundTransparency = (k == selected) and 0 or 1 end
end,
Get = function() return selected end,
}
end
​--======================================================
-- PROGRESS BAR (ImGui::ProgressBar)
--======================================================
function ImUI:AddProgressBar(config)
config = config or {}
local text = config.Text or ""
local default = math.clamp(config.Default or 0, 0, 1)
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = Theme.FrameBg,
BorderSizePixel = 0,
LayoutOrder = self:_next(),
})
Create("UIStroke", { Parent = Holder, Color = Theme.Border, Thickness = 1 })
​local Fill = Create("Frame", {
Parent = Holder,
Size = UDim2.new(default, 0, 1, 0),
BackgroundColor3 = config.Color or Theme.Accent,
BorderSizePixel = 0,
})
​local Label = Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Text = text ~= "" and (text .. " (" .. math.floor(default * 100) .. "%)") or (math.floor(default * 100) .. "%"),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Center,
ZIndex = 2,
})
​return {
Set = function(v, customText)
v = math.clamp(v, 0, 1)
Tween(Fill, { Size = UDim2.new(v, 0, 1, 0) }, 0.1)
if customText ~= nil then
Label.Text = tostring(customText)
else
Label.Text = text ~= "" and (text .. " (" .. math.floor(v * 100) .. "%)") or (math.floor(v * 100) .. "%")
end
end,
Instance = Holder,
}
end
​--======================================================
-- COLOR PICKER (ImGui::ColorEdit3 - HSV 2D Kare + Hue Çubuğu + Hex!)
--======================================================
function ImUI:AddColorPicker(config)
config = config or {}
local text = config.Text or "Color"
local color = config.Default or Color3.fromRGB(66, 150, 250)
local callback = config.Callback or function() end
local h, s, v = color:ToHSV()
local expanded = config.DefaultOpen or false
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
Create("UIListLayout", { Parent = Holder, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder })
​-- Kompakt üst satır: renk kutusu + HEX + etiket (tıklayınca HSV paneli açılır)
local Header = Create("Frame", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = 1,
})
​local SwatchBtn = Create("TextButton", {
Parent = Header,
Size = UDim2.new(0, Theme.RowHeight, 1, -2),
Position = UDim2.new(0, 0, 0, 1),
BackgroundColor3 = color,
Text = "",
BorderSizePixel = 0,
AutoButtonColor = false,
})
Create("UIStroke", { Parent = SwatchBtn, Color = Theme.Border, Thickness = 1 })
​local HexBox = Create("TextBox", {
Parent = Header,
Size = UDim2.new(0, 74, 1, 0),
Position = UDim2.new(0, Theme.RowHeight + 5, 0, 0),
BackgroundColor3 = Theme.FrameBg,
Text = ColorToHex(color),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
BorderSizePixel = 0,
ClearTextOnFocus = false,
})
Create("UIStroke", { Parent = HexBox, Color = Theme.Border, Thickness = 1 })
​local TitleBtn = Create("TextButton", {
Parent = Header,
Size = UDim2.new(1, -(Theme.RowHeight + 84), 1, 0),
Position = UDim2.new(0, Theme.RowHeight + 84, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
})
​-- Açılabilir HSV Picker Paneli
local PickerPanel = Create("Frame", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, 128),
BackgroundColor3 = Theme.ChildBg,
BorderSizePixel = 0,
Visible = expanded,
LayoutOrder = 2,
})
Create("UIStroke", { Parent = PickerPanel, Color = Theme.Border, Thickness = 1 })
Create("UIPadding", {
Parent = PickerPanel,
PaddingTop = UDim.new(0, 6),
PaddingBottom = UDim.new(0, 6),
PaddingLeft = UDim.new(0, 6),
PaddingRight = UDim.new(0, 6),
})
​-- 2D Saturation / Value alanı
local SVBox = Create("Frame", {
Parent = PickerPanel,
Size = UDim2.new(1, -24, 1, -20),
BackgroundColor3 = Color3.fromHSV(h, 1, 1),
BorderSizePixel = 0,
ClipsDescendants = true,
})
Create("UIStroke", { Parent = SVBox, Color = Theme.Border, Thickness = 1 })
​-- Soldan sağa beyaz -> şeffaf (Saturation)
local SatGradFrame = Create("Frame", {
Parent = SVBox,
Size = UDim2.new(1, 0, 1, 0),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 2,
})
Create("UIGradient", {
Parent = SatGradFrame,
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(1, 1),
}),
})
​-- Yukarıdan aşağıya şeffaf -> siyah (Value)
local ValGradFrame = Create("Frame", {
Parent = SVBox,
Size = UDim2.new(1, 0, 1, 0),
BackgroundColor3 = Color3.new(0, 0, 0),
BorderSizePixel = 0,
ZIndex = 3,
})
Create("UIGradient", {
Parent = ValGradFrame,
Rotation = 90,
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(1, 0),
}),
})
​local SVKnob = Create("Frame", {
Parent = SVBox,
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.new(0, 8, 0, 8),
Position = UDim2.new(s, 0, 1 - v, 0),
BackgroundTransparency = 1,
ZIndex = 5,
})
Create("UICorner", { Parent = SVKnob, CornerRadius = UDim.new(1, 0) })
Create("UIStroke", { Parent = SVKnob, Color = Color3.new(1, 1, 1), Thickness = 1.5 })
​-- Sağ dikey Hue çubuğu
local HueBar = Create("Frame", {
Parent = PickerPanel,
Size = UDim2.new(0, 16, 1, -20),
Position = UDim2.new(1, -16, 0, 0),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
})
Create("UIStroke", { Parent = HueBar, Color = Theme.Border, Thickness = 1 })
Create("UIGradient", {
Parent = HueBar,
Rotation = 90,
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.00, Color3.fromHSV(0.00, 1, 1)),
ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
ColorSequenceKeypoint.new(0.50, Color3.fromHSV(0.50, 1, 1)),
ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)),
ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
ColorSequenceKeypoint.new(1.00, Color3.fromHSV(1.00, 1, 1)),
}),
})
local HueCursor = Create("Frame", {
Parent = HueBar,
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.new(1, 4, 0, 3),
Position = UDim2.new(0.5, 0, h, 0),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 5,
})
​local RgbLabel = Create("TextLabel", {
Parent = PickerPanel,
Size = UDim2.new(1, 0, 0, 16),
Position = UDim2.new(0, 0, 1, -16),
BackgroundTransparency = 1,
TextColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left,
})
​local function syncUI(fireCallback)
color = Color3.fromHSV(h, s, v)
SwatchBtn.BackgroundColor3 = color
SVBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
SVKnob.Position = UDim2.new(s, 0, 1 - v, 0)
HueCursor.Position = UDim2.new(0.5, 0, h, 0)
HexBox.Text = ColorToHex(color)
RgbLabel.Text = string.format(
"RGB: %d, %d, %d",
math.floor(color.R * 255 + 0.5),
math.floor(color.G * 255 + 0.5),
math.floor(color.B * 255 + 0.5)
)
if fireCallback then
callback(color)
end
end
syncUI(false)
​local function togglePicker()
expanded = not expanded
PickerPanel.Visible = expanded
end
SwatchBtn.MouseButton1Click:Connect(togglePicker)
TitleBtn.MouseButton1Click:Connect(togglePicker)
​local function updateSV(pos)
if SVBox.AbsoluteSize.X <= 0 or SVBox.AbsoluteSize.Y <= 0 then return end
s = math.clamp((pos.X - SVBox.AbsolutePosition.X) / SVBox.AbsoluteSize.X, 0, 1)
v = 1 - math.clamp((pos.Y - SVBox.AbsolutePosition.Y) / SVBox.AbsoluteSize.Y, 0, 1)
syncUI(true)
end
​local function updateHue(pos)
if HueBar.AbsoluteSize.Y <= 0 then return end
h = math.clamp((pos.Y - HueBar.AbsolutePosition.Y) / HueBar.AbsoluteSize.Y, 0, 0.999)
syncUI(true)
end
​self:_track(SVBox.InputBegan:Connect(function(input)
if ActiveDrag ~= nil then return end
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
ActiveDrag = SVBox
updateSV(input.Position)
end
end))
​self:_track(HueBar.InputBegan:Connect(function(input)
if ActiveDrag ~= nil then return end
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
ActiveDrag = HueBar
updateHue(input.Position)
end
end))
​self:_track(UserInputService.InputChanged:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseMovement
and input.UserInputType ~= Enum.UserInputType.Touch then
return
end
if ActiveDrag == SVBox then
updateSV(input.Position)
elseif ActiveDrag == HueBar then
updateHue(input.Position)
end
end))
​self:_track(UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
if ActiveDrag == SVBox or ActiveDrag == HueBar then
ActiveDrag = nil
end
end
end))
​HexBox.FocusLost:Connect(function()
local parsed = HexToColor(HexBox.Text)
if parsed then
h, s, v = parsed:ToHSV()
syncUI(true)
else
HexBox.Text = ColorToHex(color)
end
end)
​return {
Set = function(c)
h, s, v = c:ToHSV()
syncUI(false)
end,
Get = function() return color end,
Instance = Holder,
}
end
​--======================================================
-- KEYBIND (ESC/Backspace ile temizleme destekli)
--======================================================
function ImUI:AddKeybind(config)
config = config or {}
local text = config.Text or "Keybind"
local key = config.Default or Enum.KeyCode.Unknown
local callback = config.Callback or function() end
local onChanged = config.OnChanged
local listening = false
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
})
​Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(0.6, 0, 1, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left,
})
​local KeyBtn = Create("TextButton", {
Parent = Holder,
Size = UDim2.new(0.4, 0, 1, -2),
Position = UDim2.new(0.6, 0, 0, 1),
BackgroundColor3 = Theme.FrameBg,
Text = "[" .. key.Name .. "]",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
BorderSizePixel = 0,
})
local Stroke = Create("UIStroke", { Parent = KeyBtn, Color = Theme.Border, Thickness = 1 })
​KeyBtn.MouseButton1Click:Connect(function()
listening = true
KeyBtn.Text = "[...]"
Tween(Stroke, { Color = Theme.Accent }, 0.08)
end)
​self:_track(UserInputService.InputBegan:Connect(function(input, gpe)
if listening and input.UserInputType == Enum.UserInputType.Keyboard then
if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
key = Enum.KeyCode.Unknown
else
key = input.KeyCode
end
KeyBtn.Text = "[" .. key.Name .. "]"
listening = false
Tween(Stroke, { Color = Theme.Border }, 0.08)
if onChanged then onChanged(key) end
elseif not gpe and key ~= Enum.KeyCode.Unknown and input.KeyCode == key then
callback(key)
end
end))
​return {
Set = function(v) key = v; KeyBtn.Text = "[" .. v.Name .. "]" end,
Get = function() return key end,
Instance = Holder,
}
end
​--======================================================
-- LISTBOX / SELECTABLE (ImGui::ListBox)
--======================================================
function ImUI:AddListBox(config)
config = config or {}
local text = config.Text
local items = config.Items or config.Options or {}
local height = config.Height or 100
local selected = config.Default or items[1]
local callback = config.Callback or function() end
​if text then self:AddSeparatorText(text) end
​local List = Create("ScrollingFrame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, height),
BackgroundColor3 = Theme.ChildBg,
BorderSizePixel = 0,
ScrollBarThickness = 3,
ScrollBarImageColor3 = Theme.Scrollbar,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
LayoutOrder = self:_next(),
})
Create("UIStroke", { Parent = List, Color = Theme.Border, Thickness = 1 })
Create("UIListLayout", { Parent = List, SortOrder = Enum.SortOrder.LayoutOrder })
​local buttons = {}
local function populate(newItems)
items = newItems or {}
for _, b in ipairs(buttons) do b.Btn:Destroy() end
table.clear(buttons)
​for i, item in ipairs(items) do
local isSel = (item == selected)
local Btn = Create("TextButton", {
Parent = List,
Size = UDim2.new(1, 0, 0, Theme.RowHeight - 1),
BackgroundColor3 = isSel and Theme.Header or Theme.ChildBg,
Text = " " .. tostring(item),
TextColor3 = isSel and Theme.Text or Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
BorderSizePixel = 0,
AutoButtonColor = false,
LayoutOrder = i,
})
Btn.MouseEnter:Connect(function()
if item ~= selected then Btn.BackgroundColor3 = Theme.FrameBgHover end
end)
Btn.MouseLeave:Connect(function()
Btn.BackgroundColor3 = (item == selected) and Theme.Header or Theme.ChildBg
end)
Btn.MouseButton1Click:Connect(function()
selected = item
for _, entry in ipairs(buttons) do
local s = (entry.Value == selected)
entry.Btn.BackgroundColor3 = s and Theme.Header or Theme.ChildBg
entry.Btn.TextColor3 = s and Theme.Text or Theme.TextDim
end
callback(selected, i)
end)
table.insert(buttons, { Btn = Btn, Value = item })
end
end
​populate(items)
​return {
Set = function(v)
selected = v
for _, entry in ipairs(buttons) do
local s = (entry.Value == selected)
entry.Btn.BackgroundColor3 = s and Theme.Header or Theme.ChildBg
entry.Btn.TextColor3 = s and Theme.Text or Theme.TextDim
end
end,
Get = function() return selected end,
SetItems = populate,
Instance = List,
}
end
​--======================================================
-- PLOT HISTOGRAM / PLOT LINES (ImGui::PlotHistogram / PlotLines)
--======================================================
function ImUI:AddPlotHistogram(config)
config = config or {}
local text = config.Text or ""
local maxSamples = config.MaxSamples or 45
local height = config.Height or 64
local minVal = config.Min or 0
local maxVal = config.Max or 100
local autoScale = config.AutoScale or false
local barColor = config.Color or Theme.Accent
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, height),
BackgroundColor3 = Theme.ChildBg,
BorderSizePixel = 0,
ClipsDescendants = true,
LayoutOrder = self:_next(),
})
Create("UIStroke", { Parent = Holder, Color = Theme.Border, Thickness = 1 })
​local BarsFrame = Create("Frame", {
Parent = Holder,
Size = UDim2.new(1, -6, 1, -18),
Position = UDim2.new(0, 3, 0, 15),
BackgroundTransparency = 1,
})
​local OverlayLbl = Create("TextLabel", {
Parent = Holder,
Size = UDim2.new(1, -8, 0, 14),
Position = UDim2.new(0, 4, 0, 1),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 4,
})
​local samples = {}
local bars = {}
local barW = 1 / maxSamples
for i = 1, maxSamples do
samples[i] = minVal
bars[i] = Create("Frame", {
Parent = BarsFrame,
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new((i - 1) * barW, 0, 1, 0),
Size = UDim2.new(barW, -1, 0, 1),
BackgroundColor3 = barColor,
BorderSizePixel = 0,
})
end
​local function render(overlayText)
local lo, hi = minVal, maxVal
if autoScale then
lo, hi = math.huge, -math.huge
for i = 1, maxSamples do
if samples[i] < lo then lo = samples[i] end
if samples[i] > hi then hi = samples[i] end
end
if hi <= lo then hi = lo + 1 end
end
local span = math.max(0.0001, hi - lo)
for i = 1, maxSamples do
local norm = math.clamp((samples[i] - lo) / span, 0, 1)
bars[i].Size = UDim2.new(barW, -1, norm, 0)
end
if overlayText then
OverlayLbl.Text = overlayText
end
end
​if config.Values then
for _, val in ipairs(config.Values) do
table.remove(samples, 1)
table.insert(samples, val)
end
render(text)
end
​return {
Push = function(val, overlayText)
table.remove(samples, 1)
table.insert(samples, val)
render(overlayText)
end,
SetValues = function(arr, overlayText)
for i = 1, maxSamples do
samples[i] = arr[i] or minVal
end
render(overlayText)
end,
Instance = Holder,
}
end
​--======================================================
-- TABLE (ImGui::BeginTable - sütun başlıkları + zebra satırlar)
--======================================================
function ImUI:AddTable(config)
config = config or {}
local columns = config.Columns or { "Col 1", "Col 2" }
local height = config.Height or 120
local colCount = math.max(1, #columns)
​local Wrapper = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, height),
BackgroundColor3 = Theme.ChildBg,
BorderSizePixel = 0,
ClipsDescendants = true,
LayoutOrder = self:_next(),
})
Create("UIStroke", { Parent = Wrapper, Color = Theme.Border, Thickness = 1 })
​-- Başlık satırı
local HeaderRow = Create("Frame", {
Parent = Wrapper,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = Theme.Header,
BorderSizePixel = 0,
})
for i, colName in ipairs(columns) do
Create("TextLabel", {
Parent = HeaderRow,
Size = UDim2.new(1 / colCount, -6, 1, 0),
Position = UDim2.new((i - 1) / colCount, 4, 0, 0),
BackgroundTransparency = 1,
Text = tostring(colName),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
})
end
​local Body = Create("ScrollingFrame", {
Parent = Wrapper,
Size = UDim2.new(1, 0, 1, -Theme.RowHeight),
Position = UDim2.new(0, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ScrollBarThickness = 3,
ScrollBarImageColor3 = Theme.Scrollbar,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
})
Create("UIListLayout", { Parent = Body, SortOrder = Enum.SortOrder.LayoutOrder })
​local rows = {}
local tableApi = { Instance = Wrapper }
​function tableApi:AddRow(cells, rowColor)
local idx = #rows + 1
local Row = Create("Frame", {
Parent = Body,
Size = UDim2.new(1, 0, 0, Theme.RowHeight - 1),
BackgroundColor3 = rowColor or ((idx % 2 == 0) and Theme.RowAlt or Theme.ChildBg),
BorderSizePixel = 0,
LayoutOrder = idx,
})
for i = 1, colCount do
Create("TextLabel", {
Parent = Row,
Size = UDim2.new(1 / colCount, -6, 1, 0),
Position = UDim2.new((i - 1) / colCount, 4, 0, 0),
BackgroundTransparency = 1,
Text = tostring(cells[i] ~= nil and cells[i] or ""),
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
})
end
table.insert(rows, Row)
return Row
end
​function tableApi:Clear()
for _, r in ipairs(rows) do
if r and r.Parent then r:Destroy() end
end
table.clear(rows)
end
​if config.Rows then
for _, r in ipairs(config.Rows) do
tableApi:AddRow(r)
end
end
​return tableApi
end
​--======================================================
-- MODAL / POPUP DIALOG (ImGui::BeginPopupModal)
--======================================================
function ImUI:ShowModal(config)
config = config or {}
local ScreenGui = EnsureRootGui()
local title = config.Title or "Onay"
local message = config.Text or ""
local buttons = config.Buttons or {
{ Text = "Tamam", Color = Theme.Button, Callback = config.OnConfirm },
{ Text = "İptal", Color = Theme.FrameBg, Callback = config.OnCancel },
}
​local Backdrop = Create("TextButton", {
Parent = ScreenGui,
Size = UDim2.new(1, 0, 1, 0),
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 0.55,
Text = "",
AutoButtonColor = false,
ZIndex = 920,
})
​local Dialog = Create("Frame", {
Parent = Backdrop,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(0, config.Width or 300, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundColor3 = Theme.WindowBg,
BorderSizePixel = 0,
ZIndex = 921,
})
Create("UIStroke", { Parent = Dialog, Color = Theme.BorderActive, Thickness = 1 })
​local TitleBar = Create("Frame", {
Parent = Dialog,
Size = UDim2.new(1, 0, 0, 22),
BackgroundColor3 = Theme.TitleBgActive,
BorderSizePixel = 0,
ZIndex = 922,
})
Create("TextLabel", {
Parent = TitleBar,
Size = UDim2.new(1, -12, 1, 0),
Position = UDim2.new(0, 8, 0, 0),
BackgroundTransparency = 1,
Text = title,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 923,
})
​local Body = Create("Frame", {
Parent = Dialog,
Size = UDim2.new(1, 0, 0, 0),
Position = UDim2.new(0, 0, 0, 22),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
ZIndex = 922,
})
Create("UIListLayout", { Parent = Body, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", {
Parent = Body,
PaddingTop = UDim.new(0, 10),
PaddingBottom = UDim.new(0, 10),
PaddingLeft = UDim.new(0, 10),
PaddingRight = UDim.new(0, 10),
})
​if message ~= "" then
Create("TextLabel", {
Parent = Body,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
Text = message,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextWrapped = true,
TextXAlignment = Enum.TextXAlignment.Left,
LayoutOrder = 1,
ZIndex = 923,
})
end
​local BtnRow = Create("Frame", {
Parent = Body,
Size = UDim2.new(1, 0, 0, Theme.RowHeight + 2),
BackgroundTransparency = 1,
LayoutOrder = 2,
ZIndex = 923,
})
Create("UIListLayout", {
Parent = BtnRow,
FillDirection = Enum.FillDirection.Horizontal,
HorizontalAlignment = Enum.HorizontalAlignment.Right,
Padding = UDim.new(0, 6),
})
​local function close()
if Backdrop and Backdrop.Parent then Backdrop:Destroy() end
end
​for _, b in ipairs(buttons) do
local Btn = Create("TextButton", {
Parent = BtnRow,
Size = UDim2.new(0, math.max(70, #(b.Text or "OK") * 8 + 16), 0, Theme.RowHeight),
BackgroundColor3 = b.Color or Theme.Button,
Text = b.Text or "OK",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
BorderSizePixel = 0,
ZIndex = 924,
})
Create("UIStroke", { Parent = Btn, Color = Theme.Border, Thickness = 1 })
Btn.MouseButton1Click:Connect(function()
close()
if b.Callback then b.Callback() end
end)
end
​return { Close = close }
end
​--======================================================
-- TREE NODE (ImGui::TreeNode - hiyerarşi rehber çizgisiyle)
--======================================================
function ImUI:AddTreeNode(config)
config = config or {}
local text = config.Text or "Node"
local defaultOpen = config.DefaultOpen or false
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
ClipsDescendants = true,
LayoutOrder = self:_next(),
AutomaticSize = Enum.AutomaticSize.Y,
})
​local HeaderBtn = Create("TextButton", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundColor3 = Theme.WindowBg,
BackgroundTransparency = 1,
Text = "",
BorderSizePixel = 0,
AutoButtonColor = false,
})
​local Arrow = Create("TextLabel", {
Parent = HeaderBtn,
Size = UDim2.new(0, 16, 1, 0),
Position = UDim2.new(0, 2, 0, 0),
Rotation = defaultOpen and 90 or 0,
BackgroundTransparency = 1,
Text = "▸",
TextColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize,
})
​Create("TextLabel", {
Parent = HeaderBtn,
Size = UDim2.new(1, -22, 1, 0),
Position = UDim2.new(0, 18, 0, 0),
BackgroundTransparency = 1,
Text = text,
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize,
TextXAlignment = Enum.TextXAlignment.Left,
})
​local SubWrap = Create("Frame", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, 0),
Position = UDim2.new(0, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
Visible = defaultOpen,
AutomaticSize = Enum.AutomaticSize.Y,
})
​-- Klasik ImGui dikey girinti çizgisi
Create("Frame", {
Parent = SubWrap,
Size = UDim2.new(0, 1, 1, -4),
Position = UDim2.new(0, 8, 0, 2),
BackgroundColor3 = Theme.Separator,
BorderSizePixel = 0,
})
​local SubContent = Create("Frame", {
Parent = SubWrap,
Size = UDim2.new(1, -14, 0, 0),
Position = UDim2.new(0, 14, 0, 0),
BackgroundTransparency = 1,
AutomaticSize = Enum.AutomaticSize.Y,
})
Create("UIListLayout", { Parent = SubContent, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder })
Create("UIPadding", { Parent = SubContent, PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 4) })
​local open = defaultOpen
HeaderBtn.MouseEnter:Connect(function()
HeaderBtn.BackgroundTransparency = 0
HeaderBtn.BackgroundColor3 = Theme.FrameBgHover
end)
HeaderBtn.MouseLeave:Connect(function()
HeaderBtn.BackgroundTransparency = 1
end)
HeaderBtn.MouseButton1Click:Connect(function()
open = not open
SubWrap.Visible = open
Tween(Arrow, { Rotation = open and 90 or 0 }, 0.1)
end)
​return self:_spawnContainer(SubContent)
end
​--======================================================
-- TAB BAR (ImGui::BeginTabBar / TabItem - Underline layout fix!)
--======================================================
function ImUI:AddTabBar(tabNames)
tabNames = tabNames or {}
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
LayoutOrder = self:_next(),
AutomaticSize = Enum.AutomaticSize.Y,
})
​local HeaderArea = Create("Frame", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, Theme.RowHeight + 2),
BackgroundTransparency = 1,
})
​local TabButtons = Create("Frame", {
Parent = HeaderArea,
Size = UDim2.new(1, 0, 0, Theme.RowHeight),
BackgroundTransparency = 1,
})
Create("UIListLayout", {
Parent = TabButtons,
FillDirection = Enum.FillDirection.Horizontal,
Padding = UDim.new(0, 2),
SortOrder = Enum.SortOrder.LayoutOrder,
})
​-- Alt çizgi (HeaderArea'da olduğu için UIListLayout'u bozmaz!)
Create("Frame", {
Parent = HeaderArea,
Size = UDim2.new(1, 0, 0, 1),
Position = UDim2.new(0, 0, 1, -1),
BackgroundColor3 = Theme.Header,
BorderSizePixel = 0,
})
​local Underline = Create("Frame", {
Parent = HeaderArea,
Size = UDim2.new(0, 0, 0, 2),
Position = UDim2.new(0, 0, 1, -2),
BackgroundColor3 = Theme.Accent,
BorderSizePixel = 0,
ZIndex = 3,
})
​local PagesHolder = Create("Frame", {
Parent = Holder,
Size = UDim2.new(1, 0, 0, 0),
Position = UDim2.new(0, 0, 0, Theme.RowHeight + 5),
BackgroundTransparency = 1,
AutomaticSize = Enum.AutomaticSize.Y,
})
​local tabs = {}
local tabCount = 0
local activeName = nil
​local function selectTab(name)
if not tabs[name] then return end
activeName = name
for n, t in pairs(tabs) do
local isSel = (n == name)
t.Page.Visible = isSel
Tween(t.Button, {
BackgroundColor3 = isSel and Theme.Header or Theme.FrameBg,
TextColor3 = isSel and Theme.Text or Theme.TextDim,
}, 0.08)
end
local btn = tabs[name].Button
task.defer(function()
if btn and btn.Parent then
Tween(Underline, {
Size = UDim2.new(0, btn.AbsoluteSize.X, 0, 2),
Position = UDim2.new(0, btn.AbsolutePosition.X - HeaderArea.AbsolutePosition.X, 1, -2),
}, 0.12)
end
end)
end
​local function addTab(name)
tabCount = tabCount + 1
local isFirst = (tabCount == 1)
local TabBtn = Create("TextButton", {
Parent = TabButtons,
Size = UDim2.new(0, math.max(58, #name * 7.5 + 16), 1, 0),
BackgroundColor3 = isFirst and Theme.Header or Theme.FrameBg,
Text = name,
TextColor3 = isFirst and Theme.Text or Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
BorderSizePixel = 0,
AutoButtonColor = false,
LayoutOrder = tabCount,
})
​local Page = Create("Frame", {
Parent = PagesHolder,
Size = UDim2.new(1, 0, 0, 0),
BackgroundTransparency = 1,
Visible = isFirst,
AutomaticSize = Enum.AutomaticSize.Y,
})
Create("UIListLayout", { Parent = Page, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder })
​local pageObj = self:_spawnContainer(Page)
tabs[name] = { Button = TabBtn, Page = Page, Obj = pageObj }
​TabBtn.MouseButton1Click:Connect(function() selectTab(name) end)
if isFirst then
selectTab(name)
end
return pageObj
end
​for _, name in ipairs(tabNames) do
addTab(name)
end
​return {
Tab = function(name) return tabs[name] and tabs[name].Obj end,
AddTab = addTab,
Select = selectTab,
GetActive = function() return activeName end,
}
end
​--======================================================
-- 3D VIEW (Orbit + Mouse Wheel Zoom + Temiz Connection Yönetimi)
--======================================================
function ImUI:Add3DView(config)
config = config or {}
local model = config.Model
local height = config.Height or 220
local autoRotate = config.AutoRotate ~= false
local rotateSpeed = config.RotateSpeed or 35
​local Holder = Create("Frame", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, height),
BackgroundColor3 = Theme.ChildBg,
BorderSizePixel = 0,
LayoutOrder = self:_next(),
})
Create("UIStroke", { Parent = Holder, Color = Theme.Border, Thickness = 1 })
​local Viewport = Create("ViewportFrame", {
Parent = Holder,
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
})
​local cam = Instance.new("Camera")
cam.Parent = Viewport
Viewport.CurrentCamera = cam
​if not model then
return Viewport
end
​local clone = model:Clone()
clone.Parent = Viewport
​local center, dist
if clone:IsA("Model") then
local cf, size = clone:GetBoundingBox()
center = cf.Position
dist = math.max(size.X, size.Y, size.Z) * 2.1
elseif clone:IsA("BasePart") then
center = clone.Position
dist = math.max(clone.Size.X, clone.Size.Y, clone.Size.Z) * 2.2
else
return Viewport
end
​local minDist, maxDist = dist * 0.4, dist * 3.0
local rotX, rotY = 0, 15
local lastPos
​local function updateCamera()
local offset = CFrame.Angles(0, math.rad(rotX), 0)
* CFrame.Angles(math.rad(-rotY), 0, 0)
* Vector3.new(0, 0, dist)
cam.CFrame = CFrame.new(center + offset, center)
end
updateCamera()
​self:_track(Viewport.InputBegan:Connect(function(input)
if ActiveDrag ~= nil then return end
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
ActiveDrag = Viewport
lastPos = input.Position
end
end))
​self:_track(Viewport.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseWheel then
dist = math.clamp(dist - input.Position.Z * (dist * 0.12), minDist, maxDist)
updateCamera()
end
end))
​self:_track(UserInputService.InputChanged:Connect(function(input)
if ActiveDrag ~= Viewport then return end
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
local delta = input.Position - lastPos
rotX = rotX - delta.X * 0.6
rotY = math.clamp(rotY + delta.Y * 0.5, -80, 80)
lastPos = input.Position
updateCamera()
end
end))
​self:_track(UserInputService.InputEnded:Connect(function(input)
if ActiveDrag ~= Viewport then return end
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
ActiveDrag = nil
end
end))
​self:_track(RunService.RenderStepped:Connect(function(dt)
if autoRotate and ActiveDrag ~= Viewport and Viewport.Parent then
rotX = rotX + rotateSpeed * dt
updateCamera()
end
end))
​return Viewport
end
​--======================================================
-- TOOLTIP (ImGui::SetTooltip - paylaşılan global overlay)
--======================================================
function ImUI:AddTooltip(target, text)
if type(target) == "table" and target.Instance then
target = target.Instance
end
if not target or not target:IsA("GuiObject") then return end
EnsureRootGui()
​target.MouseEnter:Connect(function()
TooltipLabel.Text = tostring(text)
TooltipLabel.Visible = true
end)
target.MouseMoved:Connect(function(x, y)
TooltipLabel.Position = UDim2.new(0, x + 14, 0, y + 14)
end)
target.MouseLeave:Connect(function()
TooltipLabel.Visible = false
end)
​if IsMobile then
target.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.Touch then return end
TooltipLabel.Text = tostring(text)
TooltipLabel.Position = UDim2.new(0, target.AbsolutePosition.X, 0, target.AbsolutePosition.Y - 26)
TooltipLabel.Visible = true
task.delay(1.8, function() TooltipLabel.Visible = false end)
end)
end
​return TooltipLabel
end
​--======================================================
-- CONSOLE (Tamir edildi! Ayrı Pencere veya Gömülü + Filtre + Komut + AutoScroll)
--======================================================
function ImUI:AddConsole(config)
config = config or {}
local maxLines = config.MaxLines or 200
local separate = config.SeparateWindow == true
local height = config.Height or (separate and 260 or 160)
local onCommand = config.OnCommand
​local parentContainer = self.Content
local consoleWin = nil
​if separate then
consoleWin = ImUI:CreateWindow({
Title = config.Title or "Console",
Width = config.Width or 440,
Height = height,
Position = config.Position,
})
parentContainer = consoleWin.Content
end
​local Root = Create("Frame", {
Parent = parentContainer,
Size = separate and UDim2.new(1, 0, 0, height - 38) or UDim2.new(1, 0, 0, height),
BackgroundColor3 = Theme.ChildBg,
BorderSizePixel = 0,
LayoutOrder = separate and 1 or self:_next(),
})
Create("UIStroke", { Parent = Root, Color = Theme.Border, Thickness = 1 })
​-- Üst Araç Çubuğu: Temizle | AutoScroll | Arama Filtresi
local toolH = 22
local Toolbar = Create("Frame", {
Parent = Root,
Size = UDim2.new(1, 0, 0, toolH),
BackgroundColor3 = Theme.MenuBarBg,
BorderSizePixel = 0,
})
Create("Frame", {
Parent = Toolbar,
Size = UDim2.new(1, 0, 0, 1),
Position = UDim2.new(0, 0, 1, -1),
BackgroundColor3 = Theme.Border,
BorderSizePixel = 0,
})
​local ClearBtn = Create("TextButton", {
Parent = Toolbar,
Size = UDim2.new(0, 48, 1, -4),
Position = UDim2.new(0, 3, 0, 2),
BackgroundColor3 = Theme.FrameBg,
Text = "Clear",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
BorderSizePixel = 0,
})
​local autoScroll = true
local AutoBtn = Create("TextButton", {
Parent = Toolbar,
Size = UDim2.new(0, 56, 1, -4),
Position = UDim2.new(0, 54, 0, 2),
BackgroundColor3 = Theme.Header,
Text = "Auto:ON",
TextColor3 = Theme.Text,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
BorderSizePixel = 0,
})
​local FilterBox = Create("TextBox", {
Parent = Toolbar,
Size = UDim2.new(1, -118, 1, -4),
Position = UDim2.new(0, 114, 0, 2),
BackgroundColor3 = Theme.WindowBg,
Text = "",
PlaceholderText = "Filtrele...",
TextColor3 = Theme.Text,
PlaceholderColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left,
ClearTextOnFocus = false,
BorderSizePixel = 0,
})
Create("UIPadding", { Parent = FilterBox, PaddingLeft = UDim.new(0, 5) })
​-- Log alanı
local inputH = 22
local LogHolder = Create("ScrollingFrame", {
Parent = Root,
Position = UDim2.new(0, 0, 0, toolH),
Size = UDim2.new(1, 0, 1, -(toolH + inputH)),
BackgroundColor3 = Color3.fromRGB(10, 10, 12),
BorderSizePixel = 0,
AutomaticCanvasSize = Enum.AutomaticSize.Y,
CanvasSize = UDim2.new(),
ScrollBarThickness = 3,
ScrollBarImageColor3 = Theme.Scrollbar,
})
Create("UIListLayout", {
Parent = LogHolder,
Padding = UDim.new(0, 1),
SortOrder = Enum.SortOrder.LayoutOrder,
})
Create("UIPadding", {
Parent = LogHolder,
PaddingTop = UDim.new(0, 3),
PaddingBottom = UDim.new(0, 4),
PaddingLeft = UDim.new(0, 6),
PaddingRight = UDim.new(0, 6),
})
​-- Alt Komut Girişi (ImGui Console Input)
local CmdBar = Create("Frame", {
Parent = Root,
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, inputH),
BackgroundColor3 = Theme.MenuBarBg,
BorderSizePixel = 0,
})
Create("Frame", {
Parent = CmdBar,
Size = UDim2.new(1, 0, 0, 1),
BackgroundColor3 = Theme.Border,
BorderSizePixel = 0,
})
Create("TextLabel", {
Parent = CmdBar,
Size = UDim2.new(0, 14, 1, 0),
Position = UDim2.new(0, 4, 0, 0),
BackgroundTransparency = 1,
Text = ">",
TextColor3 = Theme.Accent,
Font = Theme.Font,
TextSize = Theme.FontSize - 1,
})
local CmdInput = Create("TextBox", {
Parent = CmdBar,
Size = UDim2.new(1, -22, 1, -2),
Position = UDim2.new(0, 18, 0, 1),
BackgroundTransparency = 1,
Text = "",
PlaceholderText = "Komut yaz (help, clear)...",
TextColor3 = Theme.Text,
PlaceholderColor3 = Theme.TextDim,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left,
ClearTextOnFocus = false,
})
​-- Ayrı pencere boyutlandırıldığında konsol yüksekliği otomatik uyum sağlasın
if consoleWin then
consoleWin:_track(consoleWin.MainFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
local hNow = math.max(90, consoleWin.MainFrame.AbsoluteSize.Y - 34)
Root.Size = UDim2.new(1, 0, 0, hNow)
end))
end
​local console = { Window = consoleWin, Instance = Root }
local entries = {}
local lineCounter = 0
​local function applyFilter()
local q = FilterBox.Text:lower()
for _, e in ipairs(entries) do
e.Label.Visible = (q == "" or e.Raw:find(q, 1, true) ~= nil)
end
end
​FilterBox:GetPropertyChangedSignal("Text"):Connect(applyFilter)
​AutoBtn.MouseButton1Click:Connect(function()
autoScroll = not autoScroll
AutoBtn.Text = autoScroll and "Auto:ON" or "Auto:OFF"
AutoBtn.BackgroundColor3 = autoScroll and Theme.Header or Theme.FrameBg
end)
​local function push(prefix, text, color)
lineCounter = lineCounter + 1
local formatted = string.format("[%s] [%s] %s", os.date("%H:%M:%S"), prefix, tostring(text))
local q = FilterBox.Text:lower()
​local LogLabel = Create("TextLabel", {
Parent = LogHolder,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
Text = formatted,
TextColor3 = color,
Font = Theme.Font,
TextSize = Theme.FontSize - 2,
TextXAlignment = Enum.TextXAlignment.Left,
TextWrapped = true,
RichText = true,
Visible = (q == "" or formatted:lower():find(q, 1, true) ~= nil),
LayoutOrder = lineCounter,
})
​table.insert(entries, { Label = LogLabel, Raw = formatted:lower() })
if #entries > maxLines then
local old = table.remove(entries, 1)
if old and old.Label then old.Label:Destroy() end
end
​if autoScroll then
task.defer(function()
if LogHolder and LogHolder.Parent then
LogHolder.CanvasPosition = Vector2.new(0, math.max(0, LogHolder.AbsoluteCanvasSize.Y))
end
end)
end
end
​function console:Log(text) push("INFO", text, Theme.Text) end
function console:Info(text) push("INFO", text, Theme.Text) end
function console:Success(text) push("OK", text, Theme.Success) end
function console:Warn(text) push("WARN", text, Theme.Warning) end
function console:Error(text) push("ERR", text, Theme.Error) end
function console:Clear()
for _, e in ipairs(entries) do
if e.Label then e.Label:Destroy() end
end
table.clear(entries)
end
​ClearBtn.MouseButton1Click:Connect(function() console:Clear() end)
​CmdInput.FocusLost:Connect(function(enterPressed)
if not enterPressed then return end
local cmd = CmdInput.Text
CmdInput.Text = ""
if cmd:gsub("%s+", "") == "" then return end
push("CMD", "> " .. cmd, Theme.Accent)
local lower = cmd:lower():gsub("^%s+", ""):gsub("%s+$", "")
if lower == "clear" or lower == "cls" then
console:Clear()
elseif lower == "help" then
console:Info("Dahili komutlar: help, clear")
elseif onCommand then
onCommand(cmd, console)
end
end)
​return console
end
​--======================================================
-- IMAGE (ImGui::Image)
--======================================================
function ImUI:AddImage(config)
config = config or {}
local imageId = config.Image or ""
local height = config.Height or 100
​local Img = Create("ImageLabel", {
Parent = self.Content,
Size = UDim2.new(1, 0, 0, height),
BackgroundColor3 = Theme.ChildBg,
Image = imageId,
ScaleType = config.ScaleType or Enum.ScaleType.Fit,
BorderSizePixel = 0,
LayoutOrder = self:_next(),
})
Create("UIStroke", { Parent = Img, Color = Theme.Border, Thickness = 1 })
​return Img
end
​--======================================================
-- DAHİLİ IMGUI METRICS / DEBUGGER PENCERESİ (ImGui::ShowMetricsWindow)
--======================================================
function ImUI:ShowMetricsWindow()
local Win = ImUI:CreateWindow({
Title = "Dear ImStyleUI Metrics / Debugger",
Width = 310,
Height = 220,
})
​local fpsLbl = Win:AddLabel("FPS: -- | Frametime: -- ms")
local memLbl = Win:AddLabel("Memory: -- MB | Windows: 0")
local fpsPlot = Win:AddPlotHistogram({
Text = "FPS (0-120)",
Min = 0,
Max = 120,
MaxSamples = 50,
Height = 72,
})
Win:AddSeparator()
local themeLbl = Win:AddLabel("Tema: " .. CurrentThemeName, Theme.TextDim)
​local acc, frames = 0, 0
Win:_track(RunService.RenderStepped:Connect(function(dt)
acc = acc + dt
frames = frames + 1
if acc >= 0.25 then
local fps = math.floor(frames / acc + 0.5)
local ms = (acc / frames) * 1000
local mem = math.floor(Stats:GetTotalMemoryUsageMb())
fpsLbl.Text = string.format("FPS: %d  |  Frame: %.2f ms", fps, ms)
memLbl.Text = string.format("Memory: %d MB  |  Windows: %d", mem, #Windows)
themeLbl.Text = "Tema: " .. CurrentThemeName
fpsPlot.Push(fps, string.format("FPS: %d (%.1f ms)", fps, ms))
acc, frames = 0, 0
end
end))
​return Win
end
​--======================================================
-- DAHİLİ DEMO PENCERESİ (ImGui::ShowDemoWindow)
--======================================================
function ImUI:ShowDemoWindow()
local Window = ImUI:CreateWindow({
Title = "ImStyleUI v2.0 Demo",
Width = 360,
Height = 460,
})
Window:SetStatus("Hazır | Sağ Shift ile gizle/göster")
ImUI:SetToggleKey(Enum.KeyCode.RightShift)
​local console = nil
​-- MenuBar
local MenuBar = Window:AddMenuBar()
local FileMenu = MenuBar:AddMenu("File")
FileMenu:AddItem("Bildirim Göster", function()
ImUI:Notify({ Title = "ImStyleUI", Text = "MenuBar üzerinden tetiklendi!", Type = "Success" })
end, "Ctrl+N")
FileMenu:AddItem("Onay Modalı Aç", function()
ImUI:ShowModal({
Title = "İşlem Onayı",
Text = "Tüm ayarları varsayılana sıfırlamak istiyor musun?",
OnConfirm = function()
ImUI:Notify({ Title = "Sıfırlandı", Text = "Ayarlar varsayılana döndü.", Type = "Warn" })
end,
})
end)
FileMenu:AddSeparator()
FileMenu:AddItem("Pencereyi Kapat", function() Window:Destroy() end, "Alt+F4")
​local ToolsMenu = MenuBar:AddMenu("Tools")
ToolsMenu:AddItem("Metrics / FPS Penceresi", function() ImUI:ShowMetricsWindow() end)
ToolsMenu:AddItem("Ayrı Konsol Penceresi", function()
console = Window:AddConsole({
SeparateWindow = true,
Title = "Debug Console",
Width = 420,
Height = 250,
OnCommand = function(cmd, c)
c:Success("Çalıştırıldı: " .. cmd)
end,
})
console:Log("Konsol başlatıldı.")
console:Warn("Örnek uyarı mesajı.")
end)
​local ThemeMenu = MenuBar:AddMenu("Theme")
for _, name in ipairs({ "Dark", "Classic", "Light", "Dracula", "Cherry" }) do
ThemeMenu:AddItem(name, function()
ImUI:SetTheme(name)
ImUI:Notify({
Title = "Tema Değişti: " .. name,
Text = "Yeni açılan pencereler " .. name .. " temasını kullanacak.",
Type = "Info",
})
end)
end
​-- Sekmeler
local Tabs = Window:AddTabBar({ "Widgets", "Inputs", "Data", "Console" })
​-- 1. Sekme: Widgets
local wTab = Tabs.Tab("Widgets")
wTab:AddSeparatorText("Temel Kontroller")
wTab:AddTextWrapped("Çift tıklayarak slider/drag değerlerini klavyeden yazabilir, başlığa çift tıklayarak pencereyi katlayabilirsin.")
​local btnRow = wTab:AddRow()
local b1 = btnRow:AddButton({
Text = "Info Toast",
Callback = function() ImUI:Notify({ Title = "Bilgi", Text = "Butona tıklandı.", Type = "Info" }) end,
})
btnRow:AddButton({
Text = "Success",
Color = Theme.Success,
Callback = function() ImUI:Notify({ Title = "Başarılı", Text = "İşlem tamamlandı!", Type = "Success" }) end,
})
btnRow:AddButton({
Text = "Modal",
Callback = function()
ImUI:ShowModal({ Title = "ImGui Modal", Text = "Bu gerçek bir odak kilitleyen modal penceredir." })
end,
})
Window:AddTooltip(b1, "Örnek bildirim gösterir")
​wTab:AddCheckbox({ Text = "Aktif Özellik", Default = true, Callback = function(v) Window:SetStatus("Checkbox: " .. tostring(v)) end })
wTab:AddToggle({ Text = "Otomatik Kaydet", Default = false, Callback = function(v) Window:SetStatus("Toggle: " .. tostring(v)) end })
​local prog = wTab:AddProgressBar({ Text = "İlerleme", Default = 0.5 })
wTab:AddSlider({
Text = "Hız (Float)",
Min = 0,
Max = 100,
Step = 0.5,
Decimals = 1,
Default = 50,
Callback = function(v) prog.Set(v / 100) end,
})
wTab:AddDragNumber({ Text = "Hassas Değer", Default = 12.5, Speed = 0.5, Decimals = 2 })
​local hdr = wTab:AddCollapsingHeader({ Text = "Collapsing Header", DefaultOpen = false })
hdr:AddBulletText("Madde 1: Tam genişlik ImGui başlık")
hdr:AddBulletText("Madde 2: İçine her widget eklenebilir")
​local node = wTab:AddTreeNode({ Text = "Gelişmiş Ayarlar (TreeNode)", DefaultOpen = false })
node:AddCheckbox({ Text = "Debug Çizgileri", Default = false })
node:AddKeybind({
Text = "Kısayol Tuşu",
Default = Enum.KeyCode.F,
Callback = function() ImUI:Notify({ Title = "Keybind", Text = "F tuşuna basıldı!", Type = "Info" }) end,
})
​-- 2. Sekme: Inputs & Color
local iTab = Tabs.Tab("Inputs")
iTab:AddSeparatorText("Girişler & Seçiciler")
iTab:AddInputText({ Text = "Oyuncu Adı", Placeholder = "Yaz...", Default = LocalPlayer.Name })
iTab:AddInputNumber({ Text = "Miktar", Default = 10, Step = 5, Min = 0, Max = 100 })
iTab:AddInputVec3({ Text = "Pozisyon", Default = Vector3.new(0, 15.5, -4) })
iTab:AddCombo({ Text = "Zorluk", Options = { "Kolay", "Orta", "Zor", "Kabus" }, Default = "Orta" })
iTab:AddMultiCombo({ Text = "Katmanlar", Options = { "ESP", "Tracer", "Box", "Names", "Distance" }, Default = { "ESP", "Names" } })
iTab:AddRadioButtons({ Text = "Takım", Options = { "Kırmızı", "Mavi", "İzleyici" }, Default = "Mavi", Horizontal = true })
iTab:AddSeparatorText("HSV Renk Seçici")
iTab:AddColorPicker({ Text = "Vurgu Rengi", Default = Theme.Accent })
​-- 3. Sekme: Data (Table, ListBox, Plot)
local dTab = Tabs.Tab("Data")
dTab:AddSeparatorText("Tablo (BeginTable)")
dTab:AddTable({
Columns = { "Widget", "Durum", "Not" },
Height = 110,
Rows = {
{ "Multi-Window", "Aktif", "Focus & Z-Order" },
{ "HSV Picker", "Aktif", "2D + Hue + Hex" },
{ "Slider", "Aktif", "Float + Çift Tık" },
{ "Console", "Aktif", "Filtre + Komut" },
},
})
dTab:AddSeparatorText("ListBox")
dTab:AddListBox({
Height = 85,
Items = { "Workspace", "Players", "ReplicatedStorage", "Lighting", "StarterGui" },
Default = "Workspace",
})
dTab:AddSeparatorText("Örnek Grafik (PlotHistogram)")
dTab:AddPlotHistogram({
Text = "Sinüs Dalgası",
Min = 0,
Max = 100,
MaxSamples = 32,
Height = 60,
Values = { 50, 62, 74, 84, 92, 97, 100, 97, 92, 84, 74, 62, 50, 38, 26, 16, 8, 3, 0, 3, 8, 16, 26, 38, 50, 65, 80, 90, 85, 70, 55, 45 },
})
​-- 4. Sekme: Gömülü Konsol
local cTab = Tabs.Tab("Console")
local embeddedConsole = cTab:AddConsole({
SeparateWindow = false,
Height = 260,
OnCommand = function(cmd, c)
c:Success("Komut alındı: " .. cmd)
end,
})
embeddedConsole:Log("Gömülü ImGui konsolu hazır.")
embeddedConsole:Success("Tüm widget'lar sorunsuz yüklendi.")
embeddedConsole:Warn("'help' yazarak komutları görebilirsin.")
​return Window
end
​--======================================================
-- ÖRNEK KULLANIM
--======================================================
local RunExample = true
​if RunExample and _G.Example == true then
ImUI:ShowDemoWindow()
else
print("ImStyleUI v2.0 loaded")
end
​return ImUI
