local Container = require(script.Parent.Container)
local Signal = require(script.Parent.Parent.Utilities.Signal)
local TabBar = require(script.Parent.TabBar)

local Section = setmetatable({}, { __index = Container })
Section.__index = Section

local PADDING = 8
local BOTTOM = 6
local TITLE_TOP = 31
local TABS_TOP = 31

function Section.new(ctx, parent, options)
	local renderer = ctx.Renderer
	local self = setmetatable(Container.new(ctx, nil), Section)

	self.Fill = options.Fill == true
	self._inset = options.Inset == true
	self.ContentChanged = Signal.new()
	self.Pages = {}
	self.Frame = renderer:Box("Background", {
		Name = options.Title or "Section",
		ClipsDescendants = true,
		Parent = parent,
	})

	if options.Tabs then
		self._top = TABS_TOP
		self.Tabs = TabBar.new(ctx, self.Frame, 26, function(name)
			self:_show(name)
		end)
		for _, name in options.Tabs do
			self:_addPage(name)
			self.Tabs:Add(name)
		end
	else
		self._top = TITLE_TOP
		local title = renderer:Text("Text", {
			Position = UDim2.fromOffset(PADDING, 7),
			Size = UDim2.fromOffset(0, 16),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = options.Title or "",
			Parent = self.Frame,
		})
		local underline = renderer:Fill("Accent", {
			Position = UDim2.fromOffset(PADDING, 25),
			Size = UDim2.fromOffset(0, 2),
			Parent = self.Frame,
		})
		local function fit()
			underline.Size = UDim2.fromOffset(title.TextBounds.X / ctx.Scale, 2)
		end
		title:GetPropertyChangedSignal("TextBounds"):Connect(fit)
		fit()

		local page = self:_addPage("Main")
		self.Holder = page.Holder
		self.Components = page.Components
		self:_show("Main")
	end

	return self
end

function Section:_addPage(name)
	local renderer = self.Ctx.Renderer
	local scroll = renderer:Scroll({
		Name = name,
		Position = UDim2.fromOffset(PADDING, self._top),
		Size = UDim2.new(1, -PADDING * 2, 1, -self._top - BOTTOM),
		Visible = false,
		ZIndex = 2,
		Parent = self.Frame,
	})
	local layout = renderer:List(scroll)

	if self._inset then
		renderer:Box("Inset", {
			Position = UDim2.fromOffset(PADDING, self._top + 2),
			Size = UDim2.new(1, -PADDING * 2, 1, -self._top - BOTTOM - 5),
			Parent = self.Frame,
		})
		scroll.Position = UDim2.fromOffset(PADDING + 6, self._top + 5)
		scroll.Size = UDim2.new(1, -PADDING * 2 - 12, 1, -self._top - BOTTOM - 11)
	end
	local page = Container.new(self.Ctx, scroll)
	page.Layout = layout
	self.Pages[name] = page

	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		if self.Active == name then
			self.ContentChanged:Fire()
		end
	end)

	if not self._fade then
		self._fade = renderer:Fade("Background", self.Frame)
		self._fade.Position = UDim2.new(0, 1, 1, -1)
		self._fade.Size = UDim2.new(1, -2, 0, 14)
	end
	local function updateFade()
		if self.Active == name then
			local hidden = scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y - scroll.CanvasPosition.Y
			self._fade.Visible = hidden > 2
		end
	end
	scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(updateFade)
	scroll:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateFade)
	scroll:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateFade)

	return page
end

function Section:_show(name)
	self.Active = name
	for pageName, page in self.Pages do
		page.Holder.Visible = pageName == name
	end
	self.ContentChanged:Fire()
end

function Section:GetTab(name)
	local page = self.Pages[name]
	if not page or not self.Tabs then
		error(string.format("section has no tab %q", tostring(name)), 2)
	end
	return page
end

function Section:NaturalHeight()
	local content = self.Pages[self.Active].Layout.AbsoluteContentSize.Y / self.Ctx.Scale
	return self._top + content + BOTTOM
end

function Section:Destroy()
	for _, page in self.Pages do
		page:Destroy()
	end
	self.ContentChanged:Destroy()
	self.Frame:Destroy()
end

return Section
