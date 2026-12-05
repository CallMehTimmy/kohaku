local HttpService = game:GetService("HttpService")

local Environment = require("../Utilities/Environment")
local Signal = require("../Utilities/Signal")

local State = {}
State.__index = State

local INDEX = "_index"

local function resolveFileApi()
	local write, read = Environment.fn("writefile"), Environment.fn("readfile")
	if not write or not read then
		return nil
	end

	return {
		write = write,
		read = read,
		list = Environment.fn("listfiles"),
		exists = Environment.fn("isfile"),
		remove = Environment.fn("delfile"),
		makeFolder = Environment.fn("makefolder"),
		folderExists = Environment.fn("isfolder"),
	}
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

	local files = self._files
	if files and files.makeFolder then
		local path = ""
		for part in string.gmatch(folder, "[^/]+") do
			path = path == "" and part or path .. "/" .. part
			if not (files.folderExists and files.folderExists(path)) then
				files.makeFolder(path)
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

function State:_readFile(name)
	local files, path = self._files, self:_path(name)
	local content
	if files.exists then
		content = files.exists(path) and files.read(path) or nil
	else
		local ok, result = pcall(files.read, path)
		content = ok and result or nil
	end
	return content ~= "" and content or nil
end

function State:_index()
	local encoded = self:_readFile(INDEX)
	return encoded and HttpService:JSONDecode(encoded) or {}
end

function State:_track(name, present)
	if self._files.list or string.sub(name, 1, 1) == "_" then
		return
	end

	local names = self:_index()
	local position = table.find(names, name)
	if present and not position then
		table.insert(names, name)
	elseif not present and position then
		table.remove(names, position)
	end
	self._files.write(self:_path(INDEX), HttpService:JSONEncode(names))
end

function State:Write(name, data)
	local encoded = HttpService:JSONEncode(data)
	if self._files then
		self._files.write(self:_path(name), encoded)
		self:_track(name, true)
	else
		self._memory[name] = encoded
	end
	self.Changed:Fire()
end

function State:Read(name)
	local encoded
	if self._files then
		encoded = self:_readFile(name)
	else
		encoded = self._memory[name]
	end

	if not encoded then
		return nil
	end
	return HttpService:JSONDecode(encoded)
end

function State:Delete(name)
	local files = self._files
	if files then
		if files.remove then
			if self:_readFile(name) then
				files.remove(self:_path(name))
			end
		else
			files.write(self:_path(name), "")
		end
		self:_track(name, false)
	else
		self._memory[name] = nil
	end
	self.Changed:Fire()
end

function State:List()
	local names = {}
	local files = self._files

	if files and files.list then
		local suffix = "." .. self.Extension
		for _, path in files.list(self.Folder) do
			local file = string.match(path, "([^/\\]+)$")
			if string.sub(file, -#suffix) == suffix and string.sub(file, 1, 1) ~= "_" then
				local name = string.sub(file, 1, -#suffix - 1)
				if self:_readFile(name) then
					table.insert(names, name)
				end
			end
		end
	elseif files then
		names = self:_index()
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
