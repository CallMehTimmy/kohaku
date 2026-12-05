local RunService = game:GetService("RunService")

local Signal = require("../Utilities/Signal")

local Theme = {}
Theme.__index = Theme

local FONT_ROOT = "rbxasset://fonts/families/"

Theme.Fonts = {
	Arial = FONT_ROOT .. "Arimo.json",
	Roboto = FONT_ROOT .. "Roboto.json",
	["Source Sans"] = FONT_ROOT .. "SourceSansPro.json",
	Ubuntu = FONT_ROOT .. "Ubuntu.json",
	Montserrat = FONT_ROOT .. "Montserrat.json",
	["Roboto Mono"] = FONT_ROOT .. "RobotoMono.json",
	Inconsolata = FONT_ROOT .. "Inconsolata.json",
}

Theme.FontOrder = { "Arial", "Roboto", "Source Sans", "Ubuntu", "Montserrat", "Roboto Mono", "Inconsolata" }

Theme.Presets = {
	Kohaku = {
		Accent = "9c9ba6", Shimmer = "aeadba", Background = "131313", Header = "1b1b1b",
		TabInactive = "101010", Field = "111111", Inset = "090909", Button = "161616",
		Track = "0b0b0b", Border = "252525", Outline = "050505",
		Text = "e2e2e2", TextDim = "767676", TextMuted = "565656",
	},
	Snuffhax = {
		Accent = "d14d7d", Shimmer = "f07aa4", Background = "131217", Header = "1a191e",
		TabInactive = "0f0e13", Field = "100f14", Inset = "09080b", Button = "17161b",
		Track = "0b0a0d", Border = "262529", Outline = "050506",
		Text = "e2e2e2", TextDim = "707070", TextMuted = "4a4a4a",
	},
	["Tokyo Night"] = {
		Accent = "7aa2f7", Shimmer = "bb9af7", Background = "1a1b26", Header = "1f2335",
		TabInactive = "16161e", Field = "16161e", Inset = "13131a", Button = "1f2335",
		Track = "13131a", Border = "2a2e42", Outline = "0c0c12",
		Text = "c0caf5", TextDim = "565f89", TextMuted = "3b4261",
	},
	["Rose Pine"] = {
		Accent = "c4a7e7", Shimmer = "ebbcba", Background = "191724", Header = "1f1d2e",
		TabInactive = "15131f", Field = "15131f", Inset = "110f1a", Button = "1f1d2e",
		Track = "110f1a", Border = "2a2739", Outline = "0b0a12",
		Text = "e0def4", TextDim = "6e6a86", TextMuted = "44415a",
	},
	Catppuccin = {
		Accent = "cba6f7", Shimmer = "f5c2e7", Background = "1e1e2e", Header = "242438",
		TabInactive = "181825", Field = "181825", Inset = "11111b", Button = "242438",
		Track = "11111b", Border = "313244", Outline = "0b0b12",
		Text = "cdd6f4", TextDim = "6c7086", TextMuted = "45475a",
	},
	Dracula = {
		Accent = "bd93f9", Shimmer = "ff79c6", Background = "282a36", Header = "2f3241",
		TabInactive = "21222c", Field = "21222c", Inset = "191a21", Button = "2f3241",
		Track = "191a21", Border = "3b3e51", Outline = "101116",
		Text = "f8f8f2", TextDim = "6272a4", TextMuted = "44475a",
	},
	Gruvbox = {
		Accent = "fe8019", Shimmer = "fabd2f", Background = "282828", Header = "32302f",
		TabInactive = "1d2021", Field = "1d2021", Inset = "171a1a", Button = "32302f",
		Track = "171a1a", Border = "3c3836", Outline = "0f1010",
		Text = "ebdbb2", TextDim = "928374", TextMuted = "504945",
	},
	["One Dark"] = {
		Accent = "61afef", Shimmer = "c678dd", Background = "282c34", Header = "2f343e",
		TabInactive = "21252b", Field = "21252b", Inset = "1b1f24", Button = "2f343e",
		Track = "1b1f24", Border = "3a3f4b", Outline = "111317",
		Text = "abb2bf", TextDim = "5c6370", TextMuted = "414752",
	},
	Gamesense = {
		Accent = "9bc34a", Shimmer = "c6e37c", Background = "111111", Header = "171717",
		TabInactive = "0c0c0c", Field = "0f0f0f", Inset = "090909", Button = "151515",
		Track = "0a0a0a", Border = "282828", Outline = "000000",
		Text = "cdcdcd", TextDim = "6a6a6a", TextMuted = "454545",
	},
	Lavender = {
		Accent = "b9a3f0", Shimmer = "e0d4ff", Background = "1b1a2b", Header = "222136",
		TabInactive = "161524", Field = "161524", Inset = "110f1d", Button = "222136",
		Track = "110f1d", Border = "2f2d47", Outline = "0b0a14",
		Text = "e4e0f7", TextDim = "7a7699", TextMuted = "4b4866",
	},
}

Theme.PresetOrder = {
	"Kohaku", "Snuffhax", "Tokyo Night", "Rose Pine", "Catppuccin",
	"Dracula", "Gruvbox", "One Dark", "Gamesense", "Lavender",
}

