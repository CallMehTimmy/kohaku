local BaseComponent = require("./BaseComponent")
local Text = require("../Utilities/Text")

local Button = setmetatable({}, { __index = BaseComponent })
Button.__index = Button

local GAP = 7
local CONFIRM_WINDOW = 2

function Button.new(ctx, container, options)
	local self = setmetatable(BaseComponent.new(ctx, container, options), Button)
	local entries = options.Buttons or { options }
	local row = self:Row(27)

	self.Buttons = {}
	for index, entry in entries do
		table.insert(self.Buttons, self:_build(row, entry, index, #entries))
	end

	return self
end

function Button:_build(row, entry, index, count)
	local ctx = self.Ctx
	local renderer = ctx.Renderer

	local box = renderer:Box("Button", {
		Position = UDim2.new((index - 1) / count, (index - 1) * GAP / count, 0, 3),
		Size = UDim2.new(1 / count, -GAP * (count - 1) / count, 0, 20),
		ClipsDescendants = true,
		Parent = row,
	})
	local ripple = renderer:Fill("Accent", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 1),
		Size = UDim2.new(0, 0, 1, -2),
		BackgroundTransparency = 1,
		Parent = box,
	})
	local label = renderer:Text("Text", {
		Size = UDim2.fromScale(1, 1),
		TextXAlignment = Enum.TextXAlignment.Center,
		Text = entry.Text or "Button",
		ZIndex = 2,
		Parent = box,
	})
	local hit = renderer:Button({ Size = UDim2.fromScale(1, 1), ZIndex = 3, Parent = box })

	local state = { Box = box, Label = label, Text = entry.Text or "Button", ArmedAt = 0 }

	local function press()
		ripple.Size = UDim2.new(0, 0, 1, -2)
		ripple.BackgroundTransparency = 0.7
		ctx.Theme:Bind(label, "TextColor3", "TextDim")

		local grow = ctx.Animator:Tween(ripple, { Size = UDim2.new(1, -2, 1, -2) }, 2.2)
		grow.Completed:Once(function(playback)
			if playback == Enum.PlaybackState.Completed then
				ctx.Animator:Tween(ripple, { BackgroundTransparency = 1 }, 0.6)
				ctx.Theme:Bind(label, "TextColor3", "Text")
			end
		end)
	end

	self.Maid:Give(hit.MouseButton1Click:Connect(function()
		press()

		if entry.Confirm and os.clock() - state.ArmedAt > CONFIRM_WINDOW then
			state.ArmedAt = os.clock()
			Text.set(label, "Confirm?")
			task.delay(CONFIRM_WINDOW, function()
				if label.Parent and label.Text == "Confirm?" then
					Text.set(label, state.Text)
				end
			end)
			return
		end

		state.ArmedAt = 0
		Text.set(label, state.Text)
		if entry.Callback then
			task.spawn(entry.Callback)
		end
		self.Changed:Fire(index)
	end))

	return state
end

function Button:SetText(text, index)
	local state = self.Buttons[index or 1]
	state.Text = text
	Text.set(state.Label, text)
end

return Button
