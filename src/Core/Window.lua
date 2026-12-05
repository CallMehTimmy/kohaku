local Players = game:GetService("Players")

local Dragger = require("./Dragger")
local Maid = require("../Utilities/Maid")
local Tab = require("../Components/Tab")
local TabBar = require("../Components/TabBar")
local Text = require("../Utilities/Text")

local Window = {}
Window.__index = Window

local HEADER = 26
local MIN_SIZE = Vector2.new(440, 320)

function Window.new(ctx, options)
	local renderer = ctx.Renderer
	local size = options.Size or UDim2.fromOffset(600, 640)
	local self = setmetatable({
		Ctx = ctx,
		Options = options,
		Maid = Maid.new(),
		Tabs = {},
		Visible = true,
		AnimateTitle = options.AnimateTitle ~= false,
		TitleSpeed = 4,
		OptimisedDragging = false,
		OptimisedResizing = false,
	}, Window)

	self.Frame = renderer:Box("Background", {
		Name = "Window",
		Position = options.Position or UDim2.new(0.5, -size.X.Offset / 2, 0.5, -size.Y.Offset / 2),
		Size = size,
		Parent = ctx.Layers.Windows,
	})
	self.Maid:Give(self.Frame)
	self._home = self.Frame.Position
	renderer:Button({ Size = UDim2.fromScale(1, 1), ZIndex = 0, Parent = self.Frame })

	self:_buildHeader()
	self:_buildFooter()

	self.PageBox = renderer:Box("Background", {
		Name = "Pages",
		Position = UDim2.fromOffset(9, 35),
		Size = UDim2.new(1, -18, 1, -71),
		ClipsDescendants = true,
		Parent = self.Frame,
	})
	self:_buildPattern()

	self.Curtain = renderer:Fill("Background", {
		Name = "Curtain",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -1, 0, 31),
		Size = UDim2.new(0, 0, 1, -32),
		BackgroundTransparency = 1,
		ZIndex = 4,
		Parent = self.PageBox,
	})

	self.TabBar = TabBar.new(ctx, self.PageBox, 30, function(name)
		for _, tab in self.Tabs do
			tab.Page.Visible = tab.Name == name
		end
		self:_reveal()
	end)
	self.TabBar.Frame.ZIndex = 5

	self:_buildGrips()
	return self
end

function Window:_buildHeader()
	local ctx, options = self.Ctx, self.Options
	local renderer = ctx.Renderer

	local header = renderer:Fill("Header", {
		Name = "Header",
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 0, HEADER),
		Parent = self.Frame,
	})
	renderer:Fill("Outline", {
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 1),
		Parent = header,
	})

	local left = renderer:Frame({
		Position = UDim2.fromOffset(8, 0),
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = header,
	})
	local list = renderer:List(left, 0, Enum.FillDirection.Horizontal)
	list.VerticalAlignment = Enum.VerticalAlignment.Center

	self._letters = {}
	local title = options.Title or "Window"
	for index = 1, #title do
		local cell = renderer:Frame({
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			LayoutOrder = index,
			Parent = left,
		})
		self._letters[index] = renderer:Text("Text", {
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = string.sub(title, index, index),
			Parent = cell,
		}, true)
	end

	self.Subtitle = renderer:Text("TextMuted", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Text = options.Subtitle and ("  /  " .. options.Subtitle) or "",
		LayoutOrder = #title + 1,
		Parent = left,
	})
	self.Build = renderer:Text("TextMuted", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -9, 0, 0),
		Size = UDim2.new(0, 200, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Right,
		Text = options.Build or "",
		Parent = header,
	})

	self.Maid:Give(ctx.Animator:Step(function()
		local now = os.clock()
		for index, letter in self._letters do
			local lift = self.AnimateTitle and math.sin(now * self.TitleSpeed - index * 0.7) * 2 or 0
			letter.Position = UDim2.fromOffset(0, math.round(lift))
		end
	end))

	self:_bindDrag(header)
end

