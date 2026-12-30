"""Pack the staged desktop player's Lua modules, preserving their virtual paths."""
from pathlib import Path
import sys
from zipfile import ZIP_DEFLATED, ZIP_STORED, ZipFile


def pack(stage):
    if (stage / ".git").exists() or stage.resolve() == Path(__file__).resolve().parents[1]:
        raise ValueError("Use a separate desktop release stage")
    roots = ("all", "all-desktop", "kr1", "kr1-desktop", "lib", "plugin", "dove_modules")
    paths = sorted(p for root in roots for p in (stage / root).rglob("*.lua") if p.is_file())
    if not paths or not (stage / "all/storage_io_generic.lua").is_file():
        raise ValueError("Incomplete desktop release stage")
    archive = stage / "scripts.zip"
    with ZipFile(archive, "x", allowZip64=False) as out:
        for path in paths:
            mode = ZIP_STORED if path.stat().st_size < 4096 else ZIP_DEFLATED
            out.write(path, path.relative_to(stage).as_posix(), compress_type=mode)
    with ZipFile(archive) as result:
        bad = result.testzip()
        if bad:
            raise ValueError(f"Corrupt script: {bad}")
    for path in paths:
        path.unlink()
    entries = ", ".join(f'["{root}"]=true' for root in roots)
    (stage / "build_info.lua").write_text(
        'return {branch="master", script_roots={' + entries + '}}\n', encoding="utf-8"
    )
    print(f"scripts.zip: {len(paths)} Lua files, {archive.stat().st_size:,} bytes")


if __name__ == "__main__":
    pack(Path(sys.argv[1]))
