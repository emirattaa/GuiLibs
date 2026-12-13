--[[
TitsUI v4.0 (Fluent Architecture)
Tek dosya, yay tabanli animasyon motoru, canli tema sistemi,
Lucide ikon seti, HSV renk secici, arayuz ve yapilandirma yoneticisi.
]]
​local RunExample = true
​local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
​local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
​local Library = {
Version = "4.0.0",
Themes = { "Dark", "Darker", "Light", "Aqua", "Rose" },
Theme = "Dark",
UseAcrylic = false,
Transparency = true,
MinimizeKeybind = Enum.KeyCode.LeftControl,
Options = {},
Windows = {},
Signals = {},
Unloaded = false,
}
​-- 1. VERIFIED ASSETS & LUCIDE ICONS
​local Assets = {
Close = "rbxassetid://9886659671",
Min = "rbxassetid://9886659276",
Max = "rbxassetid://9886659406",
Restore = "rbxassetid://9886659001",
Shadow = "rbxassetid://8992230677",
Noise = "rbxassetid://9968344105",
Dot = "http://www.roblox.com/asset/?id=12266946128",
SatValMap = "rbxassetid://4155801252",
AlphaChecker = "http://www.roblox.com/asset/?id=14204231522",
ColorCursor = "http://www.roblox.com/asset/?id=4805639000",
ScrollTop = "rbxassetid://6889812721",
ScrollMid = "rbxassetid://6276641225",
ScrollBot = "rbxassetid://6889812791",
}
​local Icons = {
["home"] = "rbxassetid://10723407389",
["settings"] = "rbxassetid://10734950309",
["sliders"] = "rbxassetid://10734963400",
["terminal"] = "rbxassetid://10734982144",
["palette"] = "rbxassetid://10734910430",
["shield"] = "rbxassetid://10734951847",
["layers"] = "rbxassetid://10723424505",
["search"] = "rbxassetid://10734943674",
["bell"] = "rbxassetid://10709775704",
["save"] = "rbxassetid://10734941499",
["x"] = "rbxassetid://10747384394",
["minus"] = "rbxassetid://10734896206",
["maximize-2"] = "rbxassetid://10734886496",
["minimize-2"] = "rbxassetid://10734895530",
["chevron-down"] = "rbxassetid://10709790948",
["chevron-right"] = "rbxassetid://10709791437",
["check"] = "rbxassetid://10709790644",
["info"] = "rbxassetid://10723415903",
["alert-triangle"] = "rbxassetid://10709753149",
["keyboard"] = "rbxassetid://10723416765",
["eye"] = "rbxassetid://10723346959",
["eye-off"] = "rbxassetid://10723346871",
["folder"] = "rbxassetid://10723387563",
["refresh-cw"] = "rbxassetid://10734933222",
["trash-2"] = "rbxassetid://10747362241",
["copy"] = "rbxassetid://10709812159",
["download"] = "rbxassetid://10723344270",
["upload"] = "rbxassetid://10747366434",
["wrench"] = "rbxassetid://10747383470",
["layout"] = "rbxassetid://10723425376",
["cpu"] = "rbxassetid://10709813383",
["gauge"] = "rbxassetid://10723395708",
["crosshair"] = "rbxassetid://10709818534",
["user"] = "rbxassetid://10747373176",
["users"] = "rbxassetid://10747373426",
["lock"] = "rbxassetid://10723434711",
["unlock"] = "rbxassetid://10747366027",
["sun"] = "rbxassetid://10734974297",
["moon"] = "rbxassetid://10734897102",
["menu"] = "rbxassetid://10734887784",
["plus"] = "rbxassetid://10734924532",
["play"] = "rbxassetid://10734923549",
["pause"] = "rbxassetid://10734919336",
["code"] = "rbxassetid://10709810463",
["compass"] = "rbxassetid://10709811445",
["database"] = "rbxassetid://10709818996",
["file-text"] = "rbxassetid://10723367380",
["filter"] = "rbxassetid://10723375128",
["flame"] = "rbxassetid://10723376114",
["globe"] = "rbxassetid://10723404337",
["grid"] = "rbxassetid://10723404936",
["hash"] = "rbxassetid://10723405975",
["heart"] = "rbxassetid://10723406885",
["list"] = "rbxassetid://10723433811",
["map-pin"] = "rbxassetid://10734886004",
["monitor"] = "rbxassetid://10734896881",
["music"] = "rbxassetid://10734905958",
["package"] = "rbxassetid://10734909540",
["power"] = "rbxassetid://10734930466",
["radio"] = "rbxassetid://10734931596",
["repeat"] = "rbxassetid://10734933966",
["rotate-ccw"] = "rbxassetid://10734940376",
["share-2"] = "rbxassetid://10734950553",
["star"] = "rbxassetid://10734966248",
["tag"] = "rbxassetid://10734976528",
["target"] = "rbxassetid://10734977012",
["tv"] = "rbxassetid://10747364593",
["volume-2"] = "rbxassetid://10747375679",
["wifi"] = "rbxassetid://10747382504",
}
​local function GetIcon(name)
if not name or name == "" then
return nil
end
if string.find(name, "rbxassetid://") or string.find(name, "http") then
return name
end
local key = string.lower(name):gsub("^lucide%-", "")
return Icons[key]
end
​-- 2. THEME DEFINITIONS (HIGH-CONTRAST, CLEAN, BALANCED)
​local Themes = {
Dark = {
Name = "Dark",
Accent = Color3.fromRGB(96, 205, 255),
WindowBg = Color3.fromRGB(32, 32, 32),
WindowBgSolid = Color3.fromRGB(28, 28, 28),
WindowBorder = Color3.fromRGB(68, 68, 68),
TitleBarLine = Color3.fromRGB(58, 58, 58),
SidebarBg = Color3.fromRGB(26, 26, 26),
TabHover = Color3.fromRGB(120, 120, 120),
Element = Color3.fromRGB(120, 120, 120),
ElementBorder = Color3.fromRGB(48, 48, 48),
InElementBorder = Color3.fromRGB(88, 88, 88),
ElementTransparency = 0.87,
HoverChange = 0.05,
ToggleTrack = Color3.fromRGB(120, 120, 120),
ToggleKnob = Color3.fromRGB(215, 215, 215),
ToggleKnobOn = Color3.fromRGB(16, 16, 16),
SliderRail = Color3.fromRGB(115, 115, 115),
DropdownFrame = Color3.fromRGB(150, 150, 150),
DropdownHolder = Color3.fromRGB(38, 38, 38),
DropdownBorder = Color3.fromRGB(62, 62, 62),
DropdownOption = Color3.fromRGB(125, 125, 125),
KeybindBg = Color3.fromRGB(120, 120, 120),
InputBg = Color3.fromRGB(150, 150, 150),
InputFocused = Color3.fromRGB(18, 18, 18),
InputIndicator = Color3.fromRGB(145, 145, 145),
DialogBg = Color3.fromRGB(38, 38, 38),
DialogHolder = Color3.fromRGB(30, 30, 30),
DialogBorder = Color3.fromRGB(66, 66, 66),
DialogButton = Color3.fromRGB(52, 52, 52),
DialogButtonBorder = Color3.fromRGB(76, 76, 76),
NotificationBg = Color3.fromRGB(34, 34, 34),
Text = Color3.fromRGB(240, 240, 240),
SubText = Color3.fromRGB(170, 170, 170),
},
Darker = {
Name = "Darker",
Accent = Color3.fromRGB(78, 154, 206),
WindowBg = Color3.fromRGB(18, 18, 20),
WindowBgSolid = Color3.fromRGB(15, 15, 17),
WindowBorder = Color3.fromRGB(50, 50, 54),
TitleBarLine = Color3.fromRGB(44, 44, 48),
SidebarBg = Color3.fromRGB(14, 14, 16),
TabHover = Color3.fromRGB(95, 95, 102),
Element = Color3.fromRGB(75, 75, 82),
ElementBorder = Color3.fromRGB(34, 34, 38),
InElementBorder = Color3.fromRGB(64, 64, 70),
ElementTransparency = 0.82,
HoverChange = 0.06,
ToggleTrack = Color3.fromRGB(95, 95, 102),
ToggleKnob = Color3.fromRGB(210, 210, 215),
ToggleKnobOn = Color3.fromRGB(14, 14, 16),
SliderRail = Color3.fromRGB(95, 95, 102),
DropdownFrame = Color3.fromRGB(115, 115, 122),
DropdownHolder = Color3.fromRGB(24, 24, 27),
DropdownBorder = Color3.fromRGB(46, 46, 52),
DropdownOption = Color3.fromRGB(90, 90, 96),
KeybindBg = Color3.fromRGB(90, 90, 96),
InputBg = Color3.fromRGB(110, 110, 118),
InputFocused = Color3.fromRGB(12, 12, 14),
InputIndicator = Color3.fromRGB(120, 120, 128),
DialogBg = Color3.fromRGB(26, 26, 29),
DialogHolder = Color3.fromRGB(19, 19, 22),
DialogBorder = Color3.fromRGB(52, 52, 58),
DialogButton = Color3.fromRGB(36, 36, 40),
DialogButtonBorder = Color3.fromRGB(60, 60, 66),
NotificationBg = Color3.fromRGB(22, 22, 25),
Text = Color3.fromRGB(238, 238, 242),
SubText = Color3.fromRGB(152, 152, 162),
},
Light = {
Name = "Light",
Accent = Color3.fromRGB(0, 103, 192),
WindowBg = Color3.fromRGB(243, 243, 243),
WindowBgSolid = Color3.fromRGB(246, 246, 246),
WindowBorder = Color3.fromRGB(198, 198, 198),
TitleBarLine = Color3.fromRGB(216, 216, 216),
SidebarBg = Color3.fromRGB(235, 235, 235),
TabHover = Color3.fromRGB(120, 120, 120),
Element = Color3.fromRGB(255, 255, 255),
ElementBorder = Color3.fromRGB(212, 212, 212),
InElementBorder = Color3.fromRGB(178, 178, 178),
ElementTransparency = 0.25,
HoverChange = 0.12,
ToggleTrack = Color3.fromRGB(130, 130, 130),
ToggleKnob = Color3.fromRGB(70, 70, 70),
ToggleKnobOn = Color3.fromRGB(255, 255, 255),
SliderRail = Color3.fromRGB(150, 150, 150),
DropdownFrame = Color3.fromRGB(215, 215, 215),
DropdownHolder = Color3.fromRGB(250, 250, 250),
DropdownBorder = Color3.fromRGB(204, 204, 204),
DropdownOption = Color3.fromRGB(160, 160, 160),
KeybindBg = Color3.fromRGB(200, 200, 200),
InputBg = Color3.fromRGB(220, 220, 220),
InputFocused = Color3.fromRGB(255, 255, 255),
InputIndicator = Color3.fromRGB(130, 130, 130),
DialogBg = Color3.fromRGB(250, 250, 250),
DialogHolder = Color3.fromRGB(240, 240, 240),
DialogBorder = Color3.fromRGB(205, 205, 205),
DialogButton = Color3.fromRGB(238, 238, 238),
DialogButtonBorder = Color3.fromRGB(195, 195, 195),
NotificationBg = Color3.fromRGB(248, 248, 248),
Text = Color3.fromRGB(24, 24, 24),
SubText = Color3.fromRGB(96, 96, 96),
},
Aqua = {
Name = "Aqua",
Accent = Color3.fromRGB(64, 182, 182),
WindowBg = Color3.fromRGB(22, 38, 40),
WindowBgSolid = Color3.fromRGB(20, 34, 36),
WindowBorder = Color3.fromRGB(54, 96, 98),
TitleBarLine = Color3.fromRGB(48, 86, 88),
SidebarBg = Color3.fromRGB(18, 32, 34),
TabHover = Color3.fromRGB(120, 175, 175),
Element = Color3.fromRGB(100, 160, 162),
ElementBorder = Color3.fromRGB(42, 74, 76),
InElementBorder = Color3.fromRGB(76, 118, 120),
ElementTransparency = 0.85,
HoverChange = 0.05,
ToggleTrack = Color3.fromRGB(100, 160, 162),
ToggleKnob = Color3.fromRGB(215, 235, 235),
ToggleKnobOn = Color3.fromRGB(14, 28, 30),
SliderRail = Color3.fromRGB(100, 160, 162),
DropdownFrame = Color3.fromRGB(140, 190, 192),
DropdownHolder = Color3.fromRGB(26, 48, 50),
DropdownBorder = Color3.fromRGB(48, 86, 88),
DropdownOption = Color3.fromRGB(100, 160, 162),
KeybindBg = Color3.fromRGB(100, 160, 162),
InputBg = Color3.fromRGB(125, 175, 178),
InputFocused = Color3.fromRGB(15, 28, 30),
InputIndicator = Color3.fromRGB(130, 180, 182),
DialogBg = Color3.fromRGB(26, 46, 48),
DialogHolder = Color3.fromRGB(20, 36, 38),
DialogBorder = Color3.fromRGB(54, 96, 98),
DialogButton = Color3.fromRGB(36, 66, 68),
DialogButtonBorder = Color3.fromRGB(64, 108, 110),
NotificationBg = Color3.fromRGB(24, 42, 44),
Text = Color3.fromRGB(238, 246, 246),
SubText = Color3.fromRGB(165, 198, 198),
},
Rose = {
Name = "Rose",
Accent = Color3.fromRGB(205, 78, 112),
WindowBg = Color3.fromRGB(36, 24, 30),
WindowBgSolid = Color3.fromRGB(32, 20, 26),
WindowBorder = Color3.fromRGB(98, 62, 76),
TitleBarLine = Color3.fromRGB(84, 52, 65),
SidebarBg = Color3.fromRGB(28, 18, 23),
TabHover = Color3.fromRGB(185, 130, 150),
Element = Color3.fromRGB(185, 118, 145),
ElementBorder = Color3.fromRGB(74, 46, 58),
InElementBorder = Color3.fromRGB(115, 78, 92),
ElementTransparency = 0.86,
HoverChange = 0.05,
ToggleTrack = Color3.fromRGB(185, 118, 145),
ToggleKnob = Color3.fromRGB(242, 224, 230),
ToggleKnobOn = Color3.fromRGB(24, 14, 18),
SliderRail = Color3.fromRGB(185, 118, 145),
DropdownFrame = Color3.fromRGB(195, 148, 168),
DropdownHolder = Color3.fromRGB(46, 30, 38),
DropdownBorder = Color3.fromRGB(88, 56, 68),
DropdownOption = Color3.fromRGB(185, 118, 145),
KeybindBg = Color3.fromRGB(185, 118, 145),
InputBg = Color3.fromRGB(190, 142, 162),
InputFocused = Color3.fromRGB(24, 15, 20),
InputIndicator = Color3.fromRGB(195, 150, 168),
DialogBg = Color3.fromRGB(46, 30, 38),
DialogHolder = Color3.fromRGB(36, 22, 29),
DialogBorder = Color3.fromRGB(98, 62, 76),
DialogButton = Color3.fromRGB(64, 40, 50),
DialogButtonBorder = Color3.fromRGB(112, 74, 88),
NotificationBg = Color3.fromRGB(42, 26, 34),
Text = Color3.fromRGB(245, 238, 241),
SubText = Color3.fromRGB(195, 168, 178),
},
}
​-- 3. SPRING PHYSICS ENGINE (FLIPPER-STYLE)
​local SpringMotor = {}
SpringMotor.__index = SpringMotor
​local ActiveMotors = {}
local MotorConnection = nil
​local function StepMotors(dt)
local clampedDt = math.min(dt, 0.05)
for motor in pairs(ActiveMotors) do
if motor._active then
local freq = motor._frequency * 2 * math.pi
local damping = motor._dampingRatio
local x = motor._value
local v = motor._velocity
local target = motor._target
​local force = (target - x) * (freq * freq)
local accel = force - (2 * damping * freq * v)
v = v + accel * clampedDt
x = x + v * clampedDt
​if math.abs(target - x) < 0.001 and math.abs(v) < 0.001 then
x = target
v = 0
motor._active = false
ActiveMotors[motor] = nil
end
​motor._value = x
motor._velocity = v
if motor._onStep then
motor._onStep(x)
end
else
ActiveMotors[motor] = nil
end
end
end
​local function EnsureMotorLoop()
if not MotorConnection then
MotorConnection = RunService.RenderStepped:Connect(StepMotors)
end
end
​function SpringMotor.new(initialValue, onStep)
EnsureMotorLoop()
local self = setmetatable({
_value = initialValue or 0,
_target = initialValue or 0,
_velocity = 0,
_frequency = 7,
_dampingRatio = 1,
_active = false,
_onStep = onStep,
}, SpringMotor)
return self
end
​function SpringMotor:SetGoal(target, frequency, dampingRatio)
self._target = target
self._frequency = frequency or 7
self._dampingRatio = dampingRatio or 1
self._active = true
ActiveMotors[self] = true
end
​function SpringMotor:SetInstant(value)
self._value = value
self._target = value
self._velocity = 0
self._active = false
ActiveMotors[self] = nil
if self._onStep then
self._onStep(value)
end
end
​function SpringMotor:GetValue()
return self._value
end
​function SpringMotor:Destroy()
self._active = false
self._onStep = nil
ActiveMotors[self] = nil
end
​-- 4. CREATOR & LIVE THEME REGISTRY
​local Creator = {
Registry = {},
Signals = {},
CustomCallbacks = {},
}
​local DefaultProperties = {
Frame = { BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 },
ScrollingFrame = {
BackgroundTransparency = 1,
BorderSizePixel = 0,
ScrollBarThickness = 3,
TopImage = Assets.ScrollTop,
MidImage = Assets.ScrollMid,
BottomImage = Assets.ScrollBot,
ScrollBarImageTransparency = 0.65,
},
TextLabel = {
BackgroundTransparency = 1,
BorderSizePixel = 0,
FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
TextColor3 = Color3.new(1, 1, 1),
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left,
},
TextButton = {
AutoButtonColor = false,
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
TextColor3 = Color3.new(1, 1, 1),
TextSize = 13,
Text = "",
},
TextBox = {
BackgroundTransparency = 1,
BorderSizePixel = 0,
ClearTextOnFocus = false,
FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
TextColor3 = Color3.new(1, 1, 1),
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left,
},
ImageLabel = {
BackgroundTransparency = 1,
BorderSizePixel = 0,
},
ImageButton = {
AutoButtonColor = false,
BackgroundTransparency = 1,
BorderSizePixel = 0,
},
UIStroke = {
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
Thickness = 1,
},
}
​local function GetThemeColor(key)
local theme = Themes[Library.Theme] or Themes.Dark
return theme[key]
end
​function Creator.AddThemeObject(instance, properties)
Creator.Registry[instance] = properties
for prop, themeKey in pairs(properties) do
local val = GetThemeColor(themeKey)
if val ~= nil then
pcall(function()
instance[prop] = val
end)
end
end
return instance
end
​function Creator.OnThemeUpdate(fn)
table.insert(Creator.CustomCallbacks, fn)
end
​function Creator.UpdateTheme()
for instance, properties in pairs(Creator.Registry) do
if instance and instance.Parent then
for prop, themeKey in pairs(properties) do
local val = GetThemeColor(themeKey)
if val ~= nil then
pcall(function()
instance[prop] = val
end)
end
end
else
Creator.Registry[instance] = nil
end
end
for _, fn in ipairs(Creator.CustomCallbacks) do
pcall(fn, Themes[Library.Theme] or Themes.Dark)
end
end
​function Creator.AddSignal(signal, callback)
local conn = signal:Connect(callback)
table.insert(Creator.Signals, conn)
return conn
end
​function Creator.DisconnectAll()
for _, conn in ipairs(Creator.Signals) do
pcall(function()
conn:Disconnect()
end)
end
Creator.Signals = {}
if MotorConnection then
MotorConnection:Disconnect()
MotorConnection = nil
end
ActiveMotors = {}
end
​function Creator.New(className, props, children)
local inst = Instance.new(className)
local defaults = DefaultProperties[className]
if defaults then
for k, v in pairs(defaults) do
inst[k] = v
end
end
​local themeTag = nil
if props then
for k, v in pairs(props) do
if k == "ThemeTag" then
themeTag = v
elseif k ~= "Parent" then
inst[k] = v
end
end
end
​if children then
for _, child in ipairs(children) do
if child then
child.Parent = inst
end
end
end
​if themeTag then
Creator.AddThemeObject(inst, themeTag)
end
​if props and props.Parent then
inst.Parent = props.Parent
end
​return inst
end
​local function FontMedium()
return Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
end
​local function FontSemiBold()
return Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
end
​local function FontRegular()
return Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
end
​local function RoundNumber(num, decimals)
if decimals == 0 then
return math.floor(num + 0.5)
end
local mult = 10 ^ decimals
return math.floor(num * mult + 0.5) / mult
end
​local function ProtectAndParent(gui)
local ok = pcall(function()
if gethui then
gui.Parent = gethui()
elseif syn and syn.protect_gui then
syn.protect_gui(gui)
gui.Parent = CoreGui
elseif not RunService:IsStudio() then
gui.Parent = CoreGui
else
gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end
end)
if not ok or not gui.Parent then
gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end
end
​-- 5. ROOT SCREENGUI & NOTIFICATION SYSTEM
​local RootGui = Creator.New("ScreenGui", {
Name = "TitsUI_Fluent",
ResetOnSpawn = false,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
DisplayOrder = 100,
})
ProtectAndParent(RootGui)
​local OverlayLayer = Creator.New("Frame", {
Name = "OverlayLayer",
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
ZIndex = 50,
Parent = RootGui,
})
​local NotifyHolder = Creator.New("Frame", {
Name = "Notifications",
AnchorPoint = Vector2.new(1, 1),
Position = UDim2.new(1, -18, 1, -18),
Size = UDim2.new(0, 290, 1, -36),
BackgroundTransparency = 1,
ZIndex = 60,
Parent = RootGui,
}, {
Creator.New("UIListLayout", {
SortOrder = Enum.SortOrder.LayoutOrder,
HorizontalAlignment = Enum.HorizontalAlignment.Right,
VerticalAlignment = Enum.VerticalAlignment.Bottom,
Padding = UDim.new(0, 8),
}),
})
​function Library:SafeCallback(fn, ...)
if not fn then
return
end
local ok, err = pcall(fn, ...)
if not ok then
Library:Notify({
Title = "Geri Cagri Hatasi",
Content = tostring(err),
Duration = 5,
})
end
end
​function Library:Notify(config)
config = config or {}
local title = config.Title or "Bildirim"
local content = config.Content or ""
local subContent = config.SubContent
local duration = config.Duration
​local wrapper = Creator.New("Frame", {
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
ClipsDescendants = false,
Parent = NotifyHolder,
})
​local card = Creator.New("Frame", {
Size = UDim2.new(1, 0, 0, 0),
Position = UDim2.new(1, 40, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = Library.Transparency and 0.08 or 0,
ThemeTag = { BackgroundColor3 = "NotificationBg" },
Parent = wrapper,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 8) }),
Creator.New("UIStroke", {
Transparency = 0.35,
ThemeTag = { Color = "WindowBorder" },
}),
Creator.New("UIPadding", {
PaddingTop = UDim.new(0, 11),
PaddingBottom = UDim.new(0, 11),
PaddingLeft = UDim.new(0, 14),
PaddingRight = UDim.new(0, 12),
}),
})
​local accentBar = Creator.New("Frame", {
Size = UDim2.new(0, 3, 1, -16),
Position = UDim2.new(0, -10, 0, 8),
ThemeTag = { BackgroundColor3 = "Accent" },
Parent = card,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(1, 0) }),
})
accentBar.Visible = true
​local textStack = Creator.New("Frame", {
Size = UDim2.new(1, -24, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
Parent = card,
}, {
Creator.New("UIListLayout", {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 3),
}),
Creator.New("TextLabel", {
LayoutOrder = 1,
Size = UDim2.new(1, 0, 0, 16),
FontFace = FontSemiBold(),
Text = title,
TextSize = 13,
TextWrapped = true,
AutomaticSize = Enum.AutomaticSize.Y,
ThemeTag = { TextColor3 = "Text" },
}),
})
​if content ~= "" then
Creator.New("TextLabel", {
LayoutOrder = 2,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
FontFace = FontRegular(),
Text = content,
TextSize = 12,
TextWrapped = true,
ThemeTag = { TextColor3 = "SubText" },
Parent = textStack,
})
end
​if subContent and subContent ~= "" then
Creator.New("TextLabel", {
LayoutOrder = 3,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
FontFace = FontRegular(),
Text = subContent,
TextSize = 11,
TextWrapped = true,
TextTransparency = 0.2,
ThemeTag = { TextColor3 = "SubText" },
Parent = textStack,
})
end
​local closed = false
local slideMotor = SpringMotor.new(1, function(v)
if card and card.Parent then
card.Position = UDim2.new(v, v * 30, 0, 0)
end
end)
​local function CloseNotification()
if closed then
return
end
closed = true
slideMotor:SetGoal(1, 8, 1)
task.delay(0.28, function()
slideMotor:Destroy()
if wrapper and wrapper.Parent then
wrapper:Destroy()
end
end)
end
​local closeBtn = Creator.New("ImageButton", {
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, 2, 0, -2),
Size = UDim2.fromOffset(20, 20),
Image = Icons["x"],
ImageTransparency = 0.35,
ThemeTag = { ImageColor3 = "Text" },
Parent = card,
})
Creator.AddSignal(closeBtn.MouseButton1Click, CloseNotification)
​slideMotor:SetGoal(0, 7, 0.9)
​if duration then
task.delay(duration, CloseNotification)
end
​return { Close = CloseNotification }
end
​function Library:SetTheme(themeName)
if Themes[themeName] then
Library.Theme = themeName
Creator.UpdateTheme()
end
end
​function Library:ToggleTransparency(state)
Library.Transparency = state
Creator.UpdateTheme()
end
​-- 6. BASE ELEMENT CARD BUILDER (FLUENT STYLE)
​local function CreateElementCard(parent, title, desc, clickable)
local theme = Themes[Library.Theme] or Themes.Dark
local baseTrans = theme.ElementTransparency
​local frame = Creator.New("TextButton", {
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = baseTrans,
Active = clickable ~= false,
ThemeTag = { BackgroundColor3 = "Element" },
Parent = parent,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 6) }),
Creator.New("UIStroke", {
Transparency = 0.45,
ThemeTag = { Color = "ElementBorder" },
}),
Creator.New("UIPadding", {
PaddingTop = UDim.new(0, 10),
PaddingBottom = UDim.new(0, 10),
PaddingLeft = UDim.new(0, 12),
PaddingRight = UDim.new(0, 12),
}),
})
​local hoverMotor = SpringMotor.new(baseTrans, function(val)
if frame and frame.Parent then
frame.BackgroundTransparency = val
end
end)
​local isHovering = false
if clickable ~= false then
Creator.AddSignal(frame.MouseEnter, function()
isHovering = true
local t = Themes[Library.Theme] or Themes.Dark
hoverMotor:SetGoal(math.max(0, t.ElementTransparency - t.HoverChange), 10, 1)
end)
Creator.AddSignal(frame.MouseLeave, function()
isHovering = false
local t = Themes[Library.Theme] or Themes.Dark
hoverMotor:SetGoal(t.ElementTransparency, 10, 1)
end)
Creator.AddSignal(frame.MouseButton1Down, function()
local t = Themes[Library.Theme] or Themes.Dark
hoverMotor:SetGoal(math.min(1, t.ElementTransparency + 0.03), 12, 1)
end)
Creator.AddSignal(frame.MouseButton1Up, function()
local t = Themes[Library.Theme] or Themes.Dark
local target = isHovering and math.max(0, t.ElementTransparency - t.HoverChange) or t.ElementTransparency
hoverMotor:SetGoal(target, 10, 1)
end)
end
​Creator.OnThemeUpdate(function(t)
if frame and frame.Parent then
local target = isHovering and math.max(0, t.ElementTransparency - t.HoverChange) or t.ElementTransparency
hoverMotor:SetInstant(target)
end
end)
​local labelWrap = Creator.New("Frame", {
Size = UDim2.new(1, -28, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
Parent = frame,
}, {
Creator.New("UIListLayout", {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 2),
}),
})
​local titleLabel = Creator.New("TextLabel", {
LayoutOrder = 1,
Size = UDim2.new(1, 0, 0, 15),
AutomaticSize = Enum.AutomaticSize.Y,
FontFace = FontMedium(),
Text = title or "",
TextSize = 13,
TextWrapped = true,
ThemeTag = { TextColor3 = "Text" },
Parent = labelWrap,
})
​local descLabel = Creator.New("TextLabel", {
LayoutOrder = 2,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
FontFace = FontRegular(),
Text = desc or "",
TextSize = 11.5,
TextWrapped = true,
Visible = (desc ~= nil and desc ~= ""),
ThemeTag = { TextColor3 = "SubText" },
Parent = labelWrap,
})
​return {
Frame = frame,
LabelWrap = labelWrap,
TitleLabel = titleLabel,
DescLabel = descLabel,
SetTitle = function(, text)
titleLabel.Text = text or ""
end,
SetDesc = function(, text)
descLabel.Text = text or ""
descLabel.Visible = (text ~= nil and text ~= "")
end,
Destroy = function(_)
hoverMotor:Destroy()
frame:Destroy()
end,
}
end
​-- 7. ELEMENT MIXIN FACTORY (ATTACHED TO TABS & SECTIONS)
​local function AttachElements(containerObj, holderFrame, window)
-- Paragraph
function containerObj:AddParagraph(config)
config = config or {}
local card = CreateElementCard(holderFrame, config.Title or "Bilgi", config.Content or "", false)
card.LabelWrap.Size = UDim2.new(1, 0, 0, 0)
return {
SetTitle = function(, t) card:SetTitle(t) end,
SetDesc = function(, d) card:SetDesc(d) end,
Destroy = function() card:Destroy() end,
}
end
​-- Button
function containerObj:AddButton(config)
config = config or {}
local card = CreateElementCard(holderFrame, config.Title or "Buton", config.Description, true)
Creator.New("ImageLabel", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.fromOffset(15, 15),
Image = Icons["chevron-right"],
ImageTransparency = 0.25,
ThemeTag = { ImageColor3 = "Text" },
Parent = card.Frame,
})
Creator.AddSignal(card.Frame.MouseButton1Click, function()
Library:SafeCallback(config.Callback)
end)
return {
SetTitle = function(, t) card:SetTitle(t) end,
SetDesc = function(, d) card:SetDesc(d) end,
Destroy = function() card:Destroy() end,
}
end
​-- Toggle
function containerObj:AddToggle(idx, config)
config = config or {}
local toggle = {
Type = "Toggle",
Value = config.Default == true,
Callback = config.Callback,
Changed = nil,
}
​local card = CreateElementCard(holderFrame, config.Title or idx, config.Description, true)
card.LabelWrap.Size = UDim2.new(1, -52, 0, 0)
​local track = Creator.New("Frame", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.fromOffset(36, 18),
BackgroundTransparency = toggle.Value and 0 or 0.72,
ThemeTag = { BackgroundColor3 = toggle.Value and "Accent" or "ToggleTrack" },
Parent = card.Frame,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(1, 0) }),
})
​local trackStroke = Creator.New("UIStroke", {
Transparency = toggle.Value and 1 or 0.45,
ThemeTag = { Color = "InElementBorder" },
Parent = track,
})
​local knob = Creator.New("ImageLabel", {
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, toggle.Value and 20 or 3, 0.5, 0),
Size = UDim2.fromOffset(12, 12),
Image = Assets.Dot,
ThemeTag = { ImageColor3 = toggle.Value and "ToggleKnobOn" or "ToggleKnob" },
Parent = track,
})
​local knobMotor = SpringMotor.new(toggle.Value and 20 or 3, function(x)
if knob and knob.Parent then
knob.Position = UDim2.new(0, x, 0.5, 0)
end
end)
​local function ApplyVisual()
local t = Themes[Library.Theme] or Themes.Dark
if toggle.Value then
track.BackgroundColor3 = t.Accent
track.BackgroundTransparency = 0
trackStroke.Transparency = 1
knob.ImageColor3 = t.ToggleKnobOn
knobMotor:SetGoal(20, 9, 0.85)
else
track.BackgroundColor3 = t.ToggleTrack
track.BackgroundTransparency = 0.72
trackStroke.Transparency = 0.45
knob.ImageColor3 = t.ToggleKnob
knobMotor:SetGoal(3, 9, 0.85)
end
end
​Creator.OnThemeUpdate(ApplyVisual)
​function toggle:SetValue(val)
val = not not val
toggle.Value = val
ApplyVisual()
Library:SafeCallback(toggle.Callback, val)
if toggle.Changed then
Library:SafeCallback(toggle.Changed, val)
end
end
​function toggle:OnChanged(fn)
toggle.Changed = fn
Library:SafeCallback(fn, toggle.Value)
end
​Creator.AddSignal(card.Frame.MouseButton1Click, function()
toggle:SetValue(not toggle.Value)
end)
​Library.Options[idx] = toggle
return toggle
end
​-- Slider
function containerObj:AddSlider(idx, config)
config = config or {}
local minVal = config.Min or 0
local maxVal = config.Max or 100
local rounding = config.Rounding ~= nil and config.Rounding or 0
local defaultVal = math.clamp(config.Default ~= nil and config.Default or minVal, minVal, maxVal)
​local slider = {
Type = "Slider",
Value = RoundNumber(defaultVal, rounding),
Min = minVal,
Max = maxVal,
Rounding = rounding,
Callback = config.Callback,
Changed = nil,
}
​local card = CreateElementCard(holderFrame, config.Title or idx, config.Description, false)
card.LabelWrap.Size = UDim2.new(1, -185, 0, 0)
​local rightWrap = Creator.New("Frame", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.fromOffset(175, 22),
BackgroundTransparency = 1,
Parent = card.Frame,
})
​local valueBox = Creator.New("TextBox", {
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0.5, 0),
Size = UDim2.fromOffset(42, 20),
BackgroundTransparency = 0.86,
Text = tostring(slider.Value),
TextSize = 11.5,
TextXAlignment = Enum.TextXAlignment.Center,
FontFace = FontMedium(),
ThemeTag = { BackgroundColor3 = "InputBg", TextColor3 = "SubText" },
Parent = rightWrap,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 4) }),
})
​local railHit = Creator.New("TextButton", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.fromOffset(124, 20),
BackgroundTransparency = 1,
Parent = rightWrap,
})
​local rail = Creator.New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(1, 0, 0, 4),
BackgroundTransparency = 0.55,
ThemeTag = { BackgroundColor3 = "SliderRail" },
Parent = railHit,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(1, 0) }),
})
​local initPct = (maxVal > minVal) and ((slider.Value - minVal) / (maxVal - minVal)) or 0
​local fill = Creator.New("Frame", {
Size = UDim2.new(initPct, 0, 1, 0),
ThemeTag = { BackgroundColor3 = "Accent" },
Parent = rail,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(1, 0) }),
})
​local thumb = Creator.New("ImageLabel", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(initPct, 0, 0.5, 0),
Size = UDim2.fromOffset(12, 12),
Image = Assets.Dot,
ThemeTag = { ImageColor3 = "Accent" },
Parent = rail,
})
​local function UpdateVisual(pct)
fill.Size = UDim2.new(pct, 0, 1, 0)
thumb.Position = UDim2.new(pct, 0, 0.5, 0)
valueBox.Text = tostring(slider.Value)
end
​function slider:SetValue(val)
local clamped = math.clamp(tonumber(val) or minVal, minVal, maxVal)
slider.Value = RoundNumber(clamped, rounding)
local pct = (maxVal > minVal) and ((slider.Value - minVal) / (maxVal - minVal)) or 0
UpdateVisual(pct)
Library:SafeCallback(slider.Callback, slider.Value)
if slider.Changed then
Library:SafeCallback(slider.Changed, slider.Value)
end
end
​function slider:OnChanged(fn)
slider.Changed = fn
Library:SafeCallback(fn, slider.Value)
end
​local dragging = false
local function UpdateFromX(inputX)
local absPos = rail.AbsolutePosition.X
local absSize = math.max(1, rail.AbsoluteSize.X)
local pct = math.clamp((inputX - absPos) / absSize, 0, 1)
local rawVal = minVal + (maxVal - minVal) * pct
local rounded = RoundNumber(rawVal, rounding)
if rounded ~= slider.Value then
slider:SetValue(rounded)
else
UpdateVisual(pct)
end
end
​Creator.AddSignal(railHit.InputBegan, function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
UpdateFromX(input.Position.X)
end
end)
​Creator.AddSignal(UserInputService.InputChanged, function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
UpdateFromX(input.Position.X)
end
end)
​Creator.AddSignal(UserInputService.InputEnded, function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
dragging = false
end
end)
​Creator.AddSignal(valueBox.FocusLost, function()
local num = tonumber(valueBox.Text)
if num then
slider:SetValue(num)
else
valueBox.Text = tostring(slider.Value)
end
end)
​Library.Options[idx] = slider
return slider
end
​-- Input
function containerObj:AddInput(idx, config)
config = config or {}
local inputObj = {
Type = "Input",
Value = tostring(config.Default or ""),
Numeric = config.Numeric == true,
Finished = config.Finished == true,
Callback = config.Callback,
Changed = nil,
}
​local card = CreateElementCard(holderFrame, config.Title or idx, config.Description, false)
card.LabelWrap.Size = UDim2.new(1, -152, 0, 0)
​local boxWrap = Creator.New("Frame", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.fromOffset(142, 28),
BackgroundTransparency = 0.88,
ClipsDescendants = true,
ThemeTag = { BackgroundColor3 = "InputBg" },
Parent = card.Frame,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
Creator.New("UIStroke", {
Transparency = 0.5,
ThemeTag = { Color = "InElementBorder" },
}),
})
​local focusLine = Creator.New("Frame", {
AnchorPoint = Vector2.new(0.5, 1),
Position = UDim2.new(0.5, 0, 1, 0),
Size = UDim2.new(1, 0, 0, 2),
BackgroundTransparency = 0.6,
ThemeTag = { BackgroundColor3 = "InputIndicator" },
Parent = boxWrap,
})
​local textBox = Creator.New("TextBox", {
Size = UDim2.new(1, -14, 1, -2),
Position = UDim2.new(0, 7, 0, 0),
Text = inputObj.Value,
PlaceholderText = config.Placeholder or "",
TextSize = 12,
TextTruncate = Enum.TextTruncate.AtEnd,
ThemeTag = { TextColor3 = "Text", PlaceholderColor3 = "SubText" },
Parent = boxWrap,
})
​Creator.AddSignal(textBox.Focused, function()
local t = Themes[Library.Theme] or Themes.Dark
boxWrap.BackgroundColor3 = t.InputFocused
boxWrap.BackgroundTransparency = 0.25
focusLine.BackgroundColor3 = t.Accent
focusLine.BackgroundTransparency = 0
end)
​Creator.AddSignal(textBox.FocusLost, function()
local t = Themes[Library.Theme] or Themes.Dark
boxWrap.BackgroundColor3 = t.InputBg
boxWrap.BackgroundTransparency = 0.88
focusLine.BackgroundColor3 = t.InputIndicator
focusLine.BackgroundTransparency = 0.6
if inputObj.Finished then
inputObj:SetValue(textBox.Text)
end
end)
​Creator.AddSignal(textBox:GetPropertyChangedSignal("Text"), function()
if inputObj.Numeric then
local cleaned = textBox.Text:gsub("[^%d%.%-]", "")
if cleaned ~= textBox.Text then
textBox.Text = cleaned
return
end
end
if not inputObj.Finished then
inputObj.Value = textBox.Text
Library:SafeCallback(inputObj.Callback, inputObj.Value)
if inputObj.Changed then
Library:SafeCallback(inputObj.Changed, inputObj.Value)
end
end
end)
​function inputObj:SetValue(val)
local str = tostring(val or "")
if inputObj.Numeric then
str = str:gsub("[^%d%.%-]", "")
end
inputObj.Value = str
textBox.Text = str
Library:SafeCallback(inputObj.Callback, str)
if inputObj.Changed then
Library:SafeCallback(inputObj.Changed, str)
end
end
​function inputObj:OnChanged(fn)
inputObj.Changed = fn
Library:SafeCallback(fn, inputObj.Value)
end
​Library.Options[idx] = inputObj
return inputObj
end
​-- Keybind
function containerObj:AddKeybind(idx, config)
config = config or {}
local keybind = {
Type = "Keybind",
Value = config.Default or "RightShift",
Mode = config.Mode or "Toggle",
Toggled = false,
Picking = false,
Callback = config.Callback,
ChangedCallback = config.ChangedCallback,
Changed = nil,
}
​local card = CreateElementCard(holderFrame, config.Title or idx, config.Description, true)
card.LabelWrap.Size = UDim2.new(1, -100, 0, 0)
​local badge = Creator.New("TextLabel", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.fromOffset(84, 24),
BackgroundTransparency = 0.85,
FontFace = FontMedium(),
Text = tostring(keybind.Value),
TextSize = 11.5,
TextXAlignment = Enum.TextXAlignment.Center,
ThemeTag = { BackgroundColor3 = "KeybindBg", TextColor3 = "Text" },
Parent = card.Frame,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
Creator.New("UIStroke", {
Transparency = 0.5,
ThemeTag = { Color = "InElementBorder" },
}),
})
​function keybind:GetState()
if keybind.Mode == "Always" then
return true
elseif keybind.Mode == "Hold" then
if keybind.Value == "None" then
return false
end
local ok, keyEnum = pcall(function() return Enum.KeyCode[keybind.Value] end)
if ok and keyEnum then
return UserInputService:IsKeyDown(keyEnum)
end
return false
else
return keybind.Toggled
end
end
​function keybind:SetValue(key, mode)
keybind.Value = tostring(key or "None")
if mode then
keybind.Mode = mode
end
badge.Text = keybind.Value
if keybind.ChangedCallback then
Library:SafeCallback(keybind.ChangedCallback, keybind.Value)
end
if keybind.Changed then
Library:SafeCallback(keybind.Changed, keybind.Value)
end
end
​function keybind:OnChanged(fn)
keybind.Changed = fn
end
​function keybind:OnClick(fn)
keybind.Callback = fn
end
​Creator.AddSignal(card.Frame.MouseButton1Click, function()
keybind.Picking = true
badge.Text = "..."
task.wait(0.1)
end)
​Creator.AddSignal(UserInputService.InputBegan, function(input, gameProcessed)
if keybind.Picking then
if input.UserInputType == Enum.UserInputType.Keyboard then
if input.KeyCode == Enum.KeyCode.Escape then
keybind.Picking = false
badge.Text = keybind.Value
return
end
keybind.Picking = false
keybind:SetValue(input.KeyCode.Name)
elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
keybind.Picking = false
keybind:SetValue("None")
end
return
end
​if gameProcessed or keybind.Value == "None" then
return
end
​if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == keybind.Value then
if keybind.Mode == "Toggle" then
keybind.Toggled = not keybind.Toggled
Library:SafeCallback(keybind.Callback, keybind.Toggled)
elseif keybind.Mode == "Hold" then
Library:SafeCallback(keybind.Callback, true)
end
end
end)
​Library.Options[idx] = keybind
return keybind
end
​-- Dropdown (Floating Overlay, Single/Multi, Searchable)
function containerObj:AddDropdown(idx, config)
config = config or {}
local multi = config.Multi == true
local allowNull = config.AllowNull == true
local searchable = config.Searchable ~= false
​local dropdown = {
Type = "Dropdown",
Values = config.Values or {},
Multi = multi,
Value = multi and {} or nil,
Callback = config.Callback,
Changed = nil,
}
​if multi then
if type(config.Default) == "table" then
for k, v in pairs(config.Default) do
if type(k) == "number" then
dropdown.Value[v] = true
elseif v then
dropdown.Value[k] = true
end
end
end
else
if type(config.Default) == "number" then
dropdown.Value = dropdown.Values[config.Default]
elseif config.Default ~= nil then
dropdown.Value = config.Default
elseif not allowNull and #dropdown.Values > 0 then
dropdown.Value = dropdown.Values[1]
end
end
​local card = CreateElementCard(holderFrame, config.Title or idx, config.Description, true)
card.LabelWrap.Size = UDim2.new(1, -156, 0, 0)
​local displayBtn = Creator.New("Frame", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.fromOffset(146, 28),
BackgroundTransparency = 0.88,
ThemeTag = { BackgroundColor3 = "DropdownFrame" },
Parent = card.Frame,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
Creator.New("UIStroke", {
Transparency = 0.5,
ThemeTag = { Color = "InElementBorder" },
}),
})
​local displayLabel = Creator.New("TextLabel", {
Position = UDim2.new(0, 9, 0, 0),
Size = UDim2.new(1, -28, 1, 0),
FontFace = FontRegular(),
Text = "--",
TextSize = 12,
TextTruncate = Enum.TextTruncate.AtEnd,
ThemeTag = { TextColor3 = "Text" },
Parent = displayBtn,
})
​local chevron = Creator.New("ImageLabel", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -7, 0.5, 0),
Size = UDim2.fromOffset(14, 14),
Image = Icons["chevron-down"],
ImageTransparency = 0.25,
ThemeTag = { ImageColor3 = "Text" },
Parent = displayBtn,
})
​local function FormatDisplay()
if multi then
local picked = {}
for _, v in ipairs(dropdown.Values) do
if dropdown.Value[v] then
table.insert(picked, tostring(v))
end
end
displayLabel.Text = (#picked > 0) and table.concat(picked, ", ") or "--"
else
displayLabel.Text = (dropdown.Value ~= nil) and tostring(dropdown.Value) or "--"
end
end
FormatDisplay()
​-- Floating popup menu
local open = false
local clickCatcher = nil
local popupFrame = nil
​local function ClosePopup()
if not open then
return
end
open = false
chevron.Rotation = 0
if clickCatcher then
clickCatcher:Destroy()
clickCatcher = nil
end
if popupFrame then
popupFrame:Destroy()
popupFrame = nil
end
end
​local function OpenPopup()
if open then
ClosePopup()
return
end
open = true
chevron.Rotation = 180
​clickCatcher = Creator.New("TextButton", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
ZIndex = 55,
Parent = OverlayLayer,
})
Creator.AddSignal(clickCatcher.MouseButton1Click, ClosePopup)
​local absPos = displayBtn.AbsolutePosition
local absSize = displayBtn.AbsoluteSize
local viewport = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
local popW = math.max(168, absSize.X)
local maxH = 210
local popX = math.clamp(absPos.X + absSize.X - popW, 8, viewport.X - popW - 8)
local popY = absPos.Y + absSize.Y + 4
if popY + maxH > viewport.Y - 12 then
popY = math.max(8, absPos.Y - maxH - 4)
end
​popupFrame = Creator.New("Frame", {
Position = UDim2.fromOffset(popX, popY),
Size = UDim2.fromOffset(popW, 0),
BackgroundTransparency = 0.03,
ZIndex = 56,
ClipsDescendants = true,
ThemeTag = { BackgroundColor3 = "DropdownHolder" },
Parent = OverlayLayer,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 7) }),
Creator.New("UIStroke", {
Transparency = 0.3,
ThemeTag = { Color = "DropdownBorder" },
}),
Creator.New("UIPadding", {
PaddingTop = UDim.new(0, 6),
PaddingBottom = UDim.new(0, 6),
PaddingLeft = UDim.new(0, 6),
PaddingRight = UDim.new(0, 6),
}),
})
​local topOffset = 0
local searchQuery = ""
local listScroll
​local function RebuildItems()
for _, ch in ipairs(listScroll:GetChildren()) do
if ch:IsA("TextButton") then
ch:Destroy()
end
end
​local count = 0
for _, val in ipairs(dropdown.Values) do
local text = tostring(val)
if searchQuery == "" or string.find(string.lower(text), string.lower(searchQuery), 1, true) then
count += 1
local isSelected = multi and (dropdown.Value[val] == true) or (dropdown.Value == val)
​local optBtn = Creator.New("TextButton", {
Size = UDim2.new(1, -4, 0, 28),
BackgroundTransparency = isSelected and 0.84 or 1,
ZIndex = 57,
ThemeTag = { BackgroundColor3 = "DropdownOption" },
Parent = listScroll,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
})
​local indicator = Creator.New("Frame", {
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 4, 0.5, 0),
Size = UDim2.fromOffset(3, isSelected and 14 or 0),
Visible = isSelected,
ZIndex = 58,
ThemeTag = { BackgroundColor3 = "Accent" },
Parent = optBtn,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(1, 0) }),
})
indicator.Visible = isSelected
​Creator.New("TextLabel", {
Position = UDim2.new(0, 14, 0, 0),
Size = UDim2.new(1, -18, 1, 0),
FontFace = isSelected and FontMedium() or FontRegular(),
Text = text,
TextSize = 12,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 58,
ThemeTag = { TextColor3 = "Text" },
Parent = optBtn,
})
​Creator.AddSignal(optBtn.MouseEnter, function()
if not isSelected then
optBtn.BackgroundTransparency = 0.9
end
end)
Creator.AddSignal(optBtn.MouseLeave, function()
if not isSelected then
optBtn.BackgroundTransparency = 1
end
end)
Creator.AddSignal(optBtn.MouseButton1Click, function()
if multi then
dropdown.Value[val] = not dropdown.Value[val] or nil
dropdown:SetValue(dropdown.Value)
RebuildItems()
else
if allowNull and dropdown.Value == val then
dropdown:SetValue(nil)
else
dropdown:SetValue(val)
end
ClosePopup()
end
end)
end
end
​local contentH = math.max(28, count * 31)
listScroll.CanvasSize = UDim2.fromOffset(0, contentH)
local targetH = math.min(maxH, topOffset + contentH + 14)
TweenService:Create(popupFrame, TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
Size = UDim2.fromOffset(popW, targetH),
}):Play()
end
​if searchable and #dropdown.Values > 4 then
topOffset = 32
local searchBox = Creator.New("TextBox", {
Size = UDim2.new(1, 0, 0, 26),
BackgroundTransparency = 0.86,
PlaceholderText = "Ara...",
Text = "",
TextSize = 12,
ZIndex = 57,
ThemeTag = { BackgroundColor3 = "InputBg", TextColor3 = "Text", PlaceholderColor3 = "SubText" },
Parent = popupFrame,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
Creator.New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
})
Creator.AddSignal(searchBox:GetPropertyChangedSignal("Text"), function()
searchQuery = searchBox.Text
RebuildItems()
end)
end
​listScroll = Creator.New("ScrollingFrame", {
Position = UDim2.fromOffset(0, topOffset),
Size = UDim2.new(1, 0, 1, -topOffset),
CanvasSize = UDim2.new(),
ZIndex = 57,
Parent = popupFrame,
}, {
Creator.New("UIListLayout", {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 3),
}),
})
​RebuildItems()
end
​function dropdown:SetValues(newValues)
dropdown.Values = newValues or {}
FormatDisplay()
end
​function dropdown:SetValue(val)
if multi then
local cleaned = {}
if type(val) == "table" then
for k, v in pairs(val) do
if v then
cleaned[k] = true
end
end
end
dropdown.Value = cleaned
else
dropdown.Value = val
end
FormatDisplay()
Library:SafeCallback(dropdown.Callback, dropdown.Value)
if dropdown.Changed then
Library:SafeCallback(dropdown.Changed, dropdown.Value)
end
end
​function dropdown:OnChanged(fn)
dropdown.Changed = fn
Library:SafeCallback(fn, dropdown.Value)
end
​Creator.AddSignal(card.Frame.MouseButton1Click, OpenPopup)
​Library.Options[idx] = dropdown
return dropdown
end
​-- Colorpicker (Fluent HSV 2D + Hue + Alpha + Hex/RGB Modal)
function containerObj:AddColorpicker(idx, config)
config = config or {}
local defaultColor = config.Default or Color3.fromRGB(96, 205, 255)
local hasAlpha = config.Transparency ~= nil
​local picker = {
Type = "Colorpicker",
Value = defaultColor,
Transparency = config.Transparency or 0,
Callback = config.Callback,
Changed = nil,
}
​local h, s, v = Color3.toHSV(defaultColor)
picker.Hue, picker.Sat, picker.Vib = h, s, v
​local card = CreateElementCard(holderFrame, config.Title or idx, config.Description, true)
card.LabelWrap.Size = UDim2.new(1, -56, 0, 0)
​local swatchHolder = Creator.New("ImageLabel", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.fromOffset(36, 20),
Image = Assets.AlphaChecker,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.fromOffset(10, 10),
Parent = card.Frame,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
Creator.New("UIStroke", {
Transparency = 0.45,
ThemeTag = { Color = "InElementBorder" },
}),
})
​local swatchFill = Creator.New("Frame", {
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = picker.Value,
BackgroundTransparency = picker.Transparency,
Parent = swatchHolder,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
})
​function picker:SetValueRGB(color, trans)
picker.Value = color
picker.Hue, picker.Sat, picker.Vib = Color3.toHSV(color)
if trans ~= nil then
picker.Transparency = math.clamp(trans, 0, 1)
end
swatchFill.BackgroundColor3 = picker.Value
swatchFill.BackgroundTransparency = picker.Transparency
Library:SafeCallback(picker.Callback, picker.Value, picker.Transparency)
if picker.Changed then
Library:SafeCallback(picker.Changed, picker.Value, picker.Transparency)
end
end
​function picker:OnChanged(fn)
picker.Changed = fn
Library:SafeCallback(fn, picker.Value, picker.Transparency)
end
​local function OpenColorDialog()
local tempH, tempS, tempV = picker.Hue, picker.Sat, picker.Vib
local tempAlpha = picker.Transparency
​local backdrop = Creator.New("TextButton", {
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 0.55,
ZIndex = 70,
Parent = OverlayLayer,
})
​local modalH = hasAlpha and 292 or 264
local modal = Creator.New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(330, modalH),
ZIndex = 71,
ThemeTag = { BackgroundColor3 = "DialogBg" },
Parent = backdrop,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 8) }),
Creator.New("UIStroke", {
Transparency = 0.3,
ThemeTag = { Color = "DialogBorder" },
}),
})
​Creator.New("TextLabel", {
Position = UDim2.fromOffset(16, 12),
Size = UDim2.new(1, -32, 0, 20),
FontFace = FontSemiBold(),
Text = config.Title or "Renk Secici",
TextSize = 14,
ZIndex = 72,
ThemeTag = { TextColor3 = "Text" },
Parent = modal,
})
​-- 2D Saturation/Value Map
local svMap = Creator.New("ImageLabel", {
Position = UDim2.fromOffset(16, 42),
Size = UDim2.fromOffset(164, 146),
BackgroundColor3 = Color3.fromHSV(tempH, 1, 1),
BackgroundTransparency = 0,
Image = Assets.SatValMap,
ZIndex = 72,
Parent = modal,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
})
​local svCursor = Creator.New("ImageLabel", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(tempS, 0, 1 - tempV, 0),
Size = UDim2.fromOffset(14, 14),
Image = Assets.ColorCursor,
ZIndex = 73,
Parent = svMap,
})
​-- Vertical Hue Bar
local hueBar = Creator.New("Frame", {
Position = UDim2.fromOffset(190, 42),
Size = UDim2.fromOffset(14, 146),
ZIndex = 72,
Parent = modal,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 4) }),
Creator.New("UIGradient", {
Rotation = 90,
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
}),
}),
})
​local hueKnob = Creator.New("ImageLabel", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, tempH, 0),
Size = UDim2.fromOffset(14, 14),
Image = Assets.Dot,
ImageColor3 = Color3.new(1, 1, 1),
ZIndex = 73,
Parent = hueBar,
})
​-- Preview & Hex/RGB Fields
local previewWrap = Creator.New("ImageLabel", {
Position = UDim2.fromOffset(216, 42),
Size = UDim2.fromOffset(98, 28),
Image = Assets.AlphaChecker,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.fromOffset(10, 10),
ZIndex = 72,
Parent = modal,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
})
​local previewFill = Creator.New("Frame", {
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.fromHSV(tempH, tempS, tempV),
BackgroundTransparency = tempAlpha,
ZIndex = 73,
Parent = previewWrap,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
})
​local function MakeField(labelText, yPos)
Creator.New("TextLabel", {
Position = UDim2.fromOffset(216, yPos),
Size = UDim2.fromOffset(24, 22),
FontFace = FontMedium(),
Text = labelText,
TextSize = 11,
ZIndex = 72,
ThemeTag = { TextColor3 = "SubText" },
Parent = modal,
})
local box = Creator.New("TextBox", {
Position = UDim2.fromOffset(244, yPos),
Size = UDim2.fromOffset(70, 22),
BackgroundTransparency = 0.85,
TextSize = 11.5,
TextXAlignment = Enum.TextXAlignment.Center,
ZIndex = 72,
ThemeTag = { BackgroundColor3 = "InputBg", TextColor3 = "Text" },
Parent = modal,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 4) }),
})
return box
end
​local hexBox = MakeField("Hex", 78)
local rBox = MakeField("R", 106)
local gBox = MakeField("G", 134)
local bBox = MakeField("B", 162)
​local alphaFill, alphaKnob, alphaBar
if hasAlpha then
alphaBar = Creator.New("ImageLabel", {
Position = UDim2.fromOffset(16, 200),
Size = UDim2.fromOffset(298, 14),
Image = Assets.AlphaChecker,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.fromOffset(10, 10),
ZIndex = 72,
Parent = modal,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 4) }),
})
alphaFill = Creator.New("Frame", {
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.fromHSV(tempH, tempS, tempV),
ZIndex = 73,
Parent = alphaBar,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 4) }),
Creator.New("UIGradient", {
Transparency = NumberSequence.new(0, 1),
}),
})
alphaKnob = Creator.New("ImageLabel", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(tempAlpha, 0, 0.5, 0),
Size = UDim2.fromOffset(14, 14),
Image = Assets.Dot,
ImageColor3 = Color3.new(1, 1, 1),
ZIndex = 74,
Parent = alphaBar,
})
end
​local function RefreshUI()
local col = Color3.fromHSV(tempH, tempS, tempV)
svMap.BackgroundColor3 = Color3.fromHSV(tempH, 1, 1)
svCursor.Position = UDim2.new(tempS, 0, 1 - tempV, 0)
hueKnob.Position = UDim2.new(0.5, 0, tempH, 0)
previewFill.BackgroundColor3 = col
previewFill.BackgroundTransparency = tempAlpha
if alphaFill and alphaKnob then
alphaFill.BackgroundColor3 = col
alphaKnob.Position = UDim2.new(tempAlpha, 0, 0.5, 0)
end
hexBox.Text = "#" .. col:ToHex():upper()
rBox.Text = tostring(math.floor(col.R * 255 + 0.5))
gBox.Text = tostring(math.floor(col.G * 255 + 0.5))
bBox.Text = tostring(math.floor(col.B * 255 + 0.5))
end
RefreshUI()
​local dragMode = nil
local conns = {}
local function Track(sig, fn)
table.insert(conns, sig:Connect(fn))
end
​local function HandleDrag(pos)
if dragMode == "SV" then
tempS = math.clamp((pos.X - svMap.AbsolutePosition.X) / math.max(1, svMap.AbsoluteSize.X), 0, 1)
tempV = 1 - math.clamp((pos.Y - svMap.AbsolutePosition.Y) / math.max(1, svMap.AbsoluteSize.Y), 0, 1)
RefreshUI()
elseif dragMode == "HUE" then
tempH = math.clamp((pos.Y - hueBar.AbsolutePosition.Y) / math.max(1, hueBar.AbsoluteSize.Y), 0, 0.999)
RefreshUI()
elseif dragMode == "ALPHA" and alphaBar then
tempAlpha = math.clamp((pos.X - alphaBar.AbsolutePosition.X) / math.max(1, alphaBar.AbsoluteSize.X), 0, 1)
RefreshUI()
end
end
​Track(svMap.InputBegan, function(inp)
if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
dragMode = "SV"
HandleDrag(inp.Position)
end
end)
Track(hueBar.InputBegan, function(inp)
if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
dragMode = "HUE"
HandleDrag(inp.Position)
end
end)
if alphaBar then
Track(alphaBar.InputBegan, function(inp)
if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
dragMode = "ALPHA"
HandleDrag(inp.Position)
end
end)
end
Track(UserInputService.InputChanged, function(inp)
if dragMode and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
HandleDrag(inp.Position)
end
end)
Track(UserInputService.InputEnded, function(inp)
if dragMode and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
dragMode = nil
end
end)
​Track(hexBox.FocusLost, function()
local ok, col = pcall(Color3.fromHex, hexBox.Text)
if ok and col then
tempH, tempS, tempV = Color3.toHSV(col)
end
RefreshUI()
end)
​local function OnRGBChanged()
local r = math.clamp(tonumber(rBox.Text) or 0, 0, 255)
local g = math.clamp(tonumber(gBox.Text) or 0, 0, 255)
local b = math.clamp(tonumber(bBox.Text) or 0, 0, 255)
tempH, tempS, tempV = Color3.toHSV(Color3.fromRGB(r, g, b))
RefreshUI()
end
Track(rBox.FocusLost, OnRGBChanged)
Track(gBox.FocusLost, OnRGBChanged)
Track(bBox.FocusLost, OnRGBChanged)
​-- Footer buttons
local footer = Creator.New("Frame", {
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, 52),
ZIndex = 72,
ThemeTag = { BackgroundColor3 = "DialogHolder" },
Parent = modal,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 8) }),
})
​local function CloseModal()
for _, c in ipairs(conns) do
c:Disconnect()
end
backdrop:Destroy()
end
​local okBtn = Creator.New("TextButton", {
Position = UDim2.new(0, 16, 0.5, -14),
Size = UDim2.new(0.5, -22, 0, 28),
Text = "Uygula",
TextSize = 12.5,
ZIndex = 73,
ThemeTag = { BackgroundColor3 = "Accent", TextColor3 = "ToggleKnobOn" },
Parent = footer,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
})
​local cancelBtn = Creator.New("TextButton", {
Position = UDim2.new(0.5, 6, 0.5, -14),
Size = UDim2.new(0.5, -22, 0, 28),
Text = "Iptal",
TextSize = 12.5,
ZIndex = 73,
ThemeTag = { BackgroundColor3 = "DialogButton", TextColor3 = "Text" },
Parent = footer,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
Creator.New("UIStroke", { ThemeTag = { Color = "DialogButtonBorder" } }),
})
​Track(okBtn.MouseButton1Click, function()
picker:SetValueRGB(Color3.fromHSV(tempH, tempS, tempV), hasAlpha and tempAlpha or nil)
CloseModal()
end)
Track(cancelBtn.MouseButton1Click, CloseModal)
Track(backdrop.MouseButton1Click, CloseModal)
end
​Creator.AddSignal(card.Frame.MouseButton1Click, OpenColorDialog)
​Library.Options[idx] = picker
return picker
end
​-- Section (sub-group inside a tab)
function containerObj:AddSection(title)
local secWrap = Creator.New("Frame", {
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
Parent = holderFrame,
}, {
Creator.New("UIListLayout", {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 5),
}),
Creator.New("UIPadding", {
PaddingTop = UDim.new(0, 6),
PaddingBottom = UDim.new(0, 2),
}),
Creator.New("TextLabel", {
LayoutOrder = 0,
Size = UDim2.new(1, 0, 0, 18),
FontFace = FontSemiBold(),
Text = title or "Bolum",
TextSize = 12.5,
ThemeTag = { TextColor3 = "SubText" },
}),
})
​local section = {}
AttachElements(section, secWrap, window)
return section
end
end
​-- 8. WINDOW COMPONENT (FLUENT LAYOUT, COMPACT DEFAULT SIZE)
​function Library:CreateWindow(config)
config = config or {}
local viewport = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
local isMobile = UserInputService.TouchEnabled and viewport.X < 900
​local defaultSize = config.Size or (isMobile and UDim2.fromOffset(420, 310) or UDim2.fromOffset(490, 360))
local minWidth = 380
local minHeight = 280
local tabWidth = config.TabWidth or (isMobile and 115 or 136)
​local clampedW = math.min(defaultSize.X.Offset, viewport.X - 24)
local clampedH = math.min(defaultSize.Y.Offset, viewport.Y - 40)
​local Window = {
Minimized = false,
Maximized = false,
Destroyed = false,
Tabs = {},
ActiveTab = nil,
MinimizeKey = config.MinimizeKey or Library.MinimizeKeybind,
Size = UDim2.fromOffset(clampedW, clampedH),
SavedPos = UDim2.fromOffset(math.floor((viewport.X - clampedW) / 2), math.floor((viewport.Y - clampedH) / 2)),
}
​local root = Creator.New("Frame", {
Name = "WindowRoot",
Position = Window.SavedPos,
Size = Window.Size,
BackgroundTransparency = Library.Transparency and 0.06 or 0,
ClipsDescendants = false,
ThemeTag = { BackgroundColor3 = "WindowBg" },
Parent = RootGui,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 9) }),
Creator.New("UIStroke", {
Transparency = 0.25,
ThemeTag = { Color = "WindowBorder" },
}),
})
​-- Subtle drop shadow
Creator.New("ImageLabel", {
Name = "Shadow",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(1, 36, 1, 36),
Image = Assets.Shadow,
ImageColor3 = Color3.new(0, 0, 0),
ImageTransparency = 0.55,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = Rect.new(99, 99, 99, 99),
ZIndex = 0,
Parent = root,
})
​-- Subtle noise overlay when Transparency is enabled
local noiseOverlay = Creator.New("ImageLabel", {
Size = UDim2.fromScale(1, 1),
Image = Assets.Noise,
ImageTransparency = Library.Transparency and 0.94 or 1,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.fromOffset(96, 96),
ZIndex = 1,
Parent = root,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 9) }),
})
​Creator.OnThemeUpdate(function()
if root and root.Parent then
root.BackgroundTransparency = Library.Transparency and 0.06 or 0
noiseOverlay.ImageTransparency = Library.Transparency and 0.94 or 1
end
end)
​-- Inner clipping frame
local inner = Creator.New("Frame", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
ClipsDescendants = true,
ZIndex = 2,
Parent = root,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 9) }),
})
​-- TitleBar (42px)
local titleBar = Creator.New("Frame", {
Name = "TitleBar",
Size = UDim2.new(1, 0, 0, 42),
BackgroundTransparency = 1,
ZIndex = 3,
Parent = inner,
})
​Creator.New("Frame", {
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, 1),
BackgroundTransparency = 0.35,
ThemeTag = { BackgroundColor3 = "TitleBarLine" },
Parent = titleBar,
})
​local titleRow = Creator.New("Frame", {
Position = UDim2.new(0, 14, 0, 0),
Size = UDim2.new(1, -120, 1, 0),
BackgroundTransparency = 1,
Parent = titleBar,
}, {
Creator.New("UIListLayout", {
FillDirection = Enum.FillDirection.Horizontal,
VerticalAlignment = Enum.VerticalAlignment.Center,
Padding = UDim.new(0, 6),
}),
Creator.New("TextLabel", {
Size = UDim2.new(0, 0, 0, 18),
AutomaticSize = Enum.AutomaticSize.X,
FontFace = FontSemiBold(),
Text = config.Title or "TitsUI",
TextSize = 13,
ThemeTag = { TextColor3 = "Text" },
}),
Creator.New("TextLabel", {
Size = UDim2.new(0, 0, 0, 16),
AutomaticSize = Enum.AutomaticSize.X,
FontFace = FontRegular(),
Text = config.SubTitle or "",
TextSize = 11.5,
Visible = (config.SubTitle ~= nil and config.SubTitle ~= ""),
ThemeTag = { TextColor3 = "SubText" },
}),
})
titleRow.Visible = true
​local function MakeTitleButton(iconAsset, posX, onClick)
local btn = Creator.New("TextButton", {
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, posX, 0.5, 0),
Size = UDim2.fromOffset(30, 26),
BackgroundTransparency = 1,
ThemeTag = { BackgroundColor3 = "TabHover" },
Parent = titleBar,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
})
local img = Creator.New("ImageLabel", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(14, 14),
Image = iconAsset,
ThemeTag = { ImageColor3 = "Text" },
Parent = btn,
})
local hoverM = SpringMotor.new(1, function(tr)
if btn and btn.Parent then
btn.BackgroundTransparency = tr
end
end)
Creator.AddSignal(btn.MouseEnter, function() hoverM:SetGoal(0.86, 12, 1) end)
Creator.AddSignal(btn.MouseLeave, function() hoverM:SetGoal(1, 12, 1) end)
Creator.AddSignal(btn.MouseButton1Click, onClick)
return btn, img
end
​-- Floating reopen pill (visible when minimized)
local reopenPill = Creator.New("TextButton", {
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 12),
Size = UDim2.fromOffset(118, 30),
BackgroundTransparency = 0.08,
Text = config.Title or "TitsUI",
TextSize = 12,
FontFace = FontSemiBold(),
Visible = false,
ZIndex = 40,
ThemeTag = { BackgroundColor3 = "WindowBgSolid", TextColor3 = "Text" },
Parent = RootGui,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(1, 0) }),
Creator.New("UIStroke", { Transparency = 0.25, ThemeTag = { Color = "Accent" } }),
})
​function Window:Minimize()
Window.Minimized = not Window.Minimized
root.Visible = not Window.Minimized
reopenPill.Visible = Window.Minimized
end
​Creator.AddSignal(reopenPill.MouseButton1Click, function()
if Window.Minimized then
Window:Minimize()
end
end)
​local maxBtn, maxIcon
local function ToggleMaximize()
local vp = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
Window.Maximized = not Window.Maximized
if Window.Maximized then
Window.SavedPos = root.Position
Window.Size = root.Size
maxIcon.Image = Assets.Restore
TweenService:Create(root, TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
Position = UDim2.fromOffset(14, 14),
Size = UDim2.fromOffset(vp.X - 28, vp.Y - 28),
}):Play()
else
maxIcon.Image = Assets.Max
TweenService:Create(root, TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
Position = Window.SavedPos,
Size = Window.Size,
}):Play()
end
end
​MakeTitleButton(Assets.Min, -74, function() Window:Minimize() end)
maxBtn, maxIcon = MakeTitleButton(Assets.Max, -41, ToggleMaximize)
MakeTitleButton(Assets.Close, -8, function()
Window:Dialog({
Title = "Pencereyi Kapat",
Content = "Arayuzu kapatmak istiyor musunuz?",
Buttons = {
{ Title = "Kapat", Callback = function() Window:Destroy() end },
{ Title = "Iptal" },
},
})
end)
maxBtn.Visible = true
​-- Window dragging on TitleBar
local dragging, dragStart, startPos
Creator.AddSignal(titleBar.InputBegan, function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if Window.Maximized then
return
end
dragging = true
dragStart = input.Position
startPos = root.Position
end
end)
Creator.AddSignal(UserInputService.InputChanged, function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local delta = input.Position - dragStart
root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
end)
Creator.AddSignal(UserInputService.InputEnded, function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
dragging = false
Window.SavedPos = root.Position
end
end)
​-- Bottom-right Resize Grip
local resizeGrip = Creator.New("TextButton", {
AnchorPoint = Vector2.new(1, 1),
Position = UDim2.new(1, 0, 1, 0),
Size = UDim2.fromOffset(18, 18),
BackgroundTransparency = 1,
ZIndex = 10,
Parent = inner,
})
local resizing, resizeStart, startSize
Creator.AddSignal(resizeGrip.InputBegan, function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if Window.Maximized then
return
end
resizing = true
resizeStart = input.Position
startSize = root.Size
end
end)
Creator.AddSignal(UserInputService.InputChanged, function(input)
if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local delta = input.Position - resizeStart
local vp = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
local newW = math.clamp(startSize.X.Offset + delta.X, minWidth, vp.X - 24)
local newH = math.clamp(startSize.Y.Offset + delta.Y, minHeight, vp.Y - 40)
root.Size = UDim2.fromOffset(newW, newH)
Window.Size = root.Size
end
end)
Creator.AddSignal(UserInputService.InputEnded, function(input)
if resizing and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
resizing = false
end
end)
​-- Body Container (Sidebar + Content)
local body = Creator.New("Frame", {
Position = UDim2.fromOffset(0, 42),
Size = UDim2.new(1, 0, 1, -42),
BackgroundTransparency = 1,
Parent = inner,
})
​-- Left Tab Sidebar
local sidebar = Creator.New("Frame", {
Size = UDim2.new(0, tabWidth, 1, 0),
BackgroundTransparency = 0.55,
ThemeTag = { BackgroundColor3 = "SidebarBg" },
Parent = body,
})
​Creator.New("Frame", {
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, 0, 0, 0),
Size = UDim2.new(0, 1, 1, 0),
BackgroundTransparency = 0.45,
ThemeTag = { BackgroundColor3 = "TitleBarLine" },
Parent = sidebar,
})
​local tabScroll = Creator.New("ScrollingFrame", {
Size = UDim2.new(1, 0, 1, 0),
CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ScrollBarThickness = 2,
Parent = sidebar,
}, {
Creator.New("UIPadding", {
PaddingTop = UDim.new(0, 8),
PaddingBottom = UDim.new(0, 8),
PaddingLeft = UDim.new(0, 8),
PaddingRight = UDim.new(0, 8),
}),
Creator.New("UIListLayout", {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 4),
}),
})
​-- Spring-animated active tab accent pill
local tabSelector = Creator.New("Frame", {
Size = UDim2.fromOffset(3, 16),
Position = UDim2.fromOffset(8, 16),
Visible = false,
ZIndex = 5,
ThemeTag = { BackgroundColor3 = "Accent" },
Parent = sidebar,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(1, 0) }),
})
​local selectorMotor = SpringMotor.new(16, function(y)
if tabSelector and tabSelector.Parent then
tabSelector.Position = UDim2.fromOffset(8, y)
end
end)
​-- Right Content Area
local contentArea = Creator.New("Frame", {
Position = UDim2.fromOffset(tabWidth, 0),
Size = UDim2.new(1, -tabWidth, 1, 0),
BackgroundTransparency = 1,
Parent = body,
})
​local activeTabTitle = Creator.New("TextLabel", {
Position = UDim2.fromOffset(16, 12),
Size = UDim2.new(1, -32, 0, 24),
FontFace = FontSemiBold(),
Text = "",
TextSize = 18,
ThemeTag = { TextColor3 = "Text" },
Parent = contentArea,
})
​local pagesHolder = Creator.New("Frame", {
Position = UDim2.fromOffset(0, 42),
Size = UDim2.new(1, 0, 1, -42),
BackgroundTransparency = 1,
ClipsDescendants = true,
Parent = contentArea,
})
​-- In-Window Dialog API
function Window:Dialog(dConfig)
dConfig = dConfig or {}
local tint = Creator.New("TextButton", {
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 1,
ZIndex = 20,
Parent = inner,
})
​local box = Creator.New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(300, 148),
ZIndex = 21,
ThemeTag = { BackgroundColor3 = "DialogBg" },
Parent = tint,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 8) }),
Creator.New("UIStroke", {
Transparency = 0.3,
ThemeTag = { Color = "DialogBorder" },
}),
})
​local scale = Creator.New("UIScale", { Scale = 0.92, Parent = box })
​Creator.New("TextLabel", {
Position = UDim2.fromOffset(18, 16),
Size = UDim2.new(1, -36, 0, 20),
FontFace = FontSemiBold(),
Text = dConfig.Title or "Onay",
TextSize = 15,
ZIndex = 22,
ThemeTag = { TextColor3 = "Text" },
Parent = box,
})
​Creator.New("TextLabel", {
Position = UDim2.fromOffset(18, 42),
Size = UDim2.new(1, -36, 0, 46),
FontFace = FontRegular(),
Text = dConfig.Content or "",
TextSize = 12.5,
TextWrapped = true,
TextYAlignment = Enum.TextYAlignment.Top,
ZIndex = 22,
ThemeTag = { TextColor3 = "SubText" },
Parent = box,
})
​local footer = Creator.New("Frame", {
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, 50),
ZIndex = 22,
ThemeTag = { BackgroundColor3 = "DialogHolder" },
Parent = box,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 8) }),
Creator.New("UIPadding", {
PaddingLeft = UDim.new(0, 14),
PaddingRight = UDim.new(0, 14),
PaddingTop = UDim.new(0, 10),
PaddingBottom = UDim.new(0, 10),
}),
Creator.New("UIListLayout", {
FillDirection = Enum.FillDirection.Horizontal,
HorizontalAlignment = Enum.HorizontalAlignment.Center,
Padding = UDim.new(0, 8),
}),
})
​local closed = false
local function CloseDialog()
if closed then
return
end
closed = true
TweenService:Create(tint, TweenInfo.new(0.14), { BackgroundTransparency = 1 }):Play()
TweenService:Create(scale, TweenInfo.new(0.14), { Scale = 0.94 }):Play()
task.delay(0.15, function()
if tint and tint.Parent then
tint:Destroy()
end
end)
end
​local buttons = dConfig.Buttons or { { Title = "Tamam" } }
local btnScaleW = 1 / math.max(1, #buttons)
for i, bDef in ipairs(buttons) do
local isPrimary = (i == 1 and #buttons > 1)
local dBtn = Creator.New("TextButton", {
Size = UDim2.new(btnScaleW, -4, 1, 0),
Text = bDef.Title or "Tamam",
TextSize = 12.5,
FontFace = FontMedium(),
ZIndex = 23,
ThemeTag = {
BackgroundColor3 = isPrimary and "Accent" or "DialogButton",
TextColor3 = isPrimary and "ToggleKnobOn" or "Text",
},
Parent = footer,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 5) }),
})
if not isPrimary then
Creator.New("UIStroke", { ThemeTag = { Color = "DialogButtonBorder" }, Parent = dBtn })
end
Creator.AddSignal(dBtn.MouseButton1Click, function()
CloseDialog()
Library:SafeCallback(bDef.Callback)
end)
end
​TweenService:Create(tint, TweenInfo.new(0.16), { BackgroundTransparency = 0.52 }):Play()
TweenService:Create(scale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
end
​-- AddTab API
function Window:AddTab(tConfig)
tConfig = tConfig or {}
local tabIndex = #Window.Tabs + 1
local tabTitle = tConfig.Title or ("Sekme " .. tabIndex)
local iconAsset = GetIcon(tConfig.Icon)
​local tabBtn = Creator.New("TextButton", {
LayoutOrder = tabIndex,
Size = UDim2.new(1, 0, 0, 32),
BackgroundTransparency = 1,
ThemeTag = { BackgroundColor3 = "TabHover" },
Parent = tabScroll,
}, {
Creator.New("UICorner", { CornerRadius = UDim.new(0, 6) }),
})
​local textOffset = 12
if iconAsset then
textOffset = 34
Creator.New("ImageLabel", {
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 11, 0.5, 0),
Size = UDim2.fromOffset(15, 15),
Image = iconAsset,
ImageTransparency = 0.15,
ThemeTag = { ImageColor3 = "Text" },
Parent = tabBtn,
})
end
​Creator.New("TextLabel", {
Position = UDim2.new(0, textOffset, 0, 0),
Size = UDim2.new(1, -textOffset - 6, 1, 0),
FontFace = FontMedium(),
Text = tabTitle,
TextSize = 12.5,
TextTruncate = Enum.TextTruncate.AtEnd,
ThemeTag = { TextColor3 = "Text" },
Parent = tabBtn,
})
​local pageScroll = Creator.New("ScrollingFrame", {
Size = UDim2.fromScale(1, 1),
CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
Visible = false,
Parent = pagesHolder,
}, {
Creator.New("UIPadding", {
PaddingTop = UDim.new(0, 4),
PaddingBottom = UDim.new(0, 14),
PaddingLeft = UDim.new(0, 14),
PaddingRight = UDim.new(0, 14),
}),
Creator.New("UIListLayout", {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 6),
}),
})
​local btnHover = SpringMotor.new(1, function(tr)
if tabBtn and tabBtn.Parent then
tabBtn.BackgroundTransparency = tr
end
end)
​local tabObj = {
Index = tabIndex,
Title = tabTitle,
Button = tabBtn,
Page = pageScroll,
HoverMotor = btnHover,
}
​AttachElements(tabObj, pageScroll, Window)
​Creator.AddSignal(tabBtn.MouseEnter, function()
if Window.ActiveTab ~= tabObj then
btnHover:SetGoal(0.91, 12, 1)
end
end)
Creator.AddSignal(tabBtn.MouseLeave, function()
if Window.ActiveTab ~= tabObj then
btnHover:SetGoal(1, 12, 1)
end
end)
Creator.AddSignal(tabBtn.MouseButton1Click, function()
Window:SelectTab(tabIndex)
end)
​table.insert(Window.Tabs, tabObj)
if tabIndex == 1 then
Window:SelectTab(1)
end
return tabObj
end
​function Window:SelectTab(indexOrTitle)
local target = nil
for _, tab in ipairs(Window.Tabs) do
if tab.Index == indexOrTitle or tab.Title == indexOrTitle then
target = tab
break
end
end
if not target then
return
end
​for _, tab in ipairs(Window.Tabs) do
local active = (tab == target)
tab.Page.Visible = active
tab.HoverMotor:SetGoal(active and 0.87 or 1, 10, 1)
end
​Window.ActiveTab = target
activeTabTitle.Text = target.Title
tabSelector.Visible = true
local relY = (target.Index - 1) * 36 + 16 - tabScroll.CanvasPosition.Y
selectorMotor:SetGoal(relY, 9, 0.85)
end
​Creator.AddSignal(tabScroll:GetPropertyChangedSignal("CanvasPosition"), function()
if Window.ActiveTab then
local relY = (Window.ActiveTab.Index - 1) * 36 + 16 - tabScroll.CanvasPosition.Y
selectorMotor:SetInstant(relY)
end
end)
​-- Global Minimize Keybind
Creator.AddSignal(UserInputService.InputBegan, function(input, gameProcessed)
if gameProcessed or Window.Destroyed then
return
end
local key = Library.MinimizeKeybind
if typeof(key) == "EnumItem" and input.KeyCode == key then
Window:Minimize()
elseif type(key) == "string" and input.KeyCode.Name == key then
Window:Minimize()
end
end)
​function Window:Destroy()
if Window.Destroyed then
return
end
Window.Destroyed = true
selectorMotor:Destroy()
reopenPill:Destroy()
root:Destroy()
end
​table.insert(Library.Windows, Window)
return Window
end
​-- 9. INTERFACE & CONFIG MANAGERS (BUILT-IN ADDONS)
​function Library:BuildInterfaceSection(tab)
local section = tab:AddSection("Arayuz")
​section:AddDropdown("TitsUI_Theme", {
Title = "Tema",
Description = "Arayuz renk paletini degistirir.",
Values = Library.Themes,
Default = Library.Theme,
Searchable = false,
Callback = function(value)
Library:SetTheme(value)
end,
})
​section:AddToggle("TitsUI_Transparency", {
Title = "Saydamlik",
Description = "Pencere arka planinda hafif saydam doku kullanir.",
Default = Library.Transparency,
Callback = function(state)
Library:ToggleTransparency(state)
end,
})
​section:AddKeybind("TitsUI_MinimizeKey", {
Title = "Kucultme Tusu",
Description = "Pencereyi gizleyip acan kisayol tusu.",
Default = typeof(Library.MinimizeKeybind) == "EnumItem" and Library.MinimizeKeybind.Name or tostring(Library.MinimizeKeybind),
Mode = "Toggle",
ChangedCallback = function(newKey)
Library.MinimizeKeybind = newKey
end,
})
end
​function Library:BuildConfigSection(tab, folderName)
folderName = folderName or "TitsUI_Configs"
local MemoryConfigs = {}
local hasFS = (writefile ~= nil and readfile ~= nil and isfile ~= nil and makefolder ~= nil and listfiles ~= nil)
​local function EnsureFolder()
if hasFS and not isfolder(folderName) then
pcall(makefolder, folderName)
end
end
​local function ListConfigs()
local names = {}
if hasFS then
EnsureFolder()
local ok, files = pcall(listfiles, folderName)
if ok and type(files) == "table" then
for _, path in ipairs(files) do
local name = path:match("([^/\]+)%.json$")
if name then
table.insert(names, name)
end
end
end
else
for name in pairs(MemoryConfigs) do
table.insert(names, name)
end
end
table.sort(names)
return names
end
​local function SerializeOptions()
local data = {}
for idx, opt in pairs(Library.Options) do
if not string.find(idx, "^TitsUI_") then
if opt.Type == "Toggle" or opt.Type == "Slider" or opt.Type == "Input" or opt.Type == "Dropdown" then
data[idx] = { Type = opt.Type, Value = opt.Value }
elseif opt.Type == "Keybind" then
data[idx] = { Type = "Keybind", Value = opt.Value, Mode = opt.Mode }
elseif opt.Type == "Colorpicker" then
data[idx] = { Type = "Colorpicker", Hex = opt.Value:ToHex(), Transparency = opt.Transparency }
end
end
end
return HttpService:JSONEncode(data)
end
​local function DeserializeOptions(jsonText)
local ok, data = pcall(HttpService.JSONDecode, HttpService, jsonText)
if not ok or type(data) ~= "table" then
return false
end
for idx, saved in pairs(data) do
local opt = Library.Options[idx]
if opt and saved.Type == opt.Type then
if opt.Type == "Colorpicker" then
local cOk, col = pcall(Color3.fromHex, saved.Hex)
if cOk and col then
opt:SetValueRGB(col, saved.Transparency)
end
elseif opt.Type == "Keybind" then
opt:SetValue(saved.Value, saved.Mode)
else
opt:SetValue(saved.Value)
end
end
end
return true
end
​local section = tab:AddSection("Yapilandirma")
​local nameInput = section:AddInput("TitsUI_ConfigName", {
Title = "Profil Adi",
Placeholder = "ornek_profil",
})
​local listDropdown = section:AddDropdown("TitsUI_ConfigList", {
Title = "Kayitli Profiller",
Values = ListConfigs(),
AllowNull = true,
Searchable = false,
})
​section:AddButton({
Title = "Profili Kaydet",
Description = "Mevcut tum ayarlari secili isimle kaydeder.",
Callback = function()
local name = nameInput.Value:gsub("%s+", "")
if name == "" then
Library:Notify({ Title = "Yapilandirma", Content = "Gecerli bir profil adi girin.", Duration = 3 })
return
end
local payload = SerializeOptions()
if hasFS then
EnsureFolder()
pcall(writefile, folderName .. "/" .. name .. ".json", payload)
else
MemoryConfigs[name] = payload
end
listDropdown:SetValues(ListConfigs())
listDropdown:SetValue(name)
Library:Notify({ Title = "Kaydedildi", Content = "'" .. name .. "' profili kaydedildi.", Duration = 3 })
end,
})
​section:AddButton({
Title = "Secili Profili Yukle",
Description = "Listedeki profili aninda uygular.",
Callback = function()
local selected = listDropdown.Value
if not selected then
Library:Notify({ Title = "Yapilandirma", Content = "Yuklemek icin bir profil secin.", Duration = 3 })
return
end
local raw = nil
if hasFS then
local path = folderName .. "/" .. selected .. ".json"
if isfile(path) then
raw = readfile(path)
end
else
raw = MemoryConfigs[selected]
end
if raw and DeserializeOptions(raw) then
Library:Notify({ Title = "Yuklendi", Content = "'" .. selected .. "' profili uygulandi.", Duration = 3 })
else
Library:Notify({ Title = "Hata", Content = "Profil okunamadi.", Duration = 3 })
end
end,
})
​section:AddButton({
Title = "Secili Profili Sil",
Callback = function()
local selected = listDropdown.Value
if not selected then
return
end
if hasFS and delfile then
local path = folderName .. "/" .. selected .. ".json"
if isfile(path) then
pcall(delfile, path)
end
else
MemoryConfigs[selected] = nil
end
listDropdown:SetValues(ListConfigs())
listDropdown:SetValue(nil)
Library:Notify({ Title = "Silindi", Content = "'" .. selected .. "' profili silindi.", Duration = 3 })
end,
})
end
​function Library:Destroy()
Library.Unloaded = true
for _, win in ipairs(Library.Windows) do
pcall(function() win:Destroy() end)
end
Creator.DisconnectAll()
if RootGui and RootGui.Parent then
RootGui:Destroy()
end
end
​-- 10. AUTO-RUN EXAMPLE (DIRECT EXECUTION, NO _G REQUIRED)
​if RunExample then
local Window = Library:CreateWindow({
Title = "TitsUI",
SubTitle = "v" .. Library.Version,
TabWidth = 136,
Size = UDim2.fromOffset(490, 360),
MinimizeKey = Enum.KeyCode.LeftControl,
})
​local Tabs = {
Genel = Window:AddTab({ Title = "Genel", Icon = "home" }),
Bilesenler = Window:AddTab({ Title = "Bilesenler", Icon = "sliders" }),
Ayarlar = Window:AddTab({ Title = "Ayarlar", Icon = "settings" }),
}
​-- Tab 1: Genel
Tabs.Genel:AddParagraph({
Title = "TitsUI v4.0 Hazir",
Content = "Sol Ctrl tusuyla pencereyi kucultup acabilir, sag alt koseden boyutunu ayarlayabilir ve Ayarlar sekmesinden temayi canli degistirebilirsiniz.",
})
​Tabs.Genel:AddButton({
Title = "Onay Penceresi Ac",
Description = "Pencere ici karartmali diyalog ornegi.",
Callback = function()
Window:Dialog({
Title = "Islem Onayi",
Content = "Varsayilan ayarlari sifirlamak istediginize emin misiniz?",
Buttons = {
{
Title = "Onayla",
Callback = function()
Library:Notify({
Title = "Onaylandi",
Content = "Islem basariyla uygulandi.",
Duration = 3,
})
end,
},
{ Title = "Vazgec" },
},
})
end,
})
​Tabs.Genel:AddButton({
Title = "Bildirim Gonder",
Description = "Sag alt kosede otomatik kapanan bildirim gosterir.",
Callback = function()
Library:Notify({
Title = "Sistem Durumu",
Content = "Tum bilesenler aktif ve sorunsuz calisiyor.",
SubContent = "Kapatmak icin X butonuna basabilirsiniz.",
Duration = 4,
})
end,
})
​local hizToggle = Tabs.Genel:AddToggle("HizArtir", {
Title = "Otomatik Kosu",
Description = "Karakter yurume hizini ayarlanan degere ceker.",
Default = false,
})
hizToggle:OnChanged(function(state)
local char = LocalPlayer and LocalPlayer.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum then
hum.WalkSpeed = state and (Library.Options.YurumeHizi and Library.Options.YurumeHizi.Value or 24) or 16
end
end)
​-- Tab 2: Bilesenler
local hareketSec = Tabs.Bilesenler:AddSection("Hareket ve Degerler")
​hareketSec:AddSlider("YurumeHizi", {
Title = "Yurume Hizi",
Description = "Surukleyin veya kutuya dogrudan sayi yazin.",
Default = 24,
Min = 16,
Max = 100,
Rounding = 0,
Callback = function(val)
if Library.Options.HizArtir and Library.Options.HizArtir.Value then
local char = LocalPlayer and LocalPlayer.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum then
hum.WalkSpeed = val
end
end
end,
})
​hareketSec:AddDropdown("ModSecimi", {
Title = "Calisma Modu",
Description = "Tekli secim acilir listesi.",
Values = { "Dengeli", "Performans", "Sessiz", "Ozel" },
Default = "Dengeli",
})
​hareketSec:AddDropdown("CokluSecim", {
Title = "Aktif Katmanlar",
Description = "Aramali ve coklu secim destekli liste.",
Values = { "Isiklandirma", "Golge", "Parcacik", "Sis", "Yansima", "Bulaniklastirma" },
Multi = true,
Default = { "Isiklandirma", "Golge" },
})
​local gorunumSec = Tabs.Bilesenler:AddSection("Gorunum ve Kisayol")
​gorunumSec:AddColorpicker("VurguRengi", {
Title = "Ozel Renk",
Description = "HSV paleti, saydamlik ve Hex/RGB girisi icerir.",
Default = Color3.fromRGB(96, 205, 255),
Transparency = 0,
})
​gorunumSec:AddKeybind("AksiyonTusu", {
Title = "Hizli Aksiyon Tusu",
Description = "Degistirmek icin tiklayip yeni bir tusa basin.",
Default = "F",
Mode = "Toggle",
Callback = function(active)
Library:Notify({
Title = "Kisayol Tetiklendi",
Content = active and "Aksiyon acildi." or "Aksiyon kapatildi.",
Duration = 2.5,
})
end,
})
​gorunumSec:AddInput("OyuncuNotu", {
Title = "Ozel Etiket",
Description = "Enter tusuna basildiginda guncellenir.",
Default = "Varsayilan",
Placeholder = "Metin girin...",
Finished = true,
})
​-- Tab 3: Ayarlar
Library:BuildInterfaceSection(Tabs.Ayarlar)
Library:BuildConfigSection(Tabs.Ayarlar, "TitsUI_Profiller")
​Window:SelectTab(1)
​Library:Notify({
Title = "TitsUI Yuklendi",
Content = "Kucultmek icin Sol Ctrl tusunu kullanabilirsiniz.",
Duration = 4,
})
end
​return Library
