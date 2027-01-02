#!/usr/bin/env bash
set -euo pipefail

# 依赖检查
if ! command -v 7z >/dev/null 2>&1; then
    echo "ERROR: 7z not found" >&2
    exit 1
fi
if ! command -v rsync >/dev/null 2>&1; then
    echo "ERROR: rsync not found" >&2
    exit 1
fi

# 选择 ImageMagick 命令：优先 magick，再用 convert
if command -v magick >/dev/null 2>&1; then
    IM_CMD="magick"
elif command -v convert >/dev/null 2>&1; then
    IM_CMD="convert"
else
    echo "ERROR: ImageMagick (magick/convert) not found" >&2
    exit 1
fi

# 检查 astcenc 是否可用
if ! command -v astcenc >/dev/null 2>&1; then
    echo "ERROR: astcenc not found, required for Android build" >&2
    exit 1
fi

# 安卓包音频压缩（只影响打包产物，不改动仓库源资源）
AUDIO_COMPRESS_MODE="${AUDIO_COMPRESS_MODE:-1}"
if [ "$AUDIO_COMPRESS_MODE" = "1" ]; then
    if ! command -v ffmpeg >/dev/null 2>&1; then
        echo "ERROR: ffmpeg not found, required for AUDIO_COMPRESS_MODE=1" >&2
        exit 1
    fi
    if ! command -v ffprobe >/dev/null 2>&1; then
        echo "ERROR: ffprobe not found, required for AUDIO_COMPRESS_MODE=1" >&2
        exit 1
    fi
fi

source makefiles/package.sh

# 并行任务数（可通过环境变量 JOBS 调整）
JOBS=${JOBS:-$(nproc 2>/dev/null || echo 4)}

DDS_ASSETS_DIR="./_assets/kr1-desktop/images/fullhd"
mkdir -p ".versions"

# 把 .versions 转化成绝对目录
VERSION_DIR="$(cd .versions && pwd)"

tiers=(hd)
for arg in "$@"; do
    case "$arg" in
        all) tiers=(sd hd uhd) ;;
        sd|hd|uhd) tiers=("$arg") ;;
    esac
done

# 打包新版本前，删除 .versions 下旧版本的安卓包（含超清/高清/普清），保留当前版本
source makefiles/cleanup_old_versions.sh
cleanup_old_packages "$current_id" \
    ".versions/王国保卫战Dove版-v*安卓手机端*.zip" \
    ".versions/王国保卫战Dove版-v*安卓手机端*.apk"

ENGINE_DIR="${KRD_ENGINE_DIR:-$HOME/CrazySpottedDove/KingdomRushDove-Love2d}"
SIGNING="${KRD_ANDROID_SIGNING:-$HOME/.config/KingdomRushDove/android-signing.properties}"
# 自动生成安卓 versionCode / versionName（单调递增，防止覆盖安装被系统拒绝）
compute_version_code() {
	local vid="$1" major minor patch build

	if [[ "$vid" =~ ^([0-9]+)\.([0-9]+)\.([0-9]+)\.([0-9]+)$ ]]; then
		major=${BASH_REMATCH[1]}
		minor=${BASH_REMATCH[2]}
		patch=${BASH_REMATCH[3]}
		build=${BASH_REMATCH[4]}
		echo $((major * 1000000 + minor * 10000 + patch * 100 + build))
	else
		date +%s
	fi
}

if [[ "$current_id" == *"."* ]]; then
	version_code="$(compute_version_code "$current_id")"
else
	version_code="$(date +%s)"
fi

if [ ! -f "$SIGNING" ]; then
    echo "Missing Android signing properties at $SIGNING" >&2
    exit 1
fi

pack_tmp_root=$(mktemp -d "$VERSION_DIR/_pack_android.XXXXXXXX")
trap 'rm -rf "$pack_tmp_root"' EXIT
stage_dir="$pack_tmp_root/stage"
mkdir -p "$stage_dir"

