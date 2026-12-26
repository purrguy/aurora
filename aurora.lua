--[[

    █████╗ ██╗   ██╗██████╗  ██████╗ ██████╗  █████╗     ██╗   ██╗██╗
   ██╔══██╗██║   ██║██╔══██╗██╔═══██╗██╔══██╗██╔══██╗    ██║   ██║██║
   ███████║██║   ██║██████╔╝██║   ██║██████╔╝███████║    ██║   ██║██║
   ██╔══██║██║   ██║██╔══██╗██║   ██║██╔══██╗██╔══██║    ██║   ██║██║
   ██║  ██║╚██████╔╝██║  ██║╚██████╔╝██║  ██║██║  ██║    ╚██████╔╝██║
   ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝     ╚═════╝ ╚═╝

   Aurora UI  •  v1.2.1
   A modern, lightweight and fully themeable interface library for Roblox.

   Usage:
     local Aurora = loadstring(game:HttpGet("https://raw.githubusercontent.com/mixask/aurora/refs/heads/main/aurora.lua"))()

   Features:
     - Customizable tabs (icon, color, order, lock)
     - Buttons / Toggles / Sliders / Dropdowns (single + multi) / Inputs / Keybinds
     - Info paragraphs, sections and dividers
     - Title bar with icon, subtitle, minimize and close
     - Minimize collapses the window into a single draggable icon (rbxassetid customizable)
     - Bottom-left user panel: avatar, username and a settings gear
     - Notifications, themes, UI scaling, config flags

]]

--// Services
local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local CoreGui           = game:GetService("CoreGui")
local HttpService       = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

--// Library
local Aurora = {
	Version      = "1.2.1",
	Flags        = {},   -- Flag -> value
	Options      = {},   -- Flag -> element object
	Windows      = {},
	ThemeName    = "Aurora",
	Connections  = {},
	Unloaded     = false,
}
Aurora.__index = Aurora