function Window:_buildFooter()
	local options = self.Options
	local renderer = self.Ctx.Renderer

	local footer = renderer:Fill("Header", {
		Name = "Footer",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 1, 1, -1),
		Size = UDim2.new(1, -2, 0, HEADER),
		Parent = self.Frame,
	})
	renderer:Fill("Outline", {
		Position = UDim2.fromOffset(0, -1),
		Size = UDim2.new(1, 0, 0, 1),
		Parent = footer,
	})

	local left = renderer:Frame({
		Position = UDim2.fromOffset(8, 0),
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = footer,
	})
	renderer:List(left, 4, Enum.FillDirection.Horizontal)
	renderer:Text("TextDim", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Text = options.Greeting or "Welcome Back,",
		LayoutOrder = 1,
		Parent = left,
	})
	self.UserLabel = renderer:Text("Accent", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Text = options.User or Players.LocalPlayer.Name,
		LayoutOrder = 2,
		Parent = left,
	}, true)

	self.ConfigLabel = renderer:Text("TextMuted", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -9, 0, 0),
		Size = UDim2.new(0, 300, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = footer,
	})
	self:SetConfigName(options.Config or "Default")
end

function Window:_buildPattern()
	local renderer = self.Ctx.Renderer
	local group = renderer:Create("CanvasGroup", {
		Name = "Pattern",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		GroupTransparency = 0.3,
		ZIndex = 0,
		Parent = self.PageBox,
	})

	local span = 2400
	for offset = -span / 2, span / 2, 5 do
		local line = renderer:Fill("TabInactive", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, offset, 0.5, 0),
			Size = UDim2.fromOffset(2, span),
			Rotation = 45,
			Parent = group,
		})
		line.Name = "Stripe"
	end
	self.Pattern = group
end

function Window:_ghost()
	local ghost = self.Ctx.Renderer:Frame({
		Position = self.Frame.Position,
		Size = self.Frame.Size,
		ZIndex = 10,
		Parent = self.Frame.Parent,
	})
	local stroke = self.Ctx.Renderer:Create("UIStroke", { LineJoinMode = Enum.LineJoinMode.Miter, Parent = ghost })
	self.Ctx.Theme:Bind(stroke, "Color", "Accent")
	return ghost
end

function Window:_bindDrag(handle)
	local start, ghost

	local function target(delta)
		return UDim2.new(start.X.Scale, start.X.Offset + delta.X, start.Y.Scale, start.Y.Offset + delta.Y)
	end

	self.Maid:Give(Dragger.attach(self.Ctx, handle, function()
		start = self.Frame.Position
		ghost = self.OptimisedDragging and self:_ghost() or nil
	end, function(delta)
		(ghost or self.Frame).Position = target(delta)
	end, function(delta)
		if ghost then
			ghost:Destroy()
			ghost = nil
		end
		self.Frame.Position = target(delta)
	end))
end

function Window:_buildGrips()
	local grip = self.Ctx.Renderer:Button({
		Name = "ResizeGrip",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		Size = UDim2.fromOffset(12, 12),
		ZIndex = 8,
		Parent = self.Frame,
	})

	local start, ghost
	local function target(delta)
		return UDim2.fromOffset(
			math.max(start.X.Offset + delta.X, MIN_SIZE.X),
			math.max(start.Y.Offset + delta.Y, MIN_SIZE.Y)
		)
	end

	self.Maid:Give(Dragger.attach(self.Ctx, grip, function()
		start = self.Frame.Size
		ghost = self.OptimisedResizing and self:_ghost() or nil
	end, function(delta)
		(ghost or self.Frame).Size = target(delta)
	end, function(delta)
		if ghost then
			ghost:Destroy()
			ghost = nil
		end
		self.Frame.Size = target(delta)
	end))
end

function Window:_reveal()
	local curtain = self.Curtain
	curtain.Size = UDim2.new(1, -2, 1, -32)
	curtain.BackgroundTransparency = 0
	self.Ctx.Animator:Tween(curtain, {
		Size = UDim2.new(0, 0, 1, -32),
		BackgroundTransparency = 1,
	})
end

function Window:AddTab(name)
	local tab = Tab.new(self.Ctx, self, name)
	table.insert(self.Tabs, tab)
	self.TabBar:Add(name)
	return tab
end

function Window:SelectTab(name)
	self.TabBar:Select(name)
end

function Window:SetVisible(visible)
	self.Visible = visible
	self.Frame.Visible = visible
	if not visible then
		self.Ctx.Overlay:Close()
	end
end

function Window:SetConfigName(name)
	Text.set(self.ConfigLabel, "Config: " .. name)
end

function Window:ResetPosition()
	self.Frame.Position = self._home
end

function Window:Destroy()
	for _, tab in self.Tabs do
		tab:Destroy()
	end
	self.Maid:Clean()

	local windows = self.Ctx.Windows
	local index = table.find(windows, self)
	if index then
		table.remove(windows, index)
	end
end

return Window
