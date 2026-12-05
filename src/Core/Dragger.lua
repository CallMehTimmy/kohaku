local UserInputService = game:GetService("UserInputService")

local Dragger = {}

function Dragger.attach(ctx, handle, onBegin, onDelta, onEnd)
	return handle.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end

		local origin = ctx.Overlay:Mouse()
		onBegin()

		local moved, ended
		moved = UserInputService.InputChanged:Connect(function(change)
			if change.UserInputType == Enum.UserInputType.MouseMovement then
				onDelta((ctx.Overlay:Mouse() - origin) / ctx.Scale)
			end
		end)
		ended = UserInputService.InputEnded:Connect(function(release)
			if release.UserInputType == Enum.UserInputType.MouseButton1 then
				moved:Disconnect()
				ended:Disconnect()
				if onEnd then
					onEnd((ctx.Overlay:Mouse() - origin) / ctx.Scale)
				end
			end
		end)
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
