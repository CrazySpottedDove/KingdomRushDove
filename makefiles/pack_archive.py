"""Build release archives atomically, reusing compressed data from earlier builds."""
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory


def digest(path):
    hasher = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            hasher.update(block)
    return hasher.hexdigest()


def compress(root, target, names, base=None):
    is_zip = target.suffix != ".7z"
    options = ["-tzip", "-mm=Deflate"] if is_zip else ["-t7z", "-m0=LZMA2:c=16m"]
    workers = min(os.cpu_count() or 1, 12 if is_zip else 24)
    threads = os.environ.get("PACK_THREADS", str(workers))
    with TemporaryDirectory(dir=target.parent) as tmp:
        out = Path(tmp) / ("out.zip" if is_zip else "out.7z")
        listing = Path(tmp) / "files"
        listing.write_text("".join(f"{name}\n" for name in sorted(names)), encoding="utf-8")
        # Preserve unlisted entries and replace every listed file, even with equal timestamps.
        args = ["a", out] if base is None else ["u", base, "-u-", f"-up1q1r2x2y2z2w2!{out}"]
        subprocess.run(["7z", *args, *options, "-mx5", f"-mmt={threads}", "-spd",
                        "-scsUTF-8", f"@{listing}"], cwd=root, check=True)
        out.replace(target)


def pack(root, output, cache):
    # The installer embeds a single solid 7z. Keep its large asset blocks separate
    # from the scripts and runtime so changing a script never recompresses them.
    installer = output.suffix == ".7z"
    archive = cache.with_suffix(".7z") if installer else output
    manifest = cache.with_suffix(".json")
    files = {p.relative_to(root).as_posix(): p for p in root.rglob("*") if p.is_file()}
    if not files or any("\n" in n or "\r" in n for n in files):
        raise ValueError("Invalid release file list")
    inputs = {name: [path.stat().st_mode, digest(path)] for name, path in files.items()
              if not installer or name.startswith("KingdomRushDove/_assets/")}
    if not inputs:
        raise ValueError("No assets to pack")
    previous = {}
    if manifest.is_file() and archive.is_file():
        try:
            state = json.loads(manifest.read_text())
        except (ValueError, OSError):
            state = {}
        if isinstance(state, dict) and state.get("digest") == digest(archive):
            previous = state["files"]
    if previous != inputs:
        changed = inputs.keys()
        base = None
        # A deletion needs a fresh archive so obsolete assets cannot survive.
        if not installer and previous and previous.keys() <= inputs.keys():
            changed = [n for n in inputs if inputs[n] != previous.get(n)]
            base = archive
        print(f"Compressing {len(changed)}/{len(inputs)} files -> {archive.name}", flush=True)
        compress(root, archive, changed, base)
        state = {"digest": digest(archive), "files": inputs}
        tmp = manifest.with_suffix(".tmp")
        tmp.write_text(json.dumps(state))
        tmp.replace(manifest)
    else:
        print(f"Reusing {archive.name}", flush=True)
    if installer:
        compress(root, output, files.keys() - inputs.keys(), archive)


if __name__ == "__main__":
    pack(*(Path(arg).absolute() for arg in sys.argv[1:]))
