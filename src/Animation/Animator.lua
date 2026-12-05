local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local Animator = {}
Animator.__index = Animator

function Animator.new()
	return setmetatable({
		Duration = 0.4,
		Style = Enum.EasingStyle.Exponential,
	}, Animator)
end

function Animator:Tween(instance, goal, scale)
	local info = TweenInfo.new(self.Duration * (scale or 1), self.Style, Enum.EasingDirection.Out)
	local tween = TweenService:Create(instance, info, goal)
	tween:Play()
	return tween
end

function Animator:Step(callback)
	return RunService.Heartbeat:Connect(callback)
end

return Animator
