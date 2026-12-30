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
    local dest="$1" ref="$2" tmp dirs dir
    local -a filters=() lua_paths=()
    shift 2

    tmp="$(mktemp -d)"
    trap 'rm -rf "$tmp"' EXIT
    gitignore_excludes > "$tmp/filters"
    mapfile -t filters < "$tmp/filters"
    bash makefiles/gen_release_source_paths.sh | tr '\n' '\0' > "$tmp/exclude"

    if [ -n "$ref" ]; then
        if git cat-file -e "$ref:makefiles/dlfmt_release_task.json" 2>/dev/null; then
            git show "$ref:makefiles/dlfmt_release_task.json" > "$tmp/release.json"
        else
            cp makefiles/dlfmt_release_task.json "$tmp/release.json"
        fi
        dirs="$(release_lua_directories "$tmp/release.json")"
        while IFS= read -r dir; do
            lua_paths+=(":(glob)$dir/**/*.lua")
        done <<< "$dirs"
        git ls-files -z -- "${lua_paths[@]}" | sed -z 's|^|/|' >> "$tmp/exclude"

        GIT_INDEX_FILE="$tmp/index" git read-tree "$ref"
        GIT_INDEX_FILE="$tmp/index" git ls-files -z -- "${lua_paths[@]}" > "$tmp/lua_paths"
        mkdir "$tmp/release"
        GIT_INDEX_FILE="$tmp/index" git checkout-index --prefix="$tmp/release/" -z --stdin < "$tmp/lua_paths"
        sed -z 's|^|/|' "$tmp/lua_paths" >> "$tmp/exclude"
    fi

    rsync -a "$@" "${filters[@]}" --from0 --exclude-from="$tmp/exclude" ./ "$dest/"
    if [ -n "$ref" ]; then
        rsync -a "$@" "${filters[@]}" "$tmp/release/" "$dest/"
    fi
)
