#!/usr/bin/env bash
RUNTIME_LIBS=(lua51.dll luajit.dll libluajit.so libluajit-5.1.so.2)

copy_windows_runtime() {
    if rg -aiq 'lua51\.dll|luajit\.dll' love_env/love.exe love_env/love.dll; then
        echo "请先将 love_env 更新为静态链接 LuaJIT 的 Release 引擎" >&2
        exit 1
    fi
    rsync -a "${RUNTIME_LIBS[@]/#/--exclude=/}" ./love_env/ "$1/"
}

sync_game_files() {
    rsync -a --ignore-missing-args --files-from="$1" --exclude-from=<(git check-ignore --stdin < "$1") \
        "${RUNTIME_LIBS[@]/#/--exclude=/}" ./ "$2/"
}

# 从 .gitignore 自动生成 rsync --exclude 参数
gitignore_excludes() {
    [ ! -f .gitignore ] && return
    while IFS= read -r line || [ -n "$line" ]; do
        case "$line" in
            '' | '#'*) continue ;;
        esac
        case "$line" in
            '!'*) continue ;;
        esac
        local skip=0
        for allow in "${GITIGNORE_ALLOW[@]}"; do
            if [ "$line" = "$allow" ]; then
                skip=1
                break
            fi
        done
        if [ "$skip" = "1" ]; then
            continue
        fi
        echo "--exclude=$line"
    done < .gitignore
    echo "--exclude=.git/"
    echo "--exclude=/_assets/all-desktop/fonts/msyh*.ttc"
    printf '%s\n' "${RUNTIME_LIBS[@]/#/--exclude=/}"
    for ex in "${MANUAL_EXCLUDES[@]}"; do
        echo "--exclude=$ex"
    done
}

release_lua_directories() {
    python3 -c 'import json, sys
with open(sys.argv[1]) as config:
    for task in json.load(config)["tasks"]:
        print(task["directory"])' "$1"
}

stage_package() (
    local dest="$1" tmp src=.
    local -a filters=()
    shift

    tmp="$(mktemp -d)"
    trap 'rm -rf "$tmp"' EXIT
    gitignore_excludes > "$tmp/filters"
    mapfile -t filters < "$tmp/filters"
    bash makefiles/gen_release_source_paths.sh "$COMMIT_HASH" | tr '\n' '\0' > "$tmp/exclude"

    if [ -n "$PACKAGE_REF" ]; then
        src="$tmp/branch"
        mkdir "$src"
        git archive "$PACKAGE_REF" | tar -xf - -C "$src"
        git ls-files -z --others --ignored --exclude-standard -- "${GITIGNORE_ALLOW[@]}" > "$tmp/local"
        rsync -a "$@" "${filters[@]}" --link-dest="$PWD" --from0 --files-from="$tmp/local" ./ "$dest/"
    fi

    rsync -a "$@" "${filters[@]}" --from0 --exclude-from="$tmp/exclude" "$src/" "$dest/"
    local font=all-desktop/fonts/SourceHanSansCN-Medium.otf digest
    if [ ! -s "$dest/_assets/all-desktop/fonts/SourceHanSans-LICENSE.txt" ]; then
        echo "ERROR: $PACKAGE_BRANCH 缺少思源黑体许可证。" >&2
        exit 1
    fi
    if ! digest="$(luajit scripts/assets/index.lua lookup "$font" "$dest/_assets/assets_index.bin" | cut -f3)" ||
        ! printf '%s  %s\n' "$digest" "$dest/_assets/$font" | sha256sum --check --status; then
        echo "ERROR: 思源黑体缺失或与 $PACKAGE_BRANCH 的资源索引不符，请检查 $font。" >&2
        exit 1
    fi
    if [ "$PACKAGE_BRANCH" = dev ]; then
        echo 'return {branch="dev"}' > "$dest/build_info.lua"
    fi
)

stage_desktop_package() {
    stage_package "$1"
    printf '%s\n' "$COMMIT_HASH" > "$1/current_version_commit_hash.txt"
    if [ "$PACKAGE_BRANCH" = master ]; then
        python3 makefiles/pack_scripts.py "$1"
    fi
}
