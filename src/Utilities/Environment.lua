local Environment = {}

function Environment.get(name)
	local env = getfenv(0)
	local value = env[name]
	if value == nil and typeof(env.getgenv) == "function" then
		value = env.getgenv()[name]
	end
	return value
end

function Environment.fn(name)
	local value = Environment.get(name)
	return typeof(value) == "function" and value or nil
end

return Environment
