local HttpService = game:GetService("HttpService")

local Signal = require(script.Parent.Parent.Utilities.Signal)

local State = {}
State.__index = State

local function resolveFileApi()
	local env = getfenv(0)
	local api = {
		write = env.writefile, read = env.readfile, list = env.listfiles,
		exists = env.isfile, remove = env.delfile, makeFolder = env.makefolder,
		folderExists = env.isfolder,
	}

	for _, name in { "write", "read", "list", "exists", "remove", "makeFolder", "folderExists" } do
		if typeof(api[name]) ~= "function" then
			return nil
		end
	end
	return api
end

function State.new(folder, extension)
	local self = setmetatable({
		Folder = folder,
		Extension = extension,
		Flags = {},
		Changed = Signal.new(),
		_files = resolveFileApi(),
		_memory = {},
	}, State)

	if self._files and not self._files.folderExists(folder) then
		local path = ""
		for part in string.gmatch(folder, "[^/]+") do
			path = path == "" and part or path .. "/" .. part
			if not self._files.folderExists(path) then
				self._files.makeFolder(path)
			end
		end
	end

	return self
end

function State:IsPersistent()
	return self._files ~= nil
end

function State:Register(flag, component)
	if self.Flags[flag] then
		error(string.format("duplicate flag %q", flag), 3)
	end
	self.Flags[flag] = component
end

function State:Unregister(flag)
	self.Flags[flag] = nil
end

function State:Export()
	local values = {}
	for flag, component in self.Flags do
		values[flag] = component:Serialize()
	end
	return values
end

function State:Import(values)
	for flag, value in values do
		local component = self.Flags[flag]
		if component then
			component:Deserialize(value)
		end
	end
end

function State:_path(name)
	return string.format("%s/%s.%s", self.Folder, name, self.Extension)
end

function State:Write(name, data)
	local encoded = HttpService:JSONEncode(data)
	if self._files then
		self._files.write(self:_path(name), encoded)
	else
		self._memory[name] = encoded
	end
	self.Changed:Fire()
end

function State:Read(name)
	local encoded
	if self._files then
		local path = self:_path(name)
		encoded = self._files.exists(path) and self._files.read(path) or nil
	else
		encoded = self._memory[name]
	end

	if not encoded then
		return nil
	end
	return HttpService:JSONDecode(encoded)
end

function State:Delete(name)
	if self._files then
		local path = self:_path(name)
		if self._files.exists(path) then
			self._files.remove(path)
		end
	else
		self._memory[name] = nil
	end
	self.Changed:Fire()
end

function State:List()
	local names = {}
	if self._files then
		local suffix = "." .. self.Extension
		for _, path in self._files.list(self.Folder) do
			local file = string.match(path, "([^/\\]+)$")
			if string.sub(file, -#suffix) == suffix and string.sub(file, 1, 1) ~= "_" then
				table.insert(names, string.sub(file, 1, -#suffix - 1))
			end
		end
	else
		for name in self._memory do
			if string.sub(name, 1, 1) ~= "_" then
				table.insert(names, name)
			end
		end
	end
	table.sort(names)
	return names
end

function State:Destroy()
	self.Changed:Destroy()
	table.clear(self.Flags)
end

return State
