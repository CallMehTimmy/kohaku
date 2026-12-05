local UserInputService = game:GetService("UserInputService")

local Dragger = {}

local function isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function toPoint(input)
	return Vector2.new(input.Position.X, input.Position.Y)
end

function Dragger.track(target, onPoint, onEnd)
	return target.InputBegan:Connect(function(input)
		if not isPress(input) then
			return
		end

		local touch = input.UserInputType == Enum.UserInputType.Touch
		local point = toPoint(input)
		onPoint(point, true)

		local moved, ended
		moved = UserInputService.InputChanged:Connect(function(change)
			local follows = if touch then change == input else change.UserInputType == Enum.UserInputType.MouseMovement
			if follows then
				point = toPoint(change)
				onPoint(point, false)
			end
		end)
		ended = UserInputService.InputEnded:Connect(function(release)
			local finished = if touch then release == input else release.UserInputType == Enum.UserInputType.MouseButton1
			if finished then
				moved:Disconnect()
				ended:Disconnect()
				if onEnd then
					onEnd(point)
				end
			end
		end)
	end)
end

function Dragger.attach(ctx, handle, onBegin, onDelta, onEnd)
	local origin
	return Dragger.track(handle, function(point, began)
		if began then
			origin = point
			onBegin()
		else
			onDelta((point - origin) / ctx.Scale)
		end
	end, function(point)
		if onEnd then
			onEnd((point - origin) / ctx.Scale)
		end
	end)
end

function Dragger.makeDraggable(ctx, frame, handle)
	local start
	return Dragger.attach(ctx, handle or frame, function()
		start = frame.Position
	end, function(delta)
		frame.Position = UDim2.new(start.X.Scale, start.X.Offset + delta.X, start.Y.Scale, start.Y.Offset + delta.Y)
	end)
end

return Dragger
