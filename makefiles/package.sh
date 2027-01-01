#!/usr/bin/env bash
set -euo pipefail

source makefiles/_excludes.sh

PACKAGE_BRANCH="${PACKAGE_BRANCH:-master}"
case "$PACKAGE_BRANCH" in
    master) PACKAGE_TAG="${PACKAGE_TAG:-}" ;;
    dev) PACKAGE_TAG="${PACKAGE_TAG:--开发预览版}" ;;
    *) echo "ERROR: PACKAGE_BRANCH 只能是 master 或 dev" >&2; exit 1 ;;
esac

COMMIT_HASH="$(git rev-parse --verify "refs/heads/$PACKAGE_BRANCH")"
PACKAGE_REF="$COMMIT_HASH"
if [ "$PACKAGE_BRANCH" = dev ] && [ "$(git branch --show-current)" = dev ]; then
    PACKAGE_REF=""
    version_data="$(cat version.lua)"
else
    version_data="$(git show "$PACKAGE_REF:version.lua")"
fi
for file in _assets/all-desktop/fonts/SourceHanSans{CN-Medium.otf,-LICENSE.txt}; do
    if [ -n "$PACKAGE_REF" ]; then
        git cat-file -e "$PACKAGE_REF:$file" 2>/dev/null && continue
    elif [ -s "$file" ]; then
        continue
    fi
    echo "ERROR: $PACKAGE_BRANCH 缺少 $file，请更新目标分支后再打包。" >&2
    exit 1
done
current_id="$(awk -F'"' '/^[[:space:]]*id[[:space:]]*=/ {print $2; exit}' <<< "$version_data")"
if [ -z "$current_id" ]; then
    echo "ERROR: 无法读取 $PACKAGE_BRANCH 的 version.lua 版本号" >&2
    exit 1
fi
echo "Packaging $PACKAGE_BRANCH@$COMMIT_HASH (v$current_id)"
