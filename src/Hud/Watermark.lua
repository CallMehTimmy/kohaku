local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local Dragger = require(script.Parent.Parent.Core.Dragger)

local Watermark = {}
Watermark.__index = Watermark

local HOME = UDim2.fromOffset(214, 118)

local function readPing()
	local network = Stats:FindFirstChild("Network")
	local serverStats = network and network:FindFirstChild("ServerStatsItem")
	local item = serverStats and serverStats:FindFirstChild("Data Ping")
	return item and math.round(item:GetValue()) or 0
end

function Watermark.new(ctx, title, user)
	local renderer = ctx.Renderer
	local self = setmetatable({ Ctx = ctx }, Watermark)

	self.Frame = renderer:Box("Background", {
		Name = "Watermark",
		Position = HOME,
		Size = UDim2.fromOffset(0, 28),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = ctx.Layers.Hud,
	})
	local row = renderer:Frame({
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = self.Frame,
	})
	renderer:List(row, 6, Enum.FillDirection.Horizontal)
	renderer:Create("UIPadding", {
		PaddingLeft = UDim.new(0, 8),
		PaddingRight = UDim.new(0, 9),
		Parent = row,
	})

	renderer:Text("Text", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Text = title,
		LayoutOrder = 1,
		Parent = row,
	}, true)
	self.Details = renderer:Text("TextDim", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = 2,
		Parent = row,
	})

	local frames, elapsed = 0, 0
	local function render(fps)
		self.Details.Text = string.format("/  %s  /  %d fps  /  %d ms", user, fps, readPing())
	end
	render(60)

	self._step = RunService.Heartbeat:Connect(function(delta)
		frames += 1
		elapsed += delta
		if elapsed >= 0.5 then
			render(math.round(frames / elapsed))
			frames, elapsed = 0, 0
		end
	end)
	self._drag = Dragger.makeDraggable(ctx, self.Frame)

	return self
end

function Watermark:SetVisible(visible)
	self.Frame.Visible = visible
end

function Watermark:ResetPosition()
	self.Frame.Position = HOME
end

function Watermark:Destroy()
	self._step:Disconnect()
	self._drag:Disconnect()
	self.Frame:Destroy()
end

return Watermark