Theme.Tokens = {
	"Accent", "Shimmer", "Background", "Header", "TabInactive", "Field", "Inset",
	"Button", "Track", "Border", "Outline", "Text", "TextDim", "TextMuted",
	"Popup", "Hud",
}

local FILL_OPACITY = 0.6

local TEXT_SCALE = 1.08

function Theme.new()
	local self = setmetatable({
		Name = "Kohaku",
		Colors = {},
		FontName = "Arial",
		FontSize = 13,
		ShimmerSpeed = 2.5,
		GlowSize = 8,
		Changed = Signal.new(),
		_colors = {},
		_texts = {},
		_gradients = {},
		_glows = {},
		_faces = {},
	}, Theme)

	self:Apply("Kohaku")

	self._shimmer = RunService.Heartbeat:Connect(function()
		local offset = Vector2.new(math.sin(os.clock() * self.ShimmerSpeed * 0.5) * 0.5, 0)
		for gradient in self._gradients do
			gradient.Offset = offset
		end
	end)

	return self
end

local function track(registry, instance, value)
	if registry[instance] == nil then
		instance.Destroying:Once(function()
			registry[instance] = nil
		end)
	end
	registry[instance] = value
end

function Theme:LinkFace(label, face)
	track(self._faces, label, face)
end

function Theme:Paint(instance, color)
	instance = self._faces[instance] or instance
	local properties = self._colors[instance]
	if properties then
		properties.TextColor3 = nil
	end
	instance.TextColor3 = color
end

function Theme:Bind(instance, property, token)
	if property == "TextColor3" then
		instance = self._faces[instance] or instance
	end

	local properties = self._colors[instance]
	if not properties then
		properties = {}
		track(self._colors, instance, properties)
	end

	properties[property] = token
	instance[property] = self.Colors[token]
	return instance
end

function Theme:BindText(label, bold)
	track(self._texts, label, bold or false)
	label.FontFace = self:GetFont(bold)
	label.TextSize = math.round(self.FontSize * TEXT_SCALE)
	return label
end

function Theme:GetFont(bold)
	return Font.new(Theme.Fonts[self.FontName], bold and Enum.FontWeight.SemiBold or Enum.FontWeight.Regular)
end

function Theme:_accentSequence()
	local colors = self.Colors
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0, colors.Accent),
		ColorSequenceKeypoint.new(0.5, colors.Shimmer),
		ColorSequenceKeypoint.new(1, colors.Accent),
	})
end

function Theme:BindAccent(frame, glow)
	frame.BackgroundColor3 = Color3.new(1, 1, 1)
	frame.BackgroundTransparency = 1 - FILL_OPACITY

	local gradient = Instance.new("UIGradient")
	gradient.Color = self:_accentSequence()
	gradient.Parent = frame
	track(self._gradients, gradient, true)

	if glow then
		local stroke = Instance.new("UIStroke")
		stroke.Transparency = 0.9
		stroke.Thickness = self.GlowSize / 4
		stroke.Color = self.Colors.Accent
		stroke.Parent = frame
		track(self._glows, stroke, true)
	end

	return frame
end

Theme.FillTransparency = 1 - FILL_OPACITY

function Theme:Set(token, color)
	self.Colors[token] = color

	for instance, properties in self._colors do
		for property, bound in properties do
			if bound == token then
				instance[property] = color
			end
		end
	end

	if token == "Accent" or token == "Shimmer" then
		local sequence = self:_accentSequence()
		for gradient in self._gradients do
			gradient.Color = sequence
		end
		for stroke in self._glows do
			stroke.Color = self.Colors.Accent
		end
	end

	self.Changed:Fire(token, color)
end

function Theme:Apply(name)
	local preset = Theme.Presets[name]
	if not preset then
		error(string.format("unknown theme %q", tostring(name)), 2)
	end

	self.Name = name
	for _, token in Theme.Tokens do
		self.Colors[token] = Color3.fromHex(preset[token] or preset.Background)
	end
	for _, token in Theme.Tokens do
		self:Set(token, self.Colors[token])
	end
end

function Theme:SetFont(name, size)
	if name then
		if not Theme.Fonts[name] then
			error(string.format("unknown font %q", tostring(name)), 2)
		end
		self.FontName = name
	end
	self.FontSize = size or self.FontSize

	for label, bold in self._texts do
		label.FontFace = self:GetFont(bold)
		label.TextSize = math.round(self.FontSize * TEXT_SCALE)
	end
end

function Theme:SetGlowSize(size)
	self.GlowSize = size
	for stroke in self._glows do
		stroke.Thickness = size / 4
	end
end

function Theme:Export()
	local colors = {}
	for _, token in Theme.Tokens do
		colors[token] = self.Colors[token]:ToHex()
	end
	return { Colors = colors, ShimmerSpeed = self.ShimmerSpeed, GlowSize = self.GlowSize }
end

function Theme:Import(data)
	for token, value in data.Colors do
		if table.find(Theme.Tokens, token) then
			self:Set(token, Color3.fromHex(value))
		end
	end
	self.ShimmerSpeed = data.ShimmerSpeed or self.ShimmerSpeed
	self:SetGlowSize(data.GlowSize or self.GlowSize)
end

function Theme:Destroy()
	self._shimmer:Disconnect()
	self.Changed:Destroy()
end

return Theme
