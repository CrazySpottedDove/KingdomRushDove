"""Stage only current Android textures. Run the encoders only on cache misses."""
from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory


def source_for(dds):
    png = Path("assets/images") / dds.with_suffix(".png").name
    if png.is_file():
        with dds.open("rb") as stream:
            stream.seek(12)
            height, width = struct.unpack("<II", stream.read(8))
        with png.open("rb") as stream:
            stream.seek(16)
            if struct.unpack(">II", stream.read(8)) == (width, height):
                return png
    return dds


def stage_images(root, stage, cache, resize_file):
    sizes = {}
    if resize_file:
        for line in Path(resize_file).read_text().splitlines():
            name, value = line.rsplit("=", 1)
            sizes[name] = value == "1"
    textures = {p.with_suffix(".astc"): p for p in root.rglob("*.dds")}
    textures.update({p.with_suffix(".astc"): p for p in root.rglob("*.png")})
    pending = []

    for name, original in textures.items():
        source = source_for(original) if original.suffix == ".dds" else original
        cached = cache / name
        if not cached.is_file() or cached.stat().st_mtime_ns <= source.stat().st_mtime_ns:
            pending.append((source, original, cached))

    def encode(job):
        source, original, cached = job
        cached.parent.mkdir(parents=True, exist_ok=True)
        bg = "_bg" in original.stem or "-bg" in original.stem
        block = os.environ["ASTC_BLOCK_BG" if bg else "ASTC_BLOCK_OTHER"]
        with TemporaryDirectory(dir=cached.parent) as tmp:
            output = Path(tmp) / "image.astc"
            if original.suffix == ".dds":
                png = Path(tmp) / "image.png"
                resize = ["-resize", "50%"] if sizes.get(original.name) else []
                subprocess.run([os.environ["IM_CMD"], source, *resize, "-strip", png], check=True)
                source = png
            subprocess.run(["astcenc", "-cs", source, output, block, os.environ["ASTC_EFFORT"],
                            "-silent"], check=True)
            output.replace(cached)

    print(f"[IMAGE] Encoding {len(pending)}/{len(textures)} textures", flush=True)
    with ThreadPoolExecutor(max_workers=int(os.environ["JOBS"])) as pool:
        list(pool.map(encode, pending))
    for name in textures:
        dest = stage / name
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.unlink(missing_ok=True)
        os.link(cache / name, dest)


if __name__ == "__main__":
    stage_images(Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3]), sys.argv[4])