----------------------------------------------------------------------
-- THEMES
----------------------------------------------------------------------
Aurora.Themes = {
	Aurora = {
		Accent        = Color3.fromRGB(124, 106, 255),
		AccentSoft    = Color3.fromRGB(168, 120, 255),
		Background    = Color3.fromRGB(13, 13, 18),
		Sidebar       = Color3.fromRGB(17, 17, 23),
		Topbar        = Color3.fromRGB(16, 16, 22),
		Element       = Color3.fromRGB(24, 24, 32),
		ElementHover  = Color3.fromRGB(31, 31, 41),
		Stroke        = Color3.fromRGB(45, 45, 58),
		Text          = Color3.fromRGB(240, 240, 248),
		SubText       = Color3.fromRGB(146, 146, 166),
		Success       = Color3.fromRGB(87, 214, 148),
		Danger        = Color3.fromRGB(255, 96, 110),
	},
	Midnight = {
		Accent        = Color3.fromRGB(64, 156, 255),
		AccentSoft    = Color3.fromRGB(96, 208, 255),
		Background    = Color3.fromRGB(11, 14, 20),
		Sidebar       = Color3.fromRGB(14, 18, 26),
		Topbar        = Color3.fromRGB(13, 17, 25),
		Element       = Color3.fromRGB(20, 26, 36),
		ElementHover  = Color3.fromRGB(27, 34, 46),
		Stroke        = Color3.fromRGB(38, 48, 64),
		Text          = Color3.fromRGB(233, 240, 250),
		SubText       = Color3.fromRGB(132, 148, 170),
		Success       = Color3.fromRGB(72, 214, 168),
		Danger        = Color3.fromRGB(255, 104, 112),
	},
	Rose = {
		Accent        = Color3.fromRGB(255, 92, 148),
		AccentSoft    = Color3.fromRGB(255, 142, 176),
		Background    = Color3.fromRGB(18, 12, 16),
		Sidebar       = Color3.fromRGB(23, 15, 20),
		Topbar        = Color3.fromRGB(21, 14, 19),
		Element       = Color3.fromRGB(31, 20, 27),
		ElementHover  = Color3.fromRGB(40, 26, 34),
		Stroke        = Color3.fromRGB(58, 38, 50),
		Text          = Color3.fromRGB(250, 238, 244),
		SubText       = Color3.fromRGB(176, 146, 162),
		Success       = Color3.fromRGB(104, 214, 156),
		Danger        = Color3.fromRGB(255, 96, 110),
	},
	Emerald = {
		Accent        = Color3.fromRGB(52, 211, 153),
		AccentSoft    = Color3.fromRGB(110, 231, 183),
		Background    = Color3.fromRGB(10, 17, 15),
		Sidebar       = Color3.fromRGB(13, 22, 19),
		Topbar        = Color3.fromRGB(12, 20, 18),
		Element       = Color3.fromRGB(18, 30, 26),
		ElementHover  = Color3.fromRGB(24, 39, 34),
		Stroke        = Color3.fromRGB(35, 56, 48),
		Text          = Color3.fromRGB(232, 248, 242),
		SubText       = Color3.fromRGB(130, 166, 156),
		Success       = Color3.fromRGB(52, 211, 153),
		Danger        = Color3.fromRGB(255, 108, 108),
	},
	Daylight = {
		Accent        = Color3.fromRGB(99, 91, 255),
		AccentSoft    = Color3.fromRGB(140, 122, 255),
		Background    = Color3.fromRGB(244, 245, 250),
		Sidebar       = Color3.fromRGB(238, 240, 247),
		Topbar        = Color3.fromRGB(240, 242, 248),
		Element       = Color3.fromRGB(255, 255, 255),
		ElementHover  = Color3.fromRGB(246, 247, 252),
		Stroke        = Color3.fromRGB(218, 221, 233),
		Text          = Color3.fromRGB(24, 25, 34),
		SubText       = Color3.fromRGB(112, 116, 134),
		Success       = Color3.fromRGB(36, 176, 118),
		Danger        = Color3.fromRGB(226, 68, 84),
	},
	-- Gold (Greedy-style)
	Gold = {
		Accent        = Color3.fromRGB(232, 195, 106),
		AccentSoft    = Color3.fromRGB(255, 224, 150),
		Background    = Color3.fromRGB(10, 8, 4),
		Sidebar       = Color3.fromRGB(14, 11, 6),
		Topbar        = Color3.fromRGB(12, 10, 5),
		Element       = Color3.fromRGB(22, 18, 10),
		ElementHover  = Color3.fromRGB(32, 26, 14),
		Stroke        = Color3.fromRGB(58, 46, 22),
		Text          = Color3.fromRGB(255, 240, 210),
		SubText       = Color3.fromRGB(180, 155, 110),
		Success       = Color3.fromRGB(200, 180, 90),
		Danger        = Color3.fromRGB(220, 90, 70),
	},
	-- Uzi: dark base + random image overlays (see Aurora.UziImages)
	Uzi = {
		Accent        = Color3.fromRGB(255, 60, 100),
		AccentSoft    = Color3.fromRGB(255, 120, 150),
		Background    = Color3.fromRGB(8, 6, 10),
		Sidebar       = Color3.fromRGB(12, 8, 14),
		Topbar        = Color3.fromRGB(10, 7, 12),
		Element       = Color3.fromRGB(20, 14, 22),
		ElementHover  = Color3.fromRGB(30, 20, 34),
		Stroke        = Color3.fromRGB(55, 35, 50),
		Text          = Color3.fromRGB(250, 240, 245),
		SubText       = Color3.fromRGB(170, 140, 155),
		Success       = Color3.fromRGB(120, 220, 160),
		Danger        = Color3.fromRGB(255, 80, 100),
		UseUziImages  = true,
	},
	-- Halloween: muted orange (accent #de7e23), seasonal decor in Topbar corners
	Halloween = {
		Accent        = Color3.fromRGB(222, 126, 35),
		AccentSoft    = Color3.fromRGB(240, 178, 105),
		Background    = Color3.fromRGB(58, 38, 21),
		Sidebar       = Color3.fromRGB(69, 45, 25),
		Topbar        = Color3.fromRGB(64, 42, 23),
		Element       = Color3.fromRGB(86, 57, 31),
		ElementHover  = Color3.fromRGB(104, 70, 38),
		Stroke        = Color3.fromRGB(152, 108, 62),
		Text          = Color3.fromRGB(255, 246, 232),
		SubText       = Color3.fromRGB(222, 182, 142),
		Success       = Color3.fromRGB(160, 210, 130),
		Danger        = Color3.fromRGB(215, 85, 60),
		Seasonal      = "Halloween",
	},
	-- Christmas: soft greyish-white festive (easy on the eyes), seasonal decor + snowfall
	Christmas = {
		Accent        = Color3.fromRGB(198, 58, 68),
		AccentSoft    = Color3.fromRGB(228, 130, 138),
		Background    = Color3.fromRGB(206, 209, 218),
		Sidebar       = Color3.fromRGB(196, 200, 211),
		Topbar        = Color3.fromRGB(199, 203, 214),
		Element       = Color3.fromRGB(226, 229, 237),
		ElementHover  = Color3.fromRGB(216, 220, 230),
		Stroke        = Color3.fromRGB(172, 178, 194),
		Text          = Color3.fromRGB(58, 63, 78),
		SubText       = Color3.fromRGB(118, 124, 142),
		Success       = Color3.fromRGB(52, 160, 105),
		Danger        = Color3.fromRGB(198, 58, 68),
		Seasonal      = "Christmas",
		UseChristmasColors = true,
	},
}

-- Texture / Image asset IDs for theme "Uzi" (NOT catalog page IDs — those don't load in ImageLabel)
-- Proven IsLoaded=true via UziTex test
Aurora.UziImages = {
	"rbxassetid://9457982945",
	"rbxassetid://13735904025",
	"rbxassetid://12704861777",
	"rbxassetid://7951057995",
	"rbxassetid://12645935805",
	"rbxassetid://13735942612",
	"rbxassetid://12711037723",
	"rbxassetid://13735938253",
	"rbxassetid://15637228043",
}

-- Seasonal decor asset IDs (ImageLabel-ready strings)
-- NOTE: Halloween IDs are Decals (AssetTypeId 13), which do NOT load via
-- rbxassetid:// in an ImageLabel, so they use rbxthumb render URLs instead.
-- If you ever get the raw Image IDs, swap them to rbxassetid:// form.
Aurora.SeasonalAssets = {
	Halloween = {
		Pumpkin = "rbxthumb://type=Asset&id=4019390863&w=420&h=420", -- top-right of Topbar
		Bat     = "rbxthumb://type=Asset&id=4019358804&w=420&h=420", -- top-left of Topbar
	},
	Christmas = {
		Snowflake = "rbxassetid://137831469",   -- falling snow (60% transparent)
		Snowman   = "rbxassetid://11932370255", -- bottom-left corner, slightly transparent
		Tree      = "rbxassetid://10777958360",  -- bottom-right corner, 80% transparent
	},
}
Aurora.SnowflakeTransparency = 0.6
Aurora.SnowmanTransparency = 0.25
Aurora.TreeTransparency = 0.8

-- Opt-out: set true globally or per-window (config.DisableSeasonal) to stop auto seasonal
Aurora.DisableSeasonal = false

function Aurora:GetSeasonalTheme()
	local ok, d = pcall(function() return os.date("*t") end)
	if not ok or type(d) ~= "table" then return nil end
	if d.month == 12 and d.day >= 1 then
		return "Christmas"
	end
	if d.month == 10 then
		return "Halloween"
	end
	return nil
end

Aurora.Theme = table.clone(Aurora.Themes.Aurora)
Aurora.ThemeName = "Aurora"

----------------------------------------------------------------------
-- ICON PACK (lucide uploads) - pass any rbxassetid:// yourself to override
----------------------------------------------------------------------
Aurora.Icons = {
	["home"]      = "rbxassetid://10723407389",
	["star"]      = "rbxassetid://10734949856",
	["settings"]  = "rbxassetid://10734950309",
	["user"]      = "rbxassetid://10747373176",
	["sword"]     = "rbxassetid://10747384394",
	["eye"]       = "rbxassetid://10723346959",
	["bolt"]      = "rbxassetid://10723345540",
	["globe"]     = "rbxassetid://10723405373",
	["code"]      = "rbxassetid://10723380675",
	["palette"]   = "rbxassetid://10734896206",
	["shield"]    = "rbxassetid://10747384394",
	["rocket"]    = "rbxassetid://10723415903",
	["minimize"]  = "rbxassetid://10734896206",
	["close"]     = "rbxassetid://10747384394",
	["chevron"]   = "rbxassetid://10709790948",
	["check"]     = "rbxassetid://10709790644",
	["info"]      = "rbxassetid://10723415903",
	-- Built-in Lucide asset ids used by hub tabs. Keeping them here means
	-- every tab resolves to a distinct image even when the Lucide pack fails
	-- to download (or the executor blocks the raw GitHub request).
	["hexagon"]     = "rbxassetid://127592089339199",
	["footprints"]  = "rbxassetid://139192589041315",
	["map-pin"]     = "rbxassetid://84279202219901",
	["timer"]       = "rbxassetid://85473888890506",
	["bot"]         = "rbxassetid://80451686744860",
	["package"]     = "rbxassetid://97261141732706",
	["target"]      = "rbxassetid://87563802520297",
	["chart-column"] = "rbxassetid://97915995538580",
	["bar-chart-3"] = "rbxassetid://97915995538580",
	["paintbrush"]  = "rbxassetid://125572663700289",
	["signpost"]    = "rbxassetid://106584743791433",
	["activity"]    = "rbxassetid://94212016861936",
	["crown"]       = "rbxassetid://127843403295538",
	["link"]        = "rbxassetid://131607023382430",
	["folder"]      = "rbxassetid://80846616596607",
	["map"]         = "rbxassetid://95107167260947",
	["backpack"]    = "rbxassetid://140420225386018",
}

----------------------------------------------------------------------
-- UTILITIES
----------------------------------------------------------------------
local ThemeBindings = {}   -- { Object, Property, Token, Modifier }
-- Uzi overlays: never destroyed on theme switch — only transparency toggled
-- entry = { Image = ImageLabel, Base = number (0..1 visible transparency when Uzi on) }
local UziDecorList = {}
local ActiveKeybindCancel = nil

local function New(class, props, children)
	local inst = Instance.new(class)
	for prop, value in pairs(props or {}) do
		if prop ~= "Parent" and prop ~= "Theme" then
			inst[prop] = value
		end
	end
	for _, child in ipairs(children or {}) do
		child.Parent = inst
	end
	if props and props.Theme then
		for property, token in pairs(props.Theme) do
			table.insert(ThemeBindings, { Object = inst, Property = property, Token = token })
			inst[property] = Aurora.Theme[token]
		end
	end
	if props and props.Parent then
		inst.Parent = props.Parent
	end
	return inst
end

local function Bind(object, property, token)
	table.insert(ThemeBindings, { Object = object, Property = property, Token = token })
	object[property] = Aurora.Theme[token]
	return object
end

-- Every signal connection the library makes is tracked here so :Unload()
-- can drop them all instead of leaving dead listeners running forever.
local function Connect(signal, callback)
	local connection = signal:Connect(callback)
	table.insert(Aurora.Connections, connection)
	return connection
end

local function DisconnectAll(list)
	for _, connection in ipairs(list or {}) do
		pcall(function() connection:Disconnect() end)
	end
	table.clear(list or {})
end

local function Tween(object, duration, props, style, direction)
	local info = TweenInfo.new(
		duration or 0.22,
		style or Enum.EasingStyle.Quint,
		direction or Enum.EasingDirection.Out
	)
	local tween = TweenService:Create(object, info, props)
	tween:Play()
	return tween
end

local function Corner(radius, parent)
	return New("UICorner", { CornerRadius = UDim.new(0, radius or 8), Parent = parent })
end

local function Stroke(parent, token, thickness, transparency)
	local stroke = New("UIStroke", {
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = parent,
	})
	Bind(stroke, "Color", token or "Stroke")
	return stroke
end

local function Padding(parent, top, bottom, left, right)
	return New("UIPadding", {
		PaddingTop    = UDim.new(0, top or 0),
		PaddingBottom = UDim.new(0, bottom or top or 0),
		PaddingLeft   = UDim.new(0, left or top or 0),
		PaddingRight  = UDim.new(0, right or left or top or 0),
		Parent = parent,
	})
end

local function List(parent, padding, direction)
	return New("UIListLayout", {
		Padding = UDim.new(0, padding or 6),
		FillDirection = direction or Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = parent,
	})
end

local function RandomUziImage()
	local list = Aurora.UziImages
	if not list or #list == 0 then return nil end
	return list[math.random(1, #list)]
end

-- Defaults (can change via SetUziTransparency / SetUITransparency)
Aurora.UziOverlayTransparency = 0.8 -- tabs / elements / page (80% transparent)
Aurora.UziWindowTransparency = 0.5 -- main window root art (50% transparent)
Aurora.UITransparency = 0 -- extra fade on main BackgroundTransparency (0 = opaque colors)

local function ShouldUseUziImages()
	return Aurora.Theme and Aurora.Theme.UseUziImages == true
end

local function PruneUziDecor()
	for i = #UziDecorList, 1, -1 do
		local entry = UziDecorList[i]
		local img = entry and entry.Image
		if not img or not img.Parent then
			table.remove(UziDecorList, i)
		end
	end
end

-- Hide without Destroy so switching back to Uzi can restore
local function HideUziDecor()
	PruneUziDecor()
	for _, entry in ipairs(UziDecorList) do
		local img = entry.Image
		if img then
			img.ImageTransparency = 1
			if entry.HideFully then
				img.Visible = false
			end
		end
	end
end

local function ShowUziDecor()
	PruneUziDecor()
	local on = ShouldUseUziImages()
	for _, entry in ipairs(UziDecorList) do
		local img = entry.Image
		if img then
			-- ensure an image is assigned (first enable or empty page bg)
			if (not img.Image or img.Image == "") and on then
				local id = RandomUziImage()
				if id then img.Image = id end
			end
			if on then
				-- Page backgrounds (HideFully) are owned by a tab and must stay
				-- hidden until RefreshWindowPageBg() selects the active one.
				img.Visible = not entry.HideFully
				img.ImageTransparency = entry.Base ~= nil and entry.Base or Aurora.UziOverlayTransparency
			else
				img.ImageTransparency = 1
				if entry.HideFully then
					img.Visible = false
				end
			end
		end
	end
end

-- Uzi page art: only the CURRENT tab's background image may be visible.
-- ShowUziDecor() intentionally leaves HideFully entries hidden, so this is
-- the single place that decides which tab background is shown after theme
-- switches, transparency updates and tab selection.
local function RefreshWindowPageBg(window)
	if not window then return end
	local active = window.CurrentTab
	local uziOn = ShouldUseUziImages()
	for _, tab in ipairs(window.Tabs or {}) do
		local bg = tab.PageBg
		if bg then
			local show = uziOn and tab == active and not tab.Hidden and bg.Image ~= "" and bg.Parent ~= nil
			bg.Visible = show
			if show then
				bg.ImageTransparency = Aurora.UziOverlayTransparency
			end
		end
	end
end

local function TrackUzi(img, baseTransparency, hideFully)
	if not img then return img end
	table.insert(UziDecorList, {
		Image = img,
		Base = baseTransparency ~= nil and baseTransparency or Aurora.UziOverlayTransparency,
		HideFully = hideFully == true,
	})
	return img
end

-- Image behind UI. trackAsUzi=true → toggled with theme (transparency), not destroyed
local function DecorImage(parent, imageId, transparency, z, trackAsUzi)
	if not parent then return nil end
	if imageId and typeof(imageId) == "number" then
		imageId = "rbxassetid://" .. tostring(imageId)
	end
	-- reuse existing AuroraDecor on parent when possible
	local img
	for _, child in ipairs(parent:GetChildren()) do
		if child.Name == "AuroraDecor" and child:IsA("ImageLabel") then
			img = child
			break
		end
	end
	if not img then
		img = New("ImageLabel", {
			Name = "AuroraDecor",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.fromScale(0, 0),
			Image = imageId or "",
			ScaleType = Enum.ScaleType.Crop,
			ImageTransparency = 1,
			ZIndex = z or 0,
			Parent = parent,
		})
	else
		if imageId then img.Image = imageId end
		img.ZIndex = z or img.ZIndex
	end

	local base = transparency
	if base == nil then
		base = Aurora.UziOverlayTransparency
	end

	if trackAsUzi then
		-- avoid double-track
		local found = false
		for _, entry in ipairs(UziDecorList) do
			if entry.Image == img then
				entry.Base = base
				found = true
				break
			end
		end
		if not found then
			TrackUzi(img, base, false)
		end
		if ShouldUseUziImages() then
			if (not img.Image or img.Image == "") and imageId then
				img.Image = imageId
			elseif not img.Image or img.Image == "" then
				local id = RandomUziImage()
				if id then img.Image = id end
			end
			img.Visible = true
			img.ImageTransparency = base
		else
			img.ImageTransparency = 1
		end
	else
		if imageId then
			img.Image = imageId
			img.ImageTransparency = base
			img.Visible = true
		end
	end
	return img
end

-- Apply optional Color / Image / ImageTransparency from element config
local function StyleFrame(frame, style)
	if not frame or not style then return end
	if style.Color then
		frame.BackgroundColor3 = style.Color
	end
	if style.BackgroundTransparency ~= nil then
		frame.BackgroundTransparency = style.BackgroundTransparency
	end
	local image = style.Image or style.BackgroundImage
	if image then
		DecorImage(frame, image, style.ImageTransparency or 0.45, 0, false)
	elseif style.Uzi or (ShouldUseUziImages() and style.Uzi ~= false) then
		local id = RandomUziImage()
		DecorImage(frame, id, style.ImageTransparency or Aurora.UziOverlayTransparency, 0, true)
	end
end

function Aurora:SetUziImages(list)
	if type(list) ~= "table" then return end
	local out = {}
	for _, id in ipairs(list) do
		if typeof(id) == "number" then
			table.insert(out, "rbxassetid://" .. tostring(id))
		elseif type(id) == "string" then
			table.insert(out, id)
		end
	end
	if #out > 0 then
		Aurora.UziImages = out
	end
end

-- overlayT: tabs/elements/pages (default 0.8). windowT: main window art (default 0.5)
function Aurora:SetUziTransparency(overlayT, windowT)
	if typeof(overlayT) == "number" then
		Aurora.UziOverlayTransparency = math.clamp(overlayT, 0, 1)
	end
	if typeof(windowT) == "number" then
		Aurora.UziWindowTransparency = math.clamp(windowT, 0, 1)
	end
	for _, entry in ipairs(UziDecorList) do
		if entry.Kind == "window" then
			entry.Base = Aurora.UziWindowTransparency
		elseif not entry.FixedBase then
			entry.Base = Aurora.UziOverlayTransparency
		end
	end
	if ShouldUseUziImages() then
		ShowUziDecor()
	end
	for _, window in ipairs(Aurora.Windows) do
		RefreshWindowPageBg(window)
	end
end

local function UITrans(base)
	return math.clamp((base or 0) + (Aurora.UITransparency or 0), 0, 0.95)
end

local function ApplyWindowUITransparency(window)
	if not window then return end
	local t = Aurora.UITransparency or 0
	for _, part in ipairs(window.UIParts or {}) do
		local frame = part.Frame
		if frame and frame.Parent then
			frame.BackgroundTransparency = math.clamp((part.Base or 0) + t, 0, 0.95)
		end
	end
	-- tab buttons: selected follows UI transparency, unselected stay fully clear
	for _, tab in ipairs(window.Tabs or {}) do
		local btn = tab.TabButton
		if btn and btn.Parent then
			if window.CurrentTab == tab then
				btn.BackgroundTransparency = math.clamp(t, 0, 0.85)
			else
				btn.BackgroundTransparency = 1
			end
		end
	end
end

local function RegisterUIPart(window, frame, base)
	if not window or not frame then return end
	window.UIParts = window.UIParts or {}
	-- update existing registration if same frame
	for _, part in ipairs(window.UIParts) do
		if part.Frame == frame then
			part.Base = base or 0
			frame.BackgroundTransparency = UITrans(part.Base)
			return
		end
	end
	table.insert(window.UIParts, { Frame = frame, Base = base or 0 })
	frame.BackgroundTransparency = UITrans(base or 0)
end

function Aurora:SetUITransparency(t)
	if typeof(t) ~= "number" then return end
	Aurora.UITransparency = math.clamp(t, 0, 0.85)
	for _, window in ipairs(Aurora.Windows) do
		ApplyWindowUITransparency(window)
		RefreshWindowPageBg(window)
	end
end

-- Lucide pack (Footagesus/Icons) — optional, loaded once
local LucidePack = nil
local LucideTried = false

local function EnsureLucide()
	if LucideTried then return LucidePack end
	LucideTried = true
	local ok, pack = pcall(function()
		local src = game:HttpGet("https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/lucide/dist/Icons.lua")
		return loadstring(src)()
	end)
	if ok and type(pack) == "table" then
		LucidePack = pack
	end
	return LucidePack
end

-- Returns: imageUrl, imageRectSize?, imageRectOffset?
local function ResolveIcon(id)
	if not id then return nil end
	if typeof(id) == "number" then
		return "rbxassetid://" .. tostring(id)
	end
	if typeof(id) == "string" then
		if string.match(id, "^rbxassetid://") or string.match(id, "^http") then
			return id
		end
		if string.match(id, "^%d+$") then
			return "rbxassetid://" .. id
		end
		local lower = string.lower(id)
		if Aurora.Icons[lower] then
			return Aurora.Icons[lower]
		end
		-- lucide:name or plain name from lucide pack
		local name = lower
		local pure = string.match(lower, "^lucide[%-:](.+)$")
		if pure then name = pure end
		local pack = EnsureLucide()
		if pack then
			local icons = pack.Icons or pack
			local entry = icons[name] or icons[id]
			if type(entry) == "string" then
				return entry
			end
			if type(entry) == "table" then
				local image = entry.Image or entry.image
				if type(image) == "number" then
					image = "rbxassetid://" .. tostring(image)
				end
				if pack.Spritesheets and image and pack.Spritesheets[tostring(image)] then
					image = pack.Spritesheets[tostring(image)] or image
				end
				-- Footagesus style: Image is spritesheet key index
				if entry.Image and pack.Spritesheets then
					local sheet = pack.Spritesheets[tostring(entry.Image)]
					if sheet then image = sheet end
				end
				local rectSize = entry.ImageRectSize or entry.imageRectSize
				local rectPos = entry.ImageRectPosition or entry.ImageRectOffset or entry.imageRectOffset
				return image, rectSize, rectPos
			end
		end
		return id
	end
	return nil
end

local function Icon(id)
	local image = ResolveIcon(id)
	return image
end

local function ApplyIcon(imageLabel, id)
	if not imageLabel or not id then return end
	local image, rectSize, rectPos = ResolveIcon(id)
	if image then
		imageLabel.Image = image
	end
	if typeof(rectSize) == "Vector2" then
		imageLabel.ImageRectSize = rectSize
	end
	if typeof(rectPos) == "Vector2" then
		imageLabel.ImageRectOffset = rectPos
	end
end

Aurora.ApplyIcon = ApplyIcon
Aurora.ResolveIcon = ResolveIcon
Aurora.EnsureLucide = EnsureLucide

local function Ripple(button)
	button.ClipsDescendants = true
	button.MouseButton1Down:Connect(function(x, y)
		local circle = New("Frame", {
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 0.86,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(x - button.AbsolutePosition.X, y - button.AbsolutePosition.Y),
			Size = UDim2.fromOffset(0, 0),
			ZIndex = 12,
			Parent = button,
		})
		Corner(999, circle)
		local target = math.max(button.AbsoluteSize.X, button.AbsoluteSize.Y) * 2
		Tween(circle, 0.5, { Size = UDim2.fromOffset(target, target), BackgroundTransparency = 1 })
		task.delay(0.5, function() circle:Destroy() end)
	end)
end

-- MouseButton1Click AND Activated both fire on a single mouse click, which
-- double-runs callbacks (double notifications, double tab selects). Connect
-- the SAME wrapped handler to both signals and the second fire is ignored.
local function SingleFire(fn, windowMs)
	local last = 0
	windowMs = windowMs or 0.3
	return function(...)
		local now = tick()
		if now - last < windowMs then return end
		last = now
		return fn(...)
	end
end

local function Hoverable(object, base, hover)
	object.MouseEnter:Connect(function()
		Tween(object, 0.16, { BackgroundColor3 = Aurora.Theme[hover] })
	end)
	object.MouseLeave:Connect(function()
		Tween(object, 0.16, { BackgroundColor3 = Aurora.Theme[base] })
	end)
end

-- Dragging is driven by a single shared InputChanged listener instead of one
-- per draggable object, and writes Position directly (no tween) so it tracks
-- the cursor 1:1 with zero allocation per frame.
local ActiveDrag = nil

Connect(UserInputService.InputChanged, function(input)
	local drag = ActiveDrag
	if not drag then return end
	if input.UserInputType ~= Enum.UserInputType.MouseMovement
		and input.UserInputType ~= Enum.UserInputType.Touch then return end

	local delta = input.Position - drag.Start
	drag.Frame.Position = UDim2.new(
		drag.Origin.X.Scale, drag.Origin.X.Offset + delta.X,
		drag.Origin.Y.Scale, drag.Origin.Y.Offset + delta.Y
	)
	drag.Moved = drag.Moved or (delta.Magnitude > 3)
end)

Connect(UserInputService.InputEnded, function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		ActiveDrag = nil
	end
end)

local function Draggable(frame, handle)
	handle = handle or frame
	local state = {}

	Connect(handle.InputBegan, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			ActiveDrag = {
				Frame  = frame,
				Start  = input.Position,
				Origin = frame.Position,
				Moved  = false,
			}
			state.Drag = ActiveDrag
		end
	end)

	-- lets callers ask "was this a click or a drag?"
	return function()
		return state.Drag ~= nil and state.Drag.Moved or false
	end
end

local function Protect(gui)
	if syn and syn.protect_gui then
		syn.protect_gui(gui)
		gui.Parent = CoreGui
	elseif gethui then
		gui.Parent = gethui()
	elseif CoreGui:FindFirstChild("RobloxGui") then
		gui.Parent = CoreGui
	else
		gui.Parent = (LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")) or CoreGui
	end
	return gui
end

----------------------------------------------------------------------
-- SEASONAL DECOR (Halloween / Christmas overlays per window)
----------------------------------------------------------------------
local function ClearSeasonalDecor(window)
	if not window then return end
	window.SnowLoop = nil
	if window.SeasonalConns then
		for _, conn in ipairs(window.SeasonalConns) do
			pcall(function() conn:Disconnect() end)
		end
		table.clear(window.SeasonalConns)
	end
	if window.TitleLabel and window.TitleLabel.Parent then
		local left = (window.TitleIcon and window.TitleIcon.Parent) and 48 or 16
		window.TitleLabel.Position = UDim2.fromOffset(left, 6)
		window.TitleLabel.Size = UDim2.new(1, -(left + 118), 0, 16)
	end
	if window.SubLabel and window.SubLabel.Parent then
		local left = (window.TitleIcon and window.TitleIcon.Parent) and 48 or 16
		window.SubLabel.Position = UDim2.fromOffset(left, 24)
		window.SubLabel.Size = UDim2.new(1, -(left + 118), 0, 14)
	end
	window.HalloweenDecor = nil
	if not window.SeasonalDecor then return end
	for _, obj in ipairs(window.SeasonalDecor) do
		pcall(function() obj:Destroy() end)
	end
	table.clear(window.SeasonalDecor)
	window.SnowLoop = nil
end

local function StartSnowfall(window, holder, count, flakeImage)
	if not window or not holder or not holder.Parent then return end
	window.SnowLoop = true
	task.spawn(function()
		local flakes = {}
		for _ = 1, (count or 14) do
			if not window.SnowLoop or window.Destroyed then break end
			if not holder.Parent then break end
			local size = math.random(6, 12)
			local flake = New("ImageLabel", {
				Image = flakeImage,
				BackgroundTransparency = 1,
				ImageTransparency = Aurora.SnowflakeTransparency or 0.6,
				ImageColor3 = Color3.fromRGB(170, 195, 230),
				Size = UDim2.fromOffset(size, size),
				Position = UDim2.new(math.random(), 0, 0, -20),
				ZIndex = 50,
				Parent = holder,
			})
			table.insert(window.SeasonalDecor, flake)
			table.insert(flakes, flake)
		end
		while window.SnowLoop and not window.Destroyed and holder.Parent do
			for _, flake in ipairs(flakes) do
				if flake.Parent then
					local pos = flake.Position
					local speed = math.random(40, 90) / 1000
					local sway = math.sin(tick() * 2 + flake.AbsolutePosition.X / 40) * 0.0015
					local nx = math.clamp(pos.X.Scale + sway, 0, 1)
					local ny = pos.Y.Scale + speed * 0.06
					if ny >= 1 then ny = 0; nx = math.random() end
					flake.Position = UDim2.new(nx, 0, ny, 0)
					flake.Rotation = (flake.Rotation + 1) % 360
				end
			end
			task.wait(0.03)
		end
	end)
end

local function SyncCornerDecor(window)
	-- Keeps corner decor glued to the window corners. They live in the ScreenGui
	-- (not inside the window) so they can hang half outside instead of being clipped.
	local main = window.Main
	local hw = window.HalloweenDecor
	if not main or not hw then return end
	local vis = main.Visible and main.Parent ~= nil
	hw.Pumpkin.Visible = vis
	hw.Bat.Visible = vis
	if not vis then return end
	local ax, px = main.Position.X.Scale, main.Position.X.Offset
	local ay, py = main.Position.Y.Scale, main.Position.Y.Offset
	local w, h = main.AbsoluteSize.X, main.AbsoluteSize.Y
	hw.Pumpkin.Position = UDim2.new(ax, px + w / 2, ay, py - h / 2)
	hw.Bat.Position = UDim2.new(ax, px - w / 2, ay, py - h / 2)
end

local function EnsureSeasonalDecor(window, topbar, contentPanel)
	ClearSeasonalDecor(window)
	window.SeasonalDecor = window.SeasonalDecor or {}
	window.SeasonalConns = window.SeasonalConns or {}
	local seasonal = Aurora.Theme and Aurora.Theme.Seasonal
	if seasonal == "Halloween" then
		-- centered ON the outer top corners (half in, half out), above everything.
		-- ImageLabels don't take input, so clicks pass through underneath.
		local screen = window.ScreenGui
		local pumpkin = New("ImageLabel", {
			Name = "HalloweenPumpkin",
			Image = Aurora.SeasonalAssets.Halloween.Pumpkin,
			BackgroundTransparency = 1,
			Active = false,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(64, 64),
			ZIndex = 100,
			Parent = screen,
		})
		local bat = New("ImageLabel", {
			Name = "HalloweenBat",
			Image = Aurora.SeasonalAssets.Halloween.Bat,
			BackgroundTransparency = 1,
			ImageColor3 = Color3.fromRGB(255, 255, 255),
			Active = false,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(-64, 64),
			ZIndex = 100,
			Parent = screen,
		})
		table.insert(window.SeasonalDecor, pumpkin)
		table.insert(window.SeasonalDecor, bat)
		window.HalloweenDecor = { Pumpkin = pumpkin, Bat = bat }
		-- follow drag / open animation / minimize
		local main = window.Main
		for _, prop in ipairs({ "Position", "AbsoluteSize", "Visible" }) do
			table.insert(window.SeasonalConns, main:GetPropertyChangedSignal(prop):Connect(function()
				SyncCornerDecor(window)
			end))
		end
		SyncCornerDecor(window)
	elseif seasonal == "Christmas" then
		local snowman = New("ImageLabel", {
			Name = "ChristmasSnowman",
			Image = Aurora.SeasonalAssets.Christmas.Snowman,
			BackgroundTransparency = 1,
			ImageTransparency = Aurora.SnowmanTransparency or 0.25,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 8, 1, -8),
			Size = UDim2.fromOffset(72, 72),
			ZIndex = 20,
			Parent = contentPanel,
		})
		local tree = New("ImageLabel", {
			Name = "ChristmasTree",
			Image = Aurora.SeasonalAssets.Christmas.Tree,
			BackgroundTransparency = 1,
			ImageTransparency = Aurora.TreeTransparency or 0.8,
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -8, 1, -8),
			Size = UDim2.fromOffset(72, 72),
			ZIndex = 20,
			Parent = contentPanel,
		})
		table.insert(window.SeasonalDecor, snowman)
		table.insert(window.SeasonalDecor, tree)
		StartSnowfall(window, contentPanel, 14, Aurora.SeasonalAssets.Christmas.Snowflake)
	end
end

local function RefreshSeasonalDecor()
	for _, window in ipairs(Aurora.Windows) do
		if not window.Destroyed and window.Topbar and window.ContentPanel then
			EnsureSeasonalDecor(window, window.Topbar, window.ContentPanel)
		end
	end
end

----------------------------------------------------------------------
-- CHRISTMAS FESTIVE ACCENTS (red/green/blue, randomized per element)
----------------------------------------------------------------------
Aurora.ChristmasAccents = {
	Color3.fromRGB(198, 58, 68),  -- festive red
	Color3.fromRGB(45, 160, 90),  -- festive green
	Color3.fromRGB(70, 130, 220), -- festive blue
}
Aurora.FestiveParts = {} -- { Object, Property } re-rolled while Christmas is active

local function FestivePick()
	local list = Aurora.ChristmasAccents
	return list[math.random(1, #list)]
end

-- live reads (toggles, dropdowns, tab icons): captured pick while Christmas,
-- real theme Accent otherwise — stale-safe across theme switches
local function FestiveNow(pick)
	if Aurora.Theme and Aurora.Theme.UseChristmasColors then return pick end
	return Aurora.Theme.Accent
end

-- static accent spots (paragraph bars, tab indicators, slider fills):
-- random festive while Christmas, normal Accent binding otherwise
local function FestiveStatic(object, property)
	if Aurora.Theme and Aurora.Theme.UseChristmasColors then
		object[property] = FestivePick()
	else
		Bind(object, property, "Accent")
	end
	table.insert(Aurora.FestiveParts, { Object = object, Property = property })
end

local function RefreshFestive()
	local christmas = Aurora.Theme and Aurora.Theme.UseChristmasColors
	for i = #Aurora.FestiveParts, 1, -1 do
		local p = Aurora.FestiveParts[i]
		if not p.Object or not p.Object.Parent then
			table.remove(Aurora.FestiveParts, i)
		else
			local c
			if christmas then c = FestivePick() else c = Aurora.Theme.Accent end
			p.Object[p.Property] = c
			local grad = p.Object:FindFirstChildOfClass("UIGradient")
			if grad then
				grad.Color = ColorSequence.new(c, Aurora.Theme.AccentSoft)
			end
		end
	end
end

----------------------------------------------------------------------
-- THEME SWITCHING
----------------------------------------------------------------------
function Aurora:SetTheme(name)
	local theme = typeof(name) == "table" and name or Aurora.Themes[name]
	if not theme then return end
	Aurora.ThemeName = typeof(name) == "string" and name or "Custom"
	-- reset flags that only some themes define
	Aurora.Theme.UseUziImages = false
	Aurora.Theme.Seasonal = nil
	for token, value in pairs(theme) do
		Aurora.Theme[token] = value
	end
	if theme.UseUziImages == true then
		Aurora.Theme.UseUziImages = true
		ShowUziDecor() -- restore textures via transparency (no recreate)
	else
		HideUziDecor() -- keep ImageLabels, fully transparent
	end
	for _, window in ipairs(Aurora.Windows) do
		RefreshWindowPageBg(window)
	end

	-- walk backwards so destroyed instances can be pruned in the same pass
	for index = #ThemeBindings, 1, -1 do
		local binding = ThemeBindings[index]
		local object = binding.Object
		if not object or not object.Parent then
			table.remove(ThemeBindings, index)
		else
			local color = Aurora.Theme[binding.Token]
			if color and typeof(color) == "Color3" then
				Tween(object, 0.25, { [binding.Property] = color })
			end
		end
	end

	-- keep panel / tab transparencies after palette change
	for _, window in ipairs(Aurora.Windows) do
		ApplyWindowUITransparency(window)
	end
	RefreshFestive()
	RefreshSeasonalDecor()
end

function Aurora:SetAccent(color)
	Aurora.Theme.Accent = color
	Aurora.Theme.AccentSoft = color:Lerp(Color3.fromRGB(255, 255, 255), 0.25)
	for index = #ThemeBindings, 1, -1 do
		local binding = ThemeBindings[index]
		if binding.Token == "Accent" or binding.Token == "AccentSoft" then
			if binding.Object and binding.Object.Parent then
				Tween(binding.Object, 0.25, { [binding.Property] = Aurora.Theme[binding.Token] })
			else
				table.remove(ThemeBindings, index)
			end
		end
	end
end

----------------------------------------------------------------------
-- NOTIFICATIONS
----------------------------------------------------------------------
local NotifyHolder

local function EnsureNotifyHolder()
	if NotifyHolder and NotifyHolder.Parent then return NotifyHolder end
	local gui = Protect(New("ScreenGui", {
		Name = "AuroraNotifications",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 9999,
	}))
	NotifyHolder = New("Frame", {
		Name = "Holder",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -18, 0, 18),
		Size = UDim2.fromOffset(300, 600),
		Parent = gui,
	})
	List(NotifyHolder, 10)
	return NotifyHolder
end

function Aurora:Notify(config)
	config = config or {}
	local holder = EnsureNotifyHolder()

	local card = New("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 0,
		Position = UDim2.new(1, 0, 0, 0),
		Theme = { BackgroundColor3 = "Sidebar" },
		Parent = holder,
	})
	Corner(12, card)
	Stroke(card, "Stroke", 1, 0.35)
	Padding(card, 12, 12, 14, 14)
	List(card, 4)

	local header = New("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 18),
		Parent = card,
	})

	if config.Icon then
		New("ImageLabel", {
			Image = Icon(config.Icon),
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(16, 16),
			Position = UDim2.fromOffset(0, 1),
			Theme = { ImageColor3 = "Accent" },
			Parent = header,
		})
	end

	New("TextLabel", {
		Text = config.Title or "Notification",
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(config.Icon and 24 or 0, 0),
		Size = UDim2.new(1, config.Icon and -24 or 0, 1, 0),
		Theme = { TextColor3 = "Text" },
		Parent = header,
	})

	if config.Content then
		New("TextLabel", {
			Text = config.Content,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Theme = { TextColor3 = "SubText" },
			Parent = card,
		})
	end

	local bar = New("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BackgroundTransparency = 0,
		Theme = { BackgroundColor3 = "Accent" },
		Parent = card,
	})
	Corner(2, bar)

	card.Position = UDim2.new(1, 340, 0, 0)
	Tween(card, 0.35, { Position = UDim2.new(0, 0, 0, 0) })

	local duration = config.Duration or 4
	Tween(bar, duration, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
	task.delay(duration, function()
		Tween(card, 0.3, { Position = UDim2.new(1, 340, 0, 0) })
		task.delay(0.32, function() card:Destroy() end)
	end)

	return card
end

----------------------------------------------------------------------
-- WINDOW
----------------------------------------------------------------------
function Aurora:CreateWindow(config)
	config = config or {}

	local window = {
		Tabs         = {},
		UIParts      = {}, -- panels that follow Aurora.UITransparency
		Minimized    = false,
		Destroyed    = false,
		CurrentTab   = nil,
		Title        = config.Title or "Aurora UI",
		SubTitle     = config.SubTitle or config.Subtitle or "v" .. Aurora.Version,
		Size         = config.Size or UDim2.fromOffset(680, 460),
		ToggleKey    = config.ToggleKey or config.MinimizeKey or Enum.KeyCode.RightShift,
		MinimizeIcon = Icon(config.MinimizeIcon or "rbxassetid://10734896206"),
	}

	if config.Theme then
		Aurora:SetTheme(config.Theme)
	elseif not config.DisableSeasonal and not Aurora.DisableSeasonal then
		local seasonal = Aurora:GetSeasonalTheme()
		if seasonal then Aurora:SetTheme(seasonal) end
	end
	if config.Accent then Aurora:SetAccent(config.Accent) end

	--// Root
	local screen = Protect(New("ScreenGui", {
		Name = config.Name or "AuroraUI",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 999,
	}))
	window.ScreenGui = screen

	--// Main frame
	local main = New("Frame", {
		Name = "Main",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = config.Position or UDim2.fromScale(0.5, 0.5),
		Size = window.Size,
		ClipsDescendants = true,
		Theme = { BackgroundColor3 = "Background" },
		Parent = screen,
	})
	Corner(14, main)
	Stroke(main, "Stroke", 1, 0.2)
	window.Main = main
	main.ClipsDescendants = true
	RegisterUIPart(window, main, 0)

	-- Optional explicit background image only (full-size Uzi art removed per request)
	local windowArt
	if config.BackgroundImage then
		windowArt = DecorImage(main, config.BackgroundImage, config.BackgroundImageTransparency or 0.55, 0, false)
	end
	window.WindowArt = windowArt

	-- UIScale must live inside a GuiObject, not the ScreenGui
	local scaler = New("UIScale", { Scale = config.Scale or 1, Parent = main })
	window.Scaler = scaler

	-- subtle accent glaze at the top of the window
	New("Frame", {
		BackgroundTransparency = 0.94,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 120),
		ZIndex = 0,
		Theme = { BackgroundColor3 = "Accent" },
		Parent = main,
	}, {
		New("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(1, 1),
			}),
		}),
	})

	--// Top bar (follows UI transparency + Uzi)
	local topbar = New("Frame", {
		Name = "Topbar",
		Size = UDim2.new(1, 0, 0, 46),
		BackgroundTransparency = 0,
		ZIndex = 4,
		Theme = { BackgroundColor3 = "Topbar" },
		Parent = main,
	})
	Corner(14, topbar)
	RegisterUIPart(window, topbar, 0)
	do
		local id = RandomUziImage()
		DecorImage(topbar, id, Aurora.UziOverlayTransparency, 0, true)
	end
	local topbarFill = New("Frame", {   -- square off bottom corners
		Name = "TopbarFill",
		Size = UDim2.new(1, 0, 0, 14),
		Position = UDim2.new(0, 0, 1, -14),
		BorderSizePixel = 0,
		Theme = { BackgroundColor3 = "Topbar" },
		Parent = topbar,
	})
	RegisterUIPart(window, topbarFill, 0)
	New("Frame", {   -- divider
		Size = UDim2.new(1, 0, 0, 1),
		Position = UDim2.new(0, 0, 1, -1),
		BorderSizePixel = 0,
		BackgroundTransparency = 0.45,
		Theme = { BackgroundColor3 = "Stroke" },
		Parent = topbar,
	})
	Draggable(main, topbar)

	--// Title icon
	local titleIcon
	if config.Icon ~= false then
		local holder = New("Frame", {
			Size = UDim2.fromOffset(26, 26),
			Position = UDim2.fromOffset(13, 10),
			BackgroundTransparency = 0,
			Theme = { BackgroundColor3 = "Element" },
			Parent = topbar,
		})
		Corner(8, holder)
		Stroke(holder, "Stroke", 1, 0.4)
		RegisterUIPart(window, holder, 0)
		titleIcon = New("ImageLabel", {
			Image = Icon(config.Icon or "rbxassetid://10723407389"),
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(15, 15),
			Theme = { ImageColor3 = "Accent" },
			Parent = holder,
		})
		window.TitleIcon = titleIcon
	end

	local titleLeft = titleIcon and 48 or 16
	-- Reserve right side for close/minimize + Halloween pumpkin (2 * 34 + decor + padding)
	local titleRightPad = 118

	local titleLabel = New("TextLabel", {
		Text = window.Title,
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(titleLeft, 6),
		Size = UDim2.new(1, -(titleLeft + titleRightPad), 0, 16),
		Theme = { TextColor3 = "Text" },
		Parent = topbar,
	})
	window.TitleLabel = titleLabel

	local subLabel = New("TextLabel", {
		Text = window.SubTitle,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(titleLeft, 24),
		Size = UDim2.new(1, -(titleLeft + titleRightPad), 0, 14),
		Theme = { TextColor3 = "SubText" },
		Parent = topbar,
	})
	window.SubLabel = subLabel

	--// Window control buttons
	local function ControlButton(order, image, danger, callback)
		-- order 0 = rightmost (close). Keep full 28px inside the frame.
		local button = New("TextButton", {
			Text = "",
			AutoButtonColor = false,
			Active = true,
			ZIndex = 5,
			Size = UDim2.fromOffset(28, 28),
			Position = UDim2.new(1, -36 - (order * 34), 0, 9),
			BackgroundTransparency = 0,
			Theme = { BackgroundColor3 = "Element" },
			Parent = topbar,
		})
		Corner(8, button)
		Stroke(button, "Stroke", 1, 0.45)
		local icon = New("ImageLabel", {
			Image = image,
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(14, 14),
			ZIndex = 6,
			Theme = { ImageColor3 = "SubText" },
			Parent = button,
		})
		button.MouseEnter:Connect(function()
			Tween(button, 0.15, { BackgroundColor3 = danger and Aurora.Theme.Danger or Aurora.Theme.ElementHover })
			Tween(icon, 0.15, { ImageColor3 = danger and Color3.fromRGB(255, 255, 255) or Aurora.Theme.Text })
		end)
		button.MouseLeave:Connect(function()
			Tween(button, 0.15, { BackgroundColor3 = Aurora.Theme.Element })
			Tween(icon, 0.15, { ImageColor3 = Aurora.Theme.SubText })
		end)
		local fired = false
		local function fire()
			if fired then return end
			fired = true
			task.defer(function() fired = false end)
			callback()
		end
		button.MouseButton1Click:Connect(fire)
		button.Activated:Connect(fire)
		return button
	end

	local closeBtn = ControlButton(0, "rbxassetid://6031094678", true, function() window:Close() end)
	local minBtn = ControlButton(1, "rbxassetid://6031097226", false, function() window:Minimize() end)
	if closeBtn then RegisterUIPart(window, closeBtn, 0) end
	if minBtn then RegisterUIPart(window, minBtn, 0) end

	--// Sidebar (tab list rectangle — full Uzi + UI transparency)
	local sidebar = New("Frame", {
		Name = "Sidebar",
		Size = UDim2.new(0, config.SidebarWidth or 156, 1, -46),
		Position = UDim2.fromOffset(0, 46),
		BackgroundTransparency = 0,
		ClipsDescendants = true,
		ZIndex = 3,
		Theme = { BackgroundColor3 = "Sidebar" },
		Parent = main,
	})
	Corner(10, sidebar)
	window.Sidebar = sidebar
	RegisterUIPart(window, sidebar, 0)
	-- square off the top corners (butt joint under the flat topbar); bottom stays round
	local sidebarTopFill = New("Frame", {
		Name = "SidebarTopFill",
		Size = UDim2.new(1, 0, 0, 10),
		Position = UDim2.fromOffset(0, 0),
		BorderSizePixel = 0,
		ZIndex = 1,
		Theme = { BackgroundColor3 = "Sidebar" },
		Parent = sidebar,
	})
	RegisterUIPart(window, sidebarTopFill, 0)
	do
		local id = RandomUziImage()
		DecorImage(sidebar, id, Aurora.UziOverlayTransparency, 0, true)
	end
	New("Frame", {
		Size = UDim2.new(0, 1, 1, -12),
		Position = UDim2.new(1, -1, 0, 0),
		BorderSizePixel = 0,
		BackgroundTransparency = 0.45,
		ZIndex = 4,
		Theme = { BackgroundColor3 = "Stroke" },
		Parent = sidebar,
	})

	-- Tab list area (same panel chrome — slight tint so Uzi reads on the strip)
	local tabList = New("ScrollingFrame", {
		Name = "Tabs",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = true,
		ScrollingEnabled = true,
		Size = UDim2.new(1, 0, 1, -62),
		Position = UDim2.fromOffset(0, 8),
		ScrollBarThickness = 2,
		ScrollBarImageTransparency = 0.6,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 4,
		Parent = sidebar,
	})
	Bind(tabList, "ScrollBarImageColor3", "Stroke")
	Padding(tabList, 2, 8, 10, 10)
	List(tabList, 4)
	window.TabList = tabList

	--// Bottom-left user panel  (avatar + username + settings gear)
	local userPanel = New("Frame", {
		Name = "UserPanel",
		Size = UDim2.new(1, -16, 0, 46),
		Position = UDim2.new(0, 8, 1, -54),
		BackgroundTransparency = 0,
		ZIndex = 5,
		Theme = { BackgroundColor3 = "Element" },
		Parent = sidebar,
	})
	Corner(10, userPanel)
	Stroke(userPanel, "Stroke", 1, 0.5)
	window.UserPanel = userPanel
	RegisterUIPart(window, userPanel, 0)
	do
		local id = RandomUziImage()
		DecorImage(userPanel, id, Aurora.UziOverlayTransparency, 0, true)
	end

	local avatarHolder = New("Frame", {
		Size = UDim2.fromOffset(28, 28),
		Position = UDim2.fromOffset(8, 9),
		BackgroundTransparency = 0,
		Theme = { BackgroundColor3 = "Accent" },
		Parent = userPanel,
	})
	Corner(999, avatarHolder)

	local avatar = New("ImageLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Image = config.UserAvatar and Icon(config.UserAvatar) or "",
		Parent = avatarHolder,
	})
	Corner(999, avatar)

	if not config.UserAvatar and LocalPlayer then
		task.spawn(function()
			local ok, thumb = pcall(function()
				return Players:GetUserThumbnailAsync(
					LocalPlayer.UserId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size100x100
				)
			end)
			if ok and thumb then avatar.Image = thumb end
		end)
	end

	local userName = New("TextLabel", {
		Text = config.Username or (LocalPlayer and LocalPlayer.DisplayName) or "Guest",
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(44, 7),
		Size = UDim2.new(1, -78, 0, 14),
		Theme = { TextColor3 = "Text" },
		Parent = userPanel,
	})

	local userTag = New("TextLabel", {
		Text = config.UserTag or ("@" .. ((LocalPlayer and LocalPlayer.Name) or "player")),
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(44, 22),
		Size = UDim2.new(1, -78, 0, 13),
		Theme = { TextColor3 = "SubText" },
		Parent = userPanel,
	})

	local settingsButton = New("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Active = true,
		ZIndex = 4,
		Size = UDim2.fromOffset(26, 26),
		Position = UDim2.new(1, -32, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 0,
		Theme = { BackgroundColor3 = "ElementHover" },
		Parent = userPanel,
	})
	RegisterUIPart(window, settingsButton, 0)
	Corner(8, settingsButton)
	local gear = New("ImageLabel", {
		Image = Icon(config.SettingsIcon or "rbxassetid://10734950309"),
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(14, 14),
		Theme = { ImageColor3 = "SubText" },
		Parent = settingsButton,
	})
	settingsButton.MouseEnter:Connect(function()
		Tween(gear, 0.2, { ImageColor3 = Aurora.Theme.Accent, Rotation = 90 })
	end)
	settingsButton.MouseLeave:Connect(function()
		Tween(gear, 0.2, { ImageColor3 = Aurora.Theme.SubText, Rotation = 0 })
	end)

	--// Content container
	-- Content area panel (right of sidebar) — theme color + Uzi + UI transparency
	local contentPanel = New("Frame", {
		Name = "ContentPanel",
		BackgroundTransparency = 0,
		Position = UDim2.fromOffset((config.SidebarWidth or 156), 46),
		Size = UDim2.new(1, -(config.SidebarWidth or 156), 1, -46),
		ClipsDescendants = true,
		Theme = { BackgroundColor3 = "Background" },
		Parent = main,
	})
	window.ContentPanel = contentPanel
	RegisterUIPart(window, contentPanel, 0)
	Corner(10, contentPanel)
	-- square off the top corners (butt joint under the flat topbar); bottom stays round
	local contentTopFill = New("Frame", {
		Name = "TopSquare",
		Size = UDim2.new(1, 0, 0, 10),
		Position = UDim2.fromOffset(0, 0),
		BorderSizePixel = 0,
		ZIndex = 1,
		Theme = { BackgroundColor3 = "Background" },
		Parent = contentPanel,
	})
	RegisterUIPart(window, contentTopFill, 0)
	window.Topbar = topbar
	EnsureSeasonalDecor(window, topbar, contentPanel)
	do
		local id = RandomUziImage()
		DecorImage(contentPanel, id, Aurora.UziOverlayTransparency, 0, true)
	end

	local container = New("Frame", {
		Name = "Container",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromScale(0, 0),
		ClipsDescendants = true,
		Parent = contentPanel,
	})
	window.Container = container

	----------------------------------------------------------------
	-- WINDOW METHODS
	----------------------------------------------------------------
	function window:SetTitle(text, subtitle)
		if text then titleLabel.Text = text end
		if subtitle then subLabel.Text = subtitle end
	end

	function window:SetIcon(id)
		if titleIcon then titleIcon.Image = Icon(id) end
	end

	function window:SetUser(name, tag, avatarId)
		if name then userName.Text = name end
		if tag then userTag.Text = tag end
		if avatarId then avatar.Image = Icon(avatarId) end
	end

	function window:SetScale(scale)
		Tween(scaler, 0.2, { Scale = scale })
	end

	--// Minimized bubble (single customizable icon)
	local bubble = New("ImageButton", {
		Name = "MinimizeBubble",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = config.MinimizePosition or UDim2.new(0, 70, 0.5, 0),
		Size = UDim2.fromOffset(0, 0),
		BackgroundTransparency = 0,
		AutoButtonColor = false,
		Image = "",
		Visible = false,
		Theme = { BackgroundColor3 = "Sidebar" },
		Parent = screen,
	})
	Corner(999, bubble)
	Stroke(bubble, "Accent", 1.5, 0.25)
	local bubbleWasDragged = Draggable(bubble)

	local bubbleIcon = New("ImageLabel", {
		Image = window.MinimizeIcon,
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(24, 24),
		Theme = { ImageColor3 = "Accent" },
		Parent = bubble,
	})
	window.Bubble = bubble

	function window:SetMinimizeIcon(id)
		window.MinimizeIcon = Icon(id)
		bubbleIcon.Image = window.MinimizeIcon
	end

	function window:Minimize()
		if window.Minimized then return window:Restore() end
		window.Minimized = true
		Tween(main, 0.25, { Size = UDim2.fromOffset(window.Size.X.Offset * 0.6, 0) }, Enum.EasingStyle.Quad)
		task.delay(0.22, function()
			main.Visible = false
			bubble.Visible = true
			bubble.Size = UDim2.fromOffset(0, 0)
			Tween(bubble, 0.35, { Size = UDim2.fromOffset(52, 52) }, Enum.EasingStyle.Back)
		end)
		if config.OnMinimize then task.spawn(config.OnMinimize, true) end
	end

	function window:Restore()
		window.Minimized = false
		Tween(bubble, 0.2, { Size = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quad)
		task.delay(0.18, function()
			bubble.Visible = false
			main.Visible = true
			main.Size = UDim2.fromOffset(window.Size.X.Offset * 0.6, 0)
			Tween(main, 0.35, { Size = window.Size }, Enum.EasingStyle.Back)
		end)
		if config.OnMinimize then task.spawn(config.OnMinimize, false) end
	end

	-- only restore on a real click, so dragging the bubble doesn't reopen it
	bubble.MouseButton1Click:Connect(function()
		if bubbleWasDragged() then return end
		window:Restore()
	end)

	function window:Close()
		Tween(main, 0.22, { Size = UDim2.fromOffset(window.Size.X.Offset, 0) }, Enum.EasingStyle.Quad)
		task.delay(0.25, function()
			if config.OnClose then task.spawn(config.OnClose) end
			if config.DestroyOnClose == false then
				main.Visible = false
				main.Size = window.Size
			else
				window:Destroy()
			end
		end)
	end

	function window:Destroy()
		window.Destroyed = true
		window.SnowLoop = nil
		ClearSeasonalDecor(window)
		if window._toggleConn then pcall(function() window._toggleConn:Disconnect() end) end
		pcall(function() screen:Destroy() end)
		for index, win in ipairs(Aurora.Windows) do
			if win == window then table.remove(Aurora.Windows, index) end
		end
		-- prune dead theme bindings / decor so they do not pile up
		for index = #ThemeBindings, 1, -1 do
			local b = ThemeBindings[index]
			if not b.Object or not b.Object.Parent then table.remove(ThemeBindings, index) end
		end
		PruneUziDecor()
	end

	function window:Toggle()
		if window.Minimized then window:Restore() else window:Minimize() end
	end

	window._toggleConn = Connect(UserInputService.InputBegan, function(input, processed)
		if processed or window.Destroyed then return end
		if input.KeyCode == window.ToggleKey then
			window:Toggle()
		end
	end)

	--// Open animation (then refresh active tab layout)
	main.Size = UDim2.fromOffset(window.Size.X.Offset, 0)
	local openTw = Tween(main, 0.45, { Size = window.Size }, Enum.EasingStyle.Back)
	task.delay(0.5, function()
		if window.Destroyed then return end
		main.Size = window.Size
		if window.CurrentTab and window.CurrentTab.Select then
			pcall(function() window.CurrentTab:Select() end)
		end
	end)

	----------------------------------------------------------------
	-- TABS
	----------------------------------------------------------------
	function window:CreateTab(tabConfig)
		tabConfig = tabConfig or {}
		local tab = {
			Title    = tabConfig.Title or tabConfig.Name or "Tab",
			Color    = tabConfig.Color,
			Locked   = tabConfig.Locked or false,
			Elements = {},
		}

		local hidden = tabConfig.Hidden == true or tabConfig.Visible == false
		tab.Hidden = hidden

		local button = New("TextButton", {
			Text = "",
			AutoButtonColor = false,
			Active = true,
			Selectable = true,
			ZIndex = 3,
			Size = UDim2.new(1, 0, 0, 34),
			BackgroundTransparency = 1,
			Visible = not hidden,
			LayoutOrder = tabConfig.Order or (#window.Tabs + 1),
			Theme = { BackgroundColor3 = "Element" },
			Parent = hidden and nil or tabList,
		})
		Corner(9, button)
		tab.TabButton = button
		if tabConfig.Color then
			button.BackgroundColor3 = tabConfig.Color
		end
		-- Tab button always gets a tracked Uzi layer (shown only while theme is Uzi)
		if tabConfig.Image or tabConfig.BackgroundImage then
			DecorImage(button, tabConfig.Image or tabConfig.BackgroundImage, tabConfig.ImageTransparency or 0.5, 0, false)
		else
			local id = RandomUziImage()
			DecorImage(button, id, Aurora.UziOverlayTransparency, 0, true)
		end

		local indicator = New("Frame", {
			Size = UDim2.fromOffset(3, 0),
			Position = UDim2.fromOffset(0, 17),
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 0,
			Parent = button,
		})
		Corner(999, indicator)
		if tab.Color then
			indicator.BackgroundColor3 = tab.Color
		else
			FestiveStatic(indicator, "BackgroundColor3")
		end
		local tabFestive = FestivePick()

		local tabIcon
		if tabConfig.Icon then
			tabIcon = New("ImageLabel", {
				Image = "",
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(11, 9),
				Size = UDim2.fromOffset(16, 16),
				ImageTransparency = 0.15,
				Theme = { ImageColor3 = "SubText" },
				Parent = button,
			})
			ApplyIcon(tabIcon, tabConfig.Icon)
		end

		local label = New("TextLabel", {
			Text = tab.Title,
			Font = Enum.Font.GothamMedium,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(tabIcon and 36 or 14, 0),
			Size = UDim2.new(1, tabIcon and -44 or -22, 1, 0),
			Theme = { TextColor3 = "SubText" },
			Parent = button,
		})

		--// Page background (Uzi random art behind tab content; not in UIListLayout)
		local pageBg = New("ImageLabel", {
			Name = "AuroraDecor",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.fromScale(0, 0),
			ScaleType = Enum.ScaleType.Crop,
			ImageTransparency = 1,
			Image = "",
			Visible = false,
			ZIndex = 1,
			Parent = container,
		})
		tab.PageBg = pageBg
		do
			local id = RandomUziImage()
			if id then pageBg.Image = id end
			TrackUzi(pageBg, Aurora.UziOverlayTransparency, true)
			if ShouldUseUziImages() then
				pageBg.ImageTransparency = Aurora.UziOverlayTransparency
				pageBg.Visible = false -- Select() shows the active tab bg
			else
				pageBg.ImageTransparency = 1
				pageBg.Visible = false
			end
		end

		--// Page
		local page = New("ScrollingFrame", {
			Name = tab.Title,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Active = true,
			Selectable = false,
			Size = UDim2.fromScale(1, 1),
			Visible = false,
			ScrollBarThickness = 3,
			ScrollBarImageTransparency = 0.55,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ZIndex = 2,
			Parent = container,
		})
		Bind(page, "ScrollBarImageColor3", "Stroke")
		Padding(page, 14, 18, 14, 14)
		local pageList = List(page, 8)
		tab.Page = page
		tab._pageList = pageList
		-- Keep canvas in sync (AutomaticCanvasSize is flaky while window animates open)
		pageList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			local y = pageList.AbsoluteContentSize.Y + 36
			page.CanvasSize = UDim2.new(0, 0, 0, math.max(y, 1))
		end)

		local function refreshPageCanvas()
			local layout = page:FindFirstChildOfClass("UIListLayout")
			if not layout then return end
			local y = layout.AbsoluteContentSize.Y + 36
			if y < 1 then y = 1 end
			page.CanvasSize = UDim2.new(0, 0, 0, y)
		end

		function tab:Select()
			if tab.Locked then return end
			for _, other in ipairs(window.Tabs) do
				if other ~= tab then
					other.Page.Visible = false
					if other.PageBg then
						other.PageBg.Visible = false
					end
					other.TabButton.BackgroundTransparency = 1
					other.TabButton.BackgroundColor3 = Aurora.Theme.Element
					other.Label.TextColor3 = Aurora.Theme.SubText
					other.Indicator.Size = UDim2.fromOffset(3, 0)
					if other.Icon then
						other.Icon.ImageColor3 = Aurora.Theme.SubText
					end
				end
			end
			window.CurrentTab = tab
			page.Visible = true
			RefreshWindowPageBg(window)
			page.CanvasPosition = Vector2.new(0, 0)
			-- selected tab look (follows UI transparency + Uzi decor on button)
			button.BackgroundTransparency = UITrans(0)
			button.BackgroundColor3 = Aurora.Theme.ElementHover
			label.TextColor3 = Aurora.Theme.Text
			indicator.Size = UDim2.fromOffset(3, 18)
		if tabIcon then
			tabIcon.ImageColor3 = tab.Color or FestiveNow(tabFestive)
		end
			-- ensure Uzi layer visible on selected tab while theme is Uzi
			local decor = button:FindFirstChild("AuroraDecor")
			if decor and decor:IsA("ImageLabel") and ShouldUseUziImages() then
				decor.Visible = true
				decor.ImageTransparency = Aurora.UziOverlayTransparency
			end
			refreshPageCanvas()
			task.defer(refreshPageCanvas)
			if tabConfig.Callback then task.spawn(tabConfig.Callback) end
		end

		tab.Label = label
		tab.Indicator = indicator
		tab.Icon = tabIcon

		button.MouseEnter:Connect(function()
			if window.CurrentTab == tab then
				button.BackgroundTransparency = UITrans(0)
				button.BackgroundColor3 = Aurora.Theme.ElementHover
				return
			end
			Tween(button, 0.15, {
				BackgroundTransparency = UITrans(0.35),
				BackgroundColor3 = Aurora.Theme.Element,
			})
			Tween(label, 0.15, { TextColor3 = Aurora.Theme.Text })
		end)
		button.MouseLeave:Connect(function()
			if window.CurrentTab == tab then
				button.BackgroundTransparency = UITrans(0)
				button.BackgroundColor3 = Aurora.Theme.ElementHover
				label.TextColor3 = Aurora.Theme.Text
				return
			end
			Tween(button, 0.15, { BackgroundTransparency = 1, BackgroundColor3 = Aurora.Theme.Element })
			Tween(label, 0.15, { TextColor3 = Aurora.Theme.SubText })
		end)
		local function onTabPress()
			tab:Select()
		end
		local onTabPressOnce = SingleFire(onTabPress)
		button.MouseButton1Click:Connect(onTabPressOnce)
		button.Activated:Connect(onTabPressOnce)

		function tab:SetTitle(text) label.Text = text; tab.Title = text end
		function tab:SetIcon(id) if tabIcon then tabIcon.Image = Icon(id) end end
		function tab:SetLocked(state) tab.Locked = state; label.TextTransparency = state and 0.5 or 0 end

		------------------------------------------------------------
		-- ELEMENT BASE
		------------------------------------------------------------
		local function Base(height, interactive, style)
			style = style or {}
			local baseT = style.BackgroundTransparency or 0
			local frame = New("Frame", {
				Size = UDim2.new(1, 0, 0, height or 44),
				BackgroundTransparency = baseT,
				Active = false,
				ClipsDescendants = true,
				Theme = style.Color and nil or { BackgroundColor3 = "Element" },
				BackgroundColor3 = style.Color or Aurora.Theme.Element,
				Parent = page,
			})
			Corner(10, frame)
			Stroke(frame, "Stroke", 1, 0.55)
			RegisterUIPart(window, frame, baseT)
			-- custom image OR uzi random (whole UI follows Uzi when theme is Uzi)
			if style.Image or style.BackgroundImage then
				DecorImage(frame, style.Image or style.BackgroundImage, style.ImageTransparency or 0.4, 0, false)
			elseif style.Uzi ~= false then
				local id = RandomUziImage()
				DecorImage(frame, id, style.ImageTransparency or Aurora.UziOverlayTransparency, 0, true)
			end
			if interactive then
				frame.Active = true
				if not style.Color then
					Hoverable(frame, "Element", "ElementHover")
				end
			end
			table.insert(tab.Elements, frame)
			task.defer(function()
				local layout = page:FindFirstChildOfClass("UIListLayout")
				if layout then
					page.CanvasSize = UDim2.new(0, 0, 0, math.max(layout.AbsoluteContentSize.Y + 36, 1))
				end
			end)
			return frame
		end

		local function Labels(parent, title, description, rightPad, rowHeight)
			local fullHeight = rowHeight and UDim2.new(1, -(rightPad or 60), 0, rowHeight)
				or UDim2.new(1, -(rightPad or 60), 1, 0)
			local titleLabel = New("TextLabel", {
				Text = title or "",
				Font = Enum.Font.GothamMedium,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(14, description and 8 or 0),
				Size = description and UDim2.new(1, -(rightPad or 60), 0, 15) or fullHeight,
				Theme = { TextColor3 = "Text" },
				Parent = parent,
			})
			local descLabel
			if description then
				descLabel = New("TextLabel", {
					Text = description,
					Font = Enum.Font.Gotham,
					TextSize = 11.5,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextWrapped = true,
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(14, 24),
					Size = UDim2.new(1, -(rightPad or 60), 0, 14),
					Theme = { TextColor3 = "SubText" },
					Parent = parent,
				})
			end
			return titleLabel, descLabel
		end

		------------------------------------------------------------
		-- SECTION
		------------------------------------------------------------
		function tab:CreateSection(text)
			local holder = New("Frame", {
				Size = UDim2.new(1, 0, 0, 26),
				BackgroundTransparency = 1,
				Parent = page,
			})
			local label = New("TextLabel", {
				Text = string.upper(typeof(text) == "table" and (text.Title or "Section") or text or "Section"),
				Font = Enum.Font.GothamBold,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(4, 8),
				Size = UDim2.new(1, -8, 0, 14),
				Theme = { TextColor3 = "SubText" },
				Parent = holder,
			})
			return {
				Set = function(_, newText) label.Text = string.upper(newText) end,
				Instance = holder,
			}
		end

		function tab:CreateDivider()
			local holder = New("Frame", {
				Size = UDim2.new(1, 0, 0, 9),
				BackgroundTransparency = 1,
				Parent = page,
			})
			local line = New("Frame", {
				Size = UDim2.new(1, 0, 0, 1),
				Position = UDim2.fromOffset(0, 4),
				BorderSizePixel = 0,
				BackgroundTransparency = 0.5,
				Theme = { BackgroundColor3 = "Stroke" },
				Parent = holder,
			})
			return { Instance = holder }
		end

		------------------------------------------------------------
		-- PARAGRAPH / INFO
		------------------------------------------------------------
		function tab:CreateParagraph(cfg)
			cfg = cfg or {}
			local frame = Base(56, false, cfg)
			frame.AutomaticSize = Enum.AutomaticSize.Y

		local accentBar = New("Frame", {
			Size = UDim2.new(0, 3, 1, -20),
			Position = UDim2.fromOffset(0, 10),
			BackgroundTransparency = 0,
			BackgroundColor3 = Aurora.Theme.Accent,
			Parent = frame,
		})
		Corner(999, accentBar)
		FestiveStatic(accentBar, "BackgroundColor3")

			local title = New("TextLabel", {
				Text = cfg.Title or "Information",
				Font = Enum.Font.GothamBold,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(16, 12),
				Size = UDim2.new(1, -30, 0, 15),
				Theme = { TextColor3 = "Text" },
				Parent = frame,
			})

			local content = New("TextLabel", {
				Text = cfg.Content or cfg.Text or "",
				Font = Enum.Font.Gotham,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				TextWrapped = true,
				RichText = cfg.RichText ~= false,
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.Y,
				Position = UDim2.fromOffset(16, 31),
				Size = UDim2.new(1, -30, 0, 0),
				Theme = { TextColor3 = "SubText" },
				Parent = frame,
			})
			Padding(frame, 0, 12, 0, 0)

			local object = { Instance = frame, Type = "Paragraph" }
			function object:SetTitle(text) title.Text = text end
			function object:SetContent(text) content.Text = text end
			function object:SetText(text) content.Text = text end
			function object:Set(text, contentText)
				if contentText ~= nil then title.Text = text; content.Text = contentText
				elseif text ~= nil then content.Text = text end
			end
			function object:Get() return title.Text, content.Text end
			function object:Destroy() frame:Destroy() end
			return object
		end
		tab.CreateInfo = tab.CreateParagraph

		------------------------------------------------------------
		-- BUTTON
		------------------------------------------------------------
		function tab:CreateButton(cfg)
			cfg = cfg or {}
			local frame = Base(cfg.Description and 52 or 40, true, cfg)
			local button = New("TextButton", {
				Text = "",
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				AutoButtonColor = false,
				Parent = frame,
			})
			Ripple(button)
			local buttonTitle, buttonDesc = Labels(frame, cfg.Title or "Button", cfg.Description, 54)

			local arrow = New("ImageLabel", {
				Image = "rbxassetid://10709791437",
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(15, 15),
				Theme = { ImageColor3 = "SubText" },
				Parent = frame,
			})

			button.MouseEnter:Connect(function()
				Tween(arrow, 0.18, { ImageColor3 = Aurora.Theme.Accent, Position = UDim2.new(1, -10, 0.5, 0) })
			end)
			button.MouseLeave:Connect(function()
				Tween(arrow, 0.18, { ImageColor3 = Aurora.Theme.SubText, Position = UDim2.new(1, -14, 0.5, 0) })
			end)
		local function onClick()
			if cfg.Callback then task.spawn(cfg.Callback) end
		end
		local onClickOnce = SingleFire(onClick)
		button.Active = true
		button.MouseButton1Click:Connect(onClickOnce)
		button.Activated:Connect(onClickOnce)

			local object = { Instance = frame, Type = "Button" }
			function object:SetTitle(text) buttonTitle.Text = text end
			function object:SetText(text) buttonTitle.Text = text end
			function object:SetDescription(text)
				if buttonDesc then buttonDesc.Text = text end
			end
			function object:Set(titleText, descText)
				if titleText ~= nil then buttonTitle.Text = titleText end
				if descText ~= nil and buttonDesc then buttonDesc.Text = descText end
			end
			function object:GetTitle() return buttonTitle.Text end
			function object:Destroy() frame:Destroy() end
			return object
		end

		------------------------------------------------------------
		-- TOGGLE
		------------------------------------------------------------
		function tab:CreateToggle(cfg)
			cfg = cfg or {}
			local state = cfg.Default or false
			local frame = Base(cfg.Description and 52 or 42, true, cfg)

			local button = New("TextButton", {
				Text = "",
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				AutoButtonColor = false,
				Parent = frame,
			})
			Labels(frame, cfg.Title or "Toggle", cfg.Description, 66)

			local track = New("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(40, 22),
				BackgroundTransparency = 0,
				Theme = { BackgroundColor3 = "Stroke" },
				Parent = frame,
			})
			Corner(999, track)

			local knob = New("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 3, 0.5, 0),
				Size = UDim2.fromOffset(16, 16),
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				Parent = track,
			})
			Corner(999, knob)

		local object = { Instance = frame, Value = state, Type = "Toggle" }
		local toggleFestive = FestivePick()

		function object:Set(value, silent)
			state = value and true or false
			object.Value = state
			Tween(track, 0.2, { BackgroundColor3 = state and FestiveNow(toggleFestive) or Aurora.Theme.Stroke })
				Tween(knob, 0.24, { Position = state and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) }, Enum.EasingStyle.Back)
				if cfg.Flag then Aurora.Flags[cfg.Flag] = state end
				if not silent and cfg.Callback then task.spawn(cfg.Callback, state) end
			end

			function object:Destroy() frame:Destroy() end

			button.MouseButton1Click:Connect(function() object:Set(not state) end)

			if cfg.Flag then
				Aurora.Flags[cfg.Flag] = state
				Aurora.Options[cfg.Flag] = object
			end
			object:Set(state, true)
			return object
		end

		------------------------------------------------------------
		-- SLIDER
		------------------------------------------------------------
		function tab:CreateSlider(cfg)
			cfg = cfg or {}
			local min       = cfg.Min or cfg.Minimum or 0
			local max       = cfg.Max or cfg.Maximum or 100
			local increment = cfg.Increment or cfg.Step or 1
			local value     = math.clamp(cfg.Default or min, min, max)
			local suffix    = cfg.Suffix or ""

			local frame = Base(cfg.Description and 68 or 56, false, cfg)

			New("TextLabel", {
				Text = cfg.Title or "Slider",
				Font = Enum.Font.GothamMedium,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(14, 9),
				Size = UDim2.new(1, -90, 0, 15),
				Theme = { TextColor3 = "Text" },
				Parent = frame,
			})

			if cfg.Description then
				New("TextLabel", {
					Text = cfg.Description,
					Font = Enum.Font.Gotham,
					TextSize = 11.5,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(14, 25),
					Size = UDim2.new(1, -90, 0, 13),
					Theme = { TextColor3 = "SubText" },
					Parent = frame,
				})
			end

			local valueBox = New("TextLabel", {
				Text = tostring(value) .. suffix,
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -14, 0, 8),
				Size = UDim2.fromOffset(64, 18),
				BackgroundTransparency = 0,
				Theme = { TextColor3 = "Accent", BackgroundColor3 = "ElementHover" },
				Parent = frame,
			})
			Corner(6, valueBox)

			local barY = cfg.Description and 50 or 38
			local track = New("Frame", {
				Position = UDim2.fromOffset(14, barY),
				Size = UDim2.new(1, -28, 0, 6),
				BackgroundTransparency = 0,
				Theme = { BackgroundColor3 = "Stroke" },
				Parent = frame,
			})
			Corner(999, track)

		local fill = New("Frame", {
			Size = UDim2.fromScale((value - min) / (max - min), 1),
			BackgroundTransparency = 0,
			BackgroundColor3 = Aurora.Theme.Accent,
			Parent = track,
		})
		Corner(999, fill)
		FestiveStatic(fill, "BackgroundColor3")
		New("UIGradient", {
			Color = ColorSequence.new(fill.BackgroundColor3, Aurora.Theme.AccentSoft),
			Parent = fill,
		})

			local knob = New("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new((value - min) / (max - min), 0, 0.5, 0),
				Size = UDim2.fromOffset(14, 14),
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				ZIndex = 3,
				Parent = track,
			})
			Corner(999, knob)
			Stroke(knob, "Accent", 2, 0)

			local object = { Instance = frame, Value = value, Type = "Slider" }

			local function Round(input)
				local rounded = math.floor((input - min) / increment + 0.5) * increment + min
				return math.clamp(tonumber(string.format("%.4f", rounded)), min, max)
			end

			function object:Set(newValue, silent)
				value = Round(newValue)
				object.Value = value
				local alpha = (value - min) / (max - min)
				Tween(fill, 0.12, { Size = UDim2.fromScale(alpha, 1) }, Enum.EasingStyle.Linear)
				Tween(knob, 0.12, { Position = UDim2.new(alpha, 0, 0.5, 0) }, Enum.EasingStyle.Linear)
				valueBox.Text = tostring(value) .. suffix
				if cfg.Flag then Aurora.Flags[cfg.Flag] = value end
				if not silent and cfg.Callback then task.spawn(cfg.Callback, value) end
			end

			function object:Destroy()
				DisconnectAll(object.Connections)
				frame:Destroy()
			end

			local dragging = false
			local function UpdateFromInput(input)
				local alpha = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
				object:Set(min + (max - min) * alpha)
			end

			local hitbox = New("TextButton", {
				Text = "",
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(0, -8),
				Size = UDim2.new(1, 0, 1, 16),
				Parent = track,
			})

			local connections = {}
			table.insert(connections, hitbox.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1
					or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					Tween(knob, 0.15, { Size = UDim2.fromOffset(18, 18) })
					UpdateFromInput(input)
				end
			end))
			table.insert(connections, UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1
					or input.UserInputType == Enum.UserInputType.Touch then
					if dragging then Tween(knob, 0.15, { Size = UDim2.fromOffset(14, 14) }) end
					dragging = false
				end
			end))
			table.insert(connections, UserInputService.InputChanged:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
					or input.UserInputType == Enum.UserInputType.Touch) then
					UpdateFromInput(input)
				end
			end))
			for _, connection in ipairs(connections) do
				table.insert(Aurora.Connections, connection)
			end
			object.Connections = connections

			if cfg.Flag then
				Aurora.Flags[cfg.Flag] = value
				Aurora.Options[cfg.Flag] = object
			end
			return object
		end

		------------------------------------------------------------
		-- DROPDOWN  (single + multi select)
		------------------------------------------------------------
		function tab:CreateDropdown(cfg)
			cfg = cfg or {}
			local values   = cfg.Values or cfg.Options or {}
			local multi    = cfg.Multi or cfg.MultiSelect or false
			local selected = multi and (cfg.Default or {}) or (cfg.Default or nil)
			-- 1.2.1: tolerate a single-string Default on multi dropdowns
			if multi and type(selected) ~= "table" then
				selected = (selected ~= nil) and { selected } or {}
			end
			local open     = false
			local locked   = cfg.Locked or false
			local rowHeight = cfg.Description and 52 or 42

			local frame = Base(rowHeight, false, cfg)
			frame.ClipsDescendants = true

			local header = New("TextButton", {
				Text = "",
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, rowHeight),
				AutoButtonColor = false,
				Parent = frame,
			})
			Labels(frame, cfg.Title or "Dropdown", cfg.Description, 150, rowHeight)

			local preview = New("TextLabel", {
				Text = "None",
				Font = Enum.Font.GothamMedium,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextTruncate = Enum.TextTruncate.AtEnd,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -34, 0, rowHeight / 2),
				Size = UDim2.fromOffset(120, 18),
				BackgroundTransparency = 1,
				Theme = { TextColor3 = "SubText" },
				Parent = frame,
			})

			local chevron = New("ImageLabel", {
				Image = "rbxassetid://10709790948",
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -13, 0, rowHeight / 2),
				Size = UDim2.fromOffset(16, 16),
				Theme = { ImageColor3 = "SubText" },
				Parent = frame,
			})

			local listHolder = New("ScrollingFrame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Position = UDim2.fromOffset(8, rowHeight),
				Size = UDim2.new(1, -16, 0, 0),
				ScrollBarThickness = 2,
				CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				Parent = frame,
			})
			Bind(listHolder, "ScrollBarImageColor3", "Stroke")
			List(listHolder, 4)
			Padding(listHolder, 2, 8, 0, 0)

		local object = { Instance = frame, Value = selected, Type = "Dropdown" }
		local optionButtons = {}
		local dropdownFestive = FestivePick()

			local function IsSelected(value)
				if multi then
					for _, item in ipairs(selected or {}) do
						if item == value then return true end
					end
					return false
				end
				return selected == value
			end

			local function UpdatePreview()
				if multi then
					local count = #(selected or {})
					preview.Text = count == 0 and "None"
						or (count <= 2 and table.concat(selected, ", ") or (count .. " selected"))
				else
					preview.Text = selected ~= nil and tostring(selected) or "None"
				end
			end

		local function Refresh()
			for value, row in pairs(optionButtons) do
				local active = IsSelected(value)
				Tween(row.Frame, 0.15, {
					BackgroundTransparency = active and 0 or 1,
					BackgroundColor3 = FestiveNow(dropdownFestive),
				})
					Tween(row.Label, 0.15, {
						TextColor3 = active and Color3.fromRGB(255, 255, 255) or Aurora.Theme.SubText,
					})
					row.Tick.ImageTransparency = active and 0 or 1
				end
				UpdatePreview()
			end

			local function SetOpen(state)
				open = state
				local height = math.min(#values * 30 + 10, cfg.MaxHeight or 132)
				Tween(frame, 0.25, { Size = UDim2.new(1, 0, 0, state and (rowHeight + height) or rowHeight) })
				Tween(listHolder, 0.25, { Size = UDim2.new(1, -16, 0, state and (height - 6) or 0) })
				Tween(chevron, 0.25, { Rotation = state and 180 or 0 })
			end

			local function BuildOptions()
				for _, child in ipairs(listHolder:GetChildren()) do
					if child:IsA("TextButton") then child:Destroy() end
				end
				optionButtons = {}
				for index, value in ipairs(values) do
					local row = New("TextButton", {
						Text = "",
						AutoButtonColor = false,
						Size = UDim2.new(1, 0, 0, 26),
						BackgroundTransparency = 1,
						LayoutOrder = index,
						Parent = listHolder,
					})
					Corner(7, row)
					local rowLabel = New("TextLabel", {
						Text = tostring(value),
						Font = Enum.Font.Gotham,
						TextSize = 12,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(10, 0),
						Size = UDim2.new(1, -34, 1, 0),
						Theme = { TextColor3 = "SubText" },
						Parent = row,
					})
					local tick = New("ImageLabel", {
						Image = "rbxassetid://10709790644",
						BackgroundTransparency = 1,
						ImageTransparency = 1,
						ImageColor3 = Color3.fromRGB(255, 255, 255),
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -8, 0.5, 0),
						Size = UDim2.fromOffset(14, 14),
						Parent = row,
					})
					optionButtons[value] = { Frame = row, Label = rowLabel, Tick = tick }

				row.MouseButton1Click:Connect(function()
					if locked then return end
					if multi then
							selected = selected or {}
							local removed = false
							for i, item in ipairs(selected) do
								if item == value then
									table.remove(selected, i)
									removed = true
									break
								end
							end
							if not removed then table.insert(selected, value) end
						else
							selected = value
							SetOpen(false)
						end
						object.Value = selected
						if cfg.Flag then Aurora.Flags[cfg.Flag] = selected end
						Refresh()
						if cfg.Callback then task.spawn(cfg.Callback, selected) end
					end)
				end
				Refresh()
			end

			header.MouseButton1Click:Connect(function() if locked then return end SetOpen(not open) end)

			function object:Set(value, silent)
				selected = value
				object.Value = value
				if cfg.Flag then Aurora.Flags[cfg.Flag] = value end
				Refresh()
				if not silent and cfg.Callback then task.spawn(cfg.Callback, value) end
			end

			function object:SetValues(newValues)
				object:Refresh(newValues)
			end

			function object:Get() return selected end
			function object:GetValue() return selected end
			function object:GetValues() return values end

			function object:SetTitle(text)
				for _, child in ipairs(frame:GetChildren()) do
					if child:IsA("TextLabel") and child.Text ~= "" and child ~= preview then
						-- first title-ish label (Labels() title); preview excluded
						child.Text = text
						break
					end
				end
			end

			function object:Refresh(newValues)
				values = newValues or values
				if multi then
					local filtered = {}
					for _, item in ipairs(selected or {}) do
						for _, value in ipairs(values) do
							if item == value then table.insert(filtered, item) end
						end
					end
					selected = filtered
				elseif selected ~= nil then
					local found = false
					for _, value in ipairs(values) do
						if value == selected then found = true end
					end
					if not found then selected = nil end
				end
				object.Value = selected
				BuildOptions()
			end

			function object:Destroy() frame:Destroy() end

			-- 1.2.1: lock (dims + ignores input) and visibility helpers
			local function ApplyLocked()
				header.Active = not locked
				preview.TextTransparency = locked and 0.5 or 0
				chevron.ImageTransparency = locked and 0.5 or 0
				if locked and open then SetOpen(false) end
			end
			function object:SetLocked(state)
				locked = state and true or false
				ApplyLocked()
			end
			function object:IsLocked() return locked end
			function object:SetVisible(visible)
				frame.Visible = visible and true or false
			end
			function object:IsVisible() return frame.Visible end
			ApplyLocked()

			BuildOptions()
			if cfg.Flag then
				Aurora.Flags[cfg.Flag] = selected
				Aurora.Options[cfg.Flag] = object
			end
			return object
		end

		------------------------------------------------------------
		-- INPUT
		------------------------------------------------------------
		function tab:CreateInput(cfg)
			cfg = cfg or {}
			local frame = Base(cfg.Description and 52 or 42, false, cfg)
			Labels(frame, cfg.Title or "Input", cfg.Description, 150)

			local box = New("TextBox", {
				Text = cfg.Default or "",
				PlaceholderText = cfg.Placeholder or "Type here...",
				Font = Enum.Font.Gotham,
				TextSize = 12,
				ClearTextOnFocus = cfg.ClearOnFocus or false,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -12, 0.5, 0),
				Size = UDim2.fromOffset(cfg.Width or 130, 26),
				BackgroundTransparency = 0,
				Theme = { TextColor3 = "Text", BackgroundColor3 = "ElementHover", PlaceholderColor3 = "SubText" },
				Parent = frame,
			})
			Corner(7, box)
			Stroke(box, "Stroke", 1, 0.4)
			Padding(box, 0, 0, 8, 8)

			local object = { Instance = frame, Value = box.Text, Type = "Input" }
			box.FocusLost:Connect(function(enter)
				object.Value = box.Text
				if cfg.Flag then Aurora.Flags[cfg.Flag] = box.Text end
				if cfg.Callback then task.spawn(cfg.Callback, box.Text, enter) end
			end)
			function object:Set(text) box.Text = text; object.Value = text end
			function object:Destroy() frame:Destroy() end
			if cfg.Flag then Aurora.Options[cfg.Flag] = object end
			return object
		end

		------------------------------------------------------------
		-- KEYBIND
		------------------------------------------------------------
		function tab:CreateKeybind(cfg)
			cfg = cfg or {}
			local function normalizeKey(k)
				if k == nil then return Enum.KeyCode.Unknown end
				if type(k) == "string" then
					local ok, kc = pcall(function() return Enum.KeyCode[k] end)
					if ok and typeof(kc) == "EnumItem" then return kc end
				end
				return k
			end
			local key = normalizeKey(cfg.Default or Enum.KeyCode.E)
			local listening = false
			local ignoreUntil = 0
			local frame = Base(cfg.Description and 52 or 42, false, cfg)
			Labels(frame, cfg.Title or "Keybind", cfg.Description, 110)

			local function keyLabel(k)
				if k == nil or k == Enum.KeyCode.Unknown or tostring(k) == "Enum.KeyCode.Unknown" then return "None" end
				if typeof(k) == "EnumItem" then return k.Name end
				return tostring(k)
			end

			local button = New("TextButton", {
				Text = keyLabel(key),
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				AutoButtonColor = false,
				Active = true,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -12, 0.5, 0),
				Size = UDim2.fromOffset(88, 26),
				BackgroundTransparency = 0,
				Theme = { TextColor3 = "Text", BackgroundColor3 = "ElementHover" },
				Parent = frame,
			})
			Corner(7, button)
			Stroke(button, "Stroke", 1, 0.4)

			local object = { Instance = frame, Value = key, Type = "Keybind" }

			local function stopListening()
				listening = false
				button.Text = keyLabel(key)
				if ActiveKeybindCancel == stopListening then ActiveKeybindCancel = nil end
			end

			local function beginListen()
				-- Only one keybind may listen at a time; clicking another bind
				-- button cancels the previous listener (otherwise one keypress
				-- would bind every open listener).
				if ActiveKeybindCancel and ActiveKeybindCancel ~= stopListening then
					local prev = ActiveKeybindCancel
					ActiveKeybindCancel = nil
					pcall(prev)
				end
				listening = true
				ActiveKeybindCancel = stopListening
				ignoreUntil = tick() + 0.3
				button.Text = "..."
			end

		local beginListenOnce = SingleFire(beginListen)
		button.MouseButton1Click:Connect(beginListenOnce)
		button.Activated:Connect(beginListenOnce)

			local keyConnection = Connect(UserInputService.InputBegan, function(input, processed)
				if listening then
					if input.UserInputType ~= Enum.UserInputType.Keyboard then
						return
					end
					if tick() < ignoreUntil then
						return
					end
					-- Escape cancels rebind — keep previous key, do not show a new one
					if input.KeyCode == Enum.KeyCode.Escape then
						stopListening()
						return
					end
					-- Unknown / None
					if input.KeyCode == Enum.KeyCode.Unknown then
						return
					end
					key = input.KeyCode
					object.Value = key
					listening = false
					if ActiveKeybindCancel == stopListening then ActiveKeybindCancel = nil end
					button.Text = keyLabel(key)
					if cfg.Flag then Aurora.Flags[cfg.Flag] = key end
					if cfg.Changed then task.spawn(cfg.Changed, key) end
					return
				end
				-- Fire callback only on an actual bound keyboard key that the
				-- game did not consume. Unknown matches mouse/touch input, so
				-- unbound keybinds must never fall through here.
				if processed then return end
				if key == nil or key == Enum.KeyCode.Unknown then return end
				if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
				if input.KeyCode == key then
					if cfg.Callback then task.spawn(cfg.Callback, key) end
				end
			end)

			function object:Set(newKey)
				newKey = normalizeKey(newKey)
				key = newKey
				object.Value = newKey
				if not listening then
					button.Text = keyLabel(newKey)
				end
			end
			function object:Destroy()
				if ActiveKeybindCancel == stopListening then ActiveKeybindCancel = nil end
				keyConnection:Disconnect()
				frame:Destroy()
			end
			if cfg.Flag then
				Aurora.Flags[cfg.Flag] = key
				Aurora.Options[cfg.Flag] = object
			end
			return object
		end

		--// Aliases (WindUI / Rayfield style)
		tab.Button    = tab.CreateButton
		tab.Toggle    = tab.CreateToggle
		tab.Slider    = tab.CreateSlider
		tab.Dropdown  = tab.CreateDropdown
		tab.Input     = tab.CreateInput
		tab.Keybind   = tab.CreateKeybind
		tab.Paragraph = tab.CreateParagraph
		tab.Section   = tab.CreateSection
		tab.Divider   = tab.CreateDivider

		table.insert(window.Tabs, tab)
		if not hidden then
			local visibleCount = 0
			for _, t in ipairs(window.Tabs) do
				if not t.Hidden then visibleCount += 1 end
			end
			if visibleCount == 1 then tab:Select() end
		end
		return tab
	end

	----------------------------------------------------------------
	-- BUILT-IN SETTINGS TAB (opened by the gear in the user panel)
	----------------------------------------------------------------
	local settingsTab
	function window:OpenSettings()
		if config.OnSettings then
			task.spawn(config.OnSettings)
			if config.OverrideSettings then return end
		end
		if settingsTab then
			settingsTab:Select()
			return settingsTab
		end
		settingsTab = window:CreateTab({
			Title = "Settings",
			Icon = "settings",
			Order = 999,
			Hidden = true, -- not listed in sidebar; only via gear
		})
		settingsTab:CreateSection("Interface")

		-- fixed order so all base themes appear at the bottom of settings
		local themeNames = {
			"Aurora", "Midnight", "Rose", "Emerald", "Daylight",
			"Mono", "Gold", "Navy", "Uzi",
		}
		for name in pairs(Aurora.Themes) do
			local known = false
			for _, n in ipairs(themeNames) do
				if n == name then known = true break end
			end
			if not known then table.insert(themeNames, name) end
		end

		settingsTab:CreateSection("Themes")
		settingsTab:CreateDropdown({
			Title = "Theme",
			Description = "Uzi textures hide/show via transparency (no destroy)",
			Values = themeNames,
			Default = Aurora.ThemeName,
			Callback = function(value)
				Aurora:SetTheme(value)
				Aurora:Notify({
					Title = "Theme",
					Content = "Switched to " .. tostring(value),
					Duration = 2,
				})
			end,
		})

		settingsTab:CreateSection("Transparency")
		settingsTab:CreateSlider({
			Title = "UI Transparency",
			Description = "Fades the main window background color",
			Min = 0, Max = 80, Default = math.floor((Aurora.UITransparency or 0) * 100), Suffix = "%",
			Callback = function(value)
				Aurora:SetUITransparency(value / 100)
			end,
		})
		settingsTab:CreateSlider({
			Title = "Uzi Overlay Transparency",
			Description = "Tabs, elements, page art (higher = more see-through)",
			Min = 50, Max = 95, Default = math.floor((Aurora.UziOverlayTransparency or 0.8) * 100), Suffix = "%",
			Callback = function(value)
				Aurora:SetUziTransparency(value / 100, nil)
			end,
		})
		settingsTab:CreateSlider({
			Title = "Uzi Window Transparency",
			Description = "Full-window background art",
			Min = 30, Max = 95, Default = math.floor((Aurora.UziWindowTransparency or 0.5) * 100), Suffix = "%",
			Callback = function(value)
				Aurora:SetUziTransparency(nil, value / 100)
			end,
		})

		settingsTab:CreateSlider({
			Title = "Interface Scale",
			Min = 70, Max = 130, Default = 100, Suffix = "%",
			Callback = function(value) window:SetScale(value / 100) end,
		})

		settingsTab:CreateKeybind({
			Title = "Minimize Key",
			Default = window.ToggleKey,
			Changed = function(key) window.ToggleKey = key end,
		})

		settingsTab:CreateSection("Library")
		settingsTab:CreateParagraph({
			Title = "Aurora UI v" .. Aurora.Version,
			Content = "Lightweight interface library. Thanks for using it!",
		})
		settingsTab:CreateButton({
			Title = "Unload Interface",
			Description = "Destroys every Aurora window in this session",
			Callback = function() Aurora:Unload() end,
		})
		settingsTab:Select()
		return settingsTab
	end

	local function onSettingsPress()
		window:OpenSettings()
	end
	local onSettingsPressOnce = SingleFire(onSettingsPress)
	settingsButton.MouseButton1Click:Connect(onSettingsPressOnce)
	settingsButton.Activated:Connect(onSettingsPressOnce)

	function window:Notify(cfg) return Aurora:Notify(cfg) end
	function window:SelectTab(index)
		local tab = window.Tabs[index]
		if tab then tab:Select() end
	end

	--// Aliases
	window.Tab      = window.CreateTab
	window.AddTab   = window.CreateTab
	window.Hide     = window.Minimize
	window.Show     = window.Restore

	table.insert(Aurora.Windows, window)
	return window
