import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = ROOT / "src"
REQUIRE = re.compile(r"require\((script(?:\.\w+)*)\)")


def module_id(path: pathlib.Path) -> str:
    relative = path.relative_to(SRC).with_suffix("")
    parts = list(relative.parts)
    if parts[-1] == "init":
        parts.pop()
    return "/".join(parts)


def resolve(current: pathlib.Path, expression: str) -> str:
    node = current.parent if current.name == "init.lua" else current
    for part in expression.split(".")[1:]:
        if part == "Parent":
            node = node.parent
        else:
            node = node / part
    for candidate in (node.with_suffix(".lua"), node / "init.lua"):
        if candidate.is_file():
            return module_id(candidate)
    raise SystemExit(f"{current}: cannot resolve {expression}")


def bundle(entry_example: str | None) -> str:
    out = ["local __modules, __cache = {}, {}", "local function __require(id)",
           "\tlocal cached = __cache[id]", "\tif cached == nil then",
           "\t\tcached = __modules[id]()", "\t\t__cache[id] = cached", "\tend",
           "\treturn cached", "end", ""]

    for path in sorted(SRC.rglob("*.lua")):
        source = path.read_text(encoding="utf-8")
        source = REQUIRE.sub(lambda m: f'__require("{resolve(path, m.group(1))}")', source)
        body = "\n".join("\t" + line if line else "" for line in source.rstrip().split("\n"))
        out.append(f'__modules["{module_id(path)}"] = function()\n{body}\nend\n')

    if entry_example:
        example = (ROOT / "examples" / entry_example).read_text(encoding="utf-8")
        body = "\n".join("\t" + line if line else "" for line in example.rstrip().split("\n"))
        out.append(f"local __example = (function()\n{body}\nend)()\n")
        out.append('return __example(__require(""))')
    else:
        out.append('return __require("")')
    return "\n".join(out) + "\n"


if __name__ == "__main__":
    dist = ROOT / "dist"
    dist.mkdir(exist_ok=True)
    (dist / "kohaku.lua").write_text(bundle(None), encoding="utf-8", newline="\n")
    (dist / "reference.lua").write_text(bundle("Reference.lua"), encoding="utf-8", newline="\n")
    print("wrote", *(p.name for p in sorted(dist.glob("*.lua"))))
