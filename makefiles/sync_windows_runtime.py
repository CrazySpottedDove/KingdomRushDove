from pathlib import Path
import sys
import tempfile
import zipfile


def plan_update(directory, files, changes):
    directory.mkdir(exist_ok=True)
    previous = {}
    for name, data in files.items():
        path = directory / name
        old = path.read_bytes() if path.exists() else None
        if old != data:
            changes[path] = (old, data)
        if name in ("love.exe", "love.dll") and old is not None:
            previous[name] = old
    return previous


def replace_file(path, data):
    if data is None:
        path.unlink()
        return
    tmp = tempfile.NamedTemporaryFile(dir=path.parent, delete=False)
    staged = Path(tmp.name)
    try:
        with tmp:
            tmp.write(data)
        staged.chmod(0o755 if path.suffix == ".exe" else 0o644)
        staged.replace(path)
    finally:
        staged.unlink(missing_ok=True)


engine = Path(sys.argv[1])
with zipfile.ZipFile(engine / "dist/release/windows.zip") as archive:
    names = archive.namelist()
    if not {"love.exe", "love.dll", "SDL3.dll", "OpenAL32.dll"} <= set(names):
        sys.exit("Windows Release 缺少必要的运行库")
    for name in names:
        if Path(name).name != name or not (name in ("love.exe", "license.txt") or name.lower().endswith(".dll")):
            sys.exit(f"Windows Release 包含意外文件 {name}")
    files = {name: archive.read(name) for name in names}

changes = {}
replaced = []
try:
    if sys.argv[2]:
        love = Path(sys.argv[2])
        if love.name.lower() != "love.exe" or not love.parent.is_dir():
            sys.exit(f"请检查 makefiles/.love_dir 中的安装路径 {love}")
        previous = plan_update(love.parent, files, changes)
        if len(previous) == 2 and any(love.parent / name in changes for name in previous):
            plan_update(engine / "build/startup-previous-windows", previous, changes)
    plan_update(Path("love_env"), files, changes)

    for path, (_, data) in changes.items():
        replace_file(path, data)
        replaced.append(path)
except OSError as error:
    for updated in reversed(replaced):
        replace_file(updated, changes[updated][0])
    sys.exit(f"无法同步 Windows Release，请确认游戏已退出且目录可写后重试。{error}")

if replaced:
    print("Windows Release 已同步。")