# .gitignore 中这些条目是游戏必需的资源，不要排除
GITIGNORE_ALLOW=(
    "_assets/all-desktop/cursors"
    "_assets/all-desktop/fonts/*"
    "_assets/kr1-desktop/icons"
    "_assets/kr1-desktop/images/fullhd/*.abin"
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
# .gitignore 之外也要排除的（手写维护）
MANUAL_EXCLUDES=(
    "*.dds"
    "*.exe"
    "run.bat"
    "launch.bat"
    "存档位置.lnk"
    "docs/*"
    "Makefile"
    "makefiles/*"
    "scripts/*"
    "dlfmt_task.json"
    "README.md"
    "current_version_commit_hash.txt"
    ".gitignore"
    "游玩必读说明，务必阅读.url"
    "_assets/tmp_download/*"
    "lldebugger.lua"
    "kr1/data/game_animations.lua"
    "_assets/kr1-desktop/images/fullhd/*.lua"
    "_assets/kr1-desktop/images/fullhd/*.bin"
    "_assets/kr1-desktop/images/fullhd/*.png"
)
if [ "$AUDIO_COMPRESS_MODE" = "1" ]; then
    # 音频将由压缩步骤单独写入 staging，避免先拷贝原始 ogg。
    MANUAL_EXCLUDES+=("_assets/kr1-desktop/sounds/files/*.ogg")
fi
stage_package "$stage_dir" \
    --include="_assets/kr1-desktop/images/fullhd/*.abin"

ASTC_EFFORT="-verythorough"
export JOBS IM_CMD ASTC_EFFORT ASTC_BLOCK_BG ASTC_BLOCK_OTHER
previous_audio=""
for TIER in "${tiers[@]}"; do
    case "$TIER" in
        sd)
            TIER_NAME="普清版"
            RESIZE_IMAGES=1
            ASTC_BLOCK_OTHER="8x8"
            ASTC_BLOCK_BG="10x10"
            CACHE_DIR=".versions/.android_image_cache"
            AUDIO_CACHE_DIR=".versions/.android_audio_cache"
            ;;
        uhd)
            TIER_NAME="超清版"
            RESIZE_IMAGES=0
            ASTC_BLOCK_OTHER="6x6"
            ASTC_BLOCK_BG="8x8"
            CACHE_DIR=".versions/.android_image_cache_uhd"
            AUDIO_CACHE_DIR=".versions/.android_audio_cache_hd"
            ;;
        *)
            TIER_NAME="高清版"
            RESIZE_IMAGES=0
            ASTC_BLOCK_OTHER="8x8"
            ASTC_BLOCK_BG="10x10"
            CACHE_DIR=".versions/.android_image_cache_hd"
            AUDIO_CACHE_DIR=".versions/.android_audio_cache_hd"
            ;;
    esac

    OUTPUT_FINAL=$VERSION_DIR/王国保卫战Dove版-v${current_id}${PACKAGE_TAG}-安卓手机端-${TIER_NAME}.apk
    CACHE_KEY="resize=${RESIZE_IMAGES}|strip=1|astc=1|tool=$IM_CMD|pngsrc=1|astc_bg=${ASTC_BLOCK_BG}|astc_def=${ASTC_BLOCK_OTHER}|effort=${ASTC_EFFORT}"
    echo "Android tier: ${TIER_NAME} (resize=${RESIZE_IMAGES}, astc=${ASTC_BLOCK_OTHER}/bg ${ASTC_BLOCK_BG}, effort=${ASTC_EFFORT})"

    CACHE_KEY_FILE="$CACHE_DIR/.cache_key"
    mkdir -p "$CACHE_DIR"
    if [ ! -f "$CACHE_KEY_FILE" ] || [ "$(cat "$CACHE_KEY_FILE" 2>/dev/null || true)" != "$CACHE_KEY" ]; then
        echo "Cache key changed, rebuilding image cache..."
        rm -rf "$CACHE_DIR"
        mkdir -p "$CACHE_DIR"
        printf "%s" "$CACHE_KEY" > "$CACHE_KEY_FILE"
    fi

    resize_map=""
    if [ "$RESIZE_IMAGES" = 1 ]; then
        resize_map="$pack_tmp_root/resize_map.txt"
        lua makefiles/analyze_image_sizes.lua "$resize_map"
    fi
    python3 makefiles/process_android_images.py "$DDS_ASSETS_DIR" "$stage_dir" "$CACHE_DIR" "$resize_map"

    if [[ "$AUDIO_COMPRESS_MODE" = 1 && "$previous_audio" != "$AUDIO_CACHE_DIR" ]]; then
        AUDIO_CACHE_DIR="$AUDIO_CACHE_DIR" bash makefiles/process_android_audio.sh "$stage_dir"
        previous_audio="$AUDIO_CACHE_DIR"
    fi

    cache="$VERSION_DIR/.android_${PACKAGE_BRANCH}_$TIER"
    LOVE_FILE="$cache.love"
    python3 makefiles/pack_archive.py "$stage_dir" "$LOVE_FILE" "$cache"
    ln -f "$LOVE_FILE" "$VERSION_DIR/game.love"
    python3 "$ENGINE_DIR/build.py" android --game "$LOVE_FILE" --release -j "$JOBS" \
        --signing "$SIGNING" --version-code "$version_code" --version-name "$current_id"
    cp "$ENGINE_DIR/dist/release/android/app-embed-noRecord-release.apk" "$OUTPUT_FINAL"
done
