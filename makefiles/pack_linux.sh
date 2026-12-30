#!/usr/bin/env bash
set -euo pipefail

VERSION_FILE="./version.lua"
# 可通过 VERSION_FILE 环境变量指定版本文件（可选）
# VERSION_FILE=${VERSION_FILE:-}

if [ -n "${VERSION_FILE:-}" ] && [ -f "$VERSION_FILE" ]; then
    # 仅匹配行首的 `id = "..."`，避免匹配到 bundle_id
    current_id=$(awk -F'"' '/^[[:space:]]*id[[:space:]]*=/ {print $2; exit}' "$VERSION_FILE")
    current_id=${current_id:-$(date +%s)}
else
    current_id=$(date +%s)
fi

echo "Current version id: $current_id"

mkdir -p ".versions"
ARCHIVE_DIR=".versions/王国保卫战Dove版-v${current_id}-Linux电脑端.zip"
TOPDIR="$(basename "$ARCHIVE_DIR" .zip)"  # love_env 改名为这个

QUICK_MODE=0
NO_UPLOAD_MODE=0
for arg in "$@"; do
    case "$arg" in
        quick) QUICK_MODE=1 ;;
        no-upload) NO_UPLOAD_MODE=1 ;;
    esac
done

# 打包新版本前，删除 .versions 下旧版本的 Linux 包，保留当前版本
source makefiles/cleanup_old_versions.sh
cleanup_old_packages "$current_id" ".versions/王国保卫战Dove版-v*Linux电脑端*.zip"

# 依赖检查
if ! command -v 7z >/dev/null 2>&1; then
    echo "ERROR: 7z not found" >&2
    exit 1
fi
if ! command -v rsync >/dev/null 2>&1; then
    echo "ERROR: rsync not found" >&2
    exit 1
fi

ENGINE_DIR="${KRD_ENGINE_DIR:-$HOME/CrazySpottedDove/KingdomRushDove-Love2d}"
python3 "$ENGINE_DIR/build.py" linux --release -j "${JOBS:-8}"

# 临时打包目录（舞台目录）
STAGE_DIR=".versions/_pack_tmp_${current_id}"
rm -rf "$STAGE_DIR"
mkdir -p "$STAGE_DIR"

# 将项目内容复制到 love_env/KingdomRushDove 目录
DEST_DIR="$STAGE_DIR/$TOPDIR/KingdomRushDove"
mkdir -p "$DEST_DIR"
tar -xzf "$ENGINE_DIR/dist/release/linux.tar.gz" -C "$STAGE_DIR/$TOPDIR"
cat > "$STAGE_DIR/$TOPDIR/run.sh" <<'EOF'
#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/KingdomRushDove"
exec ../bin/love . "$@"
EOF
chmod +x "$STAGE_DIR/$TOPDIR/run.sh"

# 复制项目根目录到 DEST_DIR（自动从 .gitignore 生成排除列表）
source makefiles/_excludes.sh
GITIGNORE_ALLOW=(
    "_assets/all-desktop/cursors"
    "_assets/all-desktop/fonts"
    "_assets/kr1-desktop/icons"
    "_assets/kr1-desktop/images/fullhd/*.png"
    "_assets/kr1-desktop/images/fullhd/*.dds"
    "_assets/kr1-desktop/sounds/files"
    "_assets/kr1-desktop/strings/de.lua"
    "_assets/kr1-desktop/strings/en.lua"
    "_assets/kr1-desktop/strings/es.lua"
    "_assets/kr1-desktop/strings/fr.lua"
    "_assets/kr1-desktop/strings/it.lua"
    "_assets/kr1-desktop/strings/ja.lua"
    "_assets/kr1-desktop/strings/ko.lua"
    "_assets/kr1-desktop/strings/pt.lua"
    "_assets/kr1-desktop/strings/ru.lua"
    "_assets/kr1-desktop/strings/zh-Hant.lua"
)
MANUAL_EXCLUDES=(
    "run.bat"
    "launch.bat"
    "存档位置.lnk"
    "all/librender_sort.dll"
)
COMMIT_HASH="$(git rev-parse --verify master)"
stage_package "$DEST_DIR" "$COMMIT_HASH"
python3 makefiles/pack_scripts.py "$DEST_DIR"
printf '%s\n' "$COMMIT_HASH" > "$DEST_DIR/current_version_commit_hash.txt"

echo "Creating archive -> $ARCHIVE_DIR"
(
    cd "$STAGE_DIR"
    7z a -tzip -mx9 -mmt=on package.zip "$TOPDIR" >/dev/null
    mv package.zip "../$(basename "$ARCHIVE_DIR")"
)

# 移回到 .versions 下的最终 zip（cd 子shell里已写到 .versions）
# 确保归档位于 ARCHIVE_DIR（相对路径已经正确）
# 清理临时目录
rm -rf "$STAGE_DIR"

echo "Packed -> $ARCHIVE_DIR"

if [ "$NO_UPLOAD_MODE" = "1" ]; then
    echo "Build complete, skipping upload as per argument."
    exit 0
fi

# 如果传入了参数 quick，则使用内网 scp 传输
# if [ "$QUICK_MODE" = "1" ]; then
#     scp -P 60001 "$ARCHIVE_DIR" dove@10.112.99.5:/srv/files/王国保卫战Dove版-Linux端/
# else
#     scp -P 60001 "$ARCHIVE_DIR" dove@krdovedownload6.crazyspotteddove.top:/srv/files/王国保卫战Dove版-Linux端/
# fi
