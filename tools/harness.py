import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
import bundle

root = bundle.ROOT
indent = lambda text: "\n".join("\t\t" + line if line else "" for line in text.rstrip().split("\n"))
library = bundle.bundle(None)
example = (root / "examples" / "Reference.lua").read_text(encoding="utf-8")
out = f"""local env = getgenv()
if env.KohakuLibrary then
	pcall(function() env.KohakuLibrary:Unload() end)
end
local ok, result = xpcall(function()
	local Library = (function()
{indent(library)}
	end)()
	env.KohakuLibrary = Library
	local build = (function()
{indent(example)}
	end)()
	env.KohakuWindow = build(Library)
end, debug.traceback)
env.KohakuResult = ok and "ok" or tostring(result)
"""
target = pathlib.Path(sys.argv[1])
target.write_text(out, encoding="utf-8", newline="\n")
print(target)