end

----------------------------------------------------------------------
-- GLOBAL HELPERS
----------------------------------------------------------------------
function Aurora:Unload()
	for i = #UziDecorList, 1, -1 do
		local entry = UziDecorList[i]
		UziDecorList[i] = nil
		if entry and entry.Image then
			pcall(function()
				entry.Image:Destroy()
			end)
		end
	end
	table.clear(UziDecorList)
	for _, window in ipairs(table.clone(Aurora.Windows)) do
		pcall(function() window:Destroy() end)
	end
	if NotifyHolder and NotifyHolder.Parent then
		NotifyHolder.Parent:Destroy()
		NotifyHolder = nil
	end
	DisconnectAll(Aurora.Connections)
	table.clear(Aurora.Windows)
	table.clear(ThemeBindings)
	table.clear(Aurora.Options)
	ActiveDrag = nil
	Aurora.Unloaded = true
end

function Aurora:GetFlag(flag, fallback)
	local value = Aurora.Flags[flag]
	if value == nil then return fallback end
	return value
end

function Aurora:SaveConfig()
	return HttpService:JSONEncode(Aurora.Flags)
end

function Aurora:LoadConfig(json)
	local ok, decoded = pcall(function() return HttpService:JSONDecode(json) end)
	if not ok then return false end
	for flag, value in pairs(decoded) do
		local option = Aurora.Options[flag]
		if option and option.Set then pcall(option.Set, option, value) end
	end
	return true
end

return Aurora
