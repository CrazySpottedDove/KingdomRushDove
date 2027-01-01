#!/bin/bash
# 将开发分支投影为 master：压缩发布用 Lua，剔除已有编译产物的源码
# （源码清单由 makefiles/gen_release_source_paths.sh 生成）。
#
# 采用 git read-tree 快照而非 merge：因为 merge 会把开发分支的源码重新带回 master，
# 且下次合并会产生大量 delete/modify 冲突。master 因此不与开发分支共享合并历史，
# 只保留线性快照提交，保证服务端的 git pull 仍是 fast-forward。
#
# 提交信息对齐：打包时把“上次已投影的开发提交”之后的每条开发提交各自投影成
# master 上的一条提交，提交信息/作者/作者日期与开发分支完全一致；只有源码改动
# 的提交会生成树相同的空提交，保证信息不丢。
set -euo pipefail

REINSTALL="${REINSTALL-0}"
case "$REINSTALL" in
	0|1) ;;
	*) echo "错误: REINSTALL 只能是 0 或 1。" >&2; exit 1 ;;
esac

cd "$(git rev-parse --show-toplevel)"

# 源分支：优先环境变量，其次 makefiles/.branch，最后回退 dev
SOURCE_BRANCH="${SOURCE_BRANCH:-$(cat makefiles/.branch 2>/dev/null || true)}"
if [ -z "$SOURCE_BRANCH" ] || ! git show-ref --verify --quiet "refs/heads/$SOURCE_BRANCH"; then
	SOURCE_BRANCH="dev"
fi

REPO_ROOT="$PWD"
REPO_GIT_DIR="$(git rev-parse --absolute-git-dir)"
source makefiles/_excludes.sh
RELEASE_CONFIG="$REPO_ROOT/makefiles/dlfmt_release_task.json"
TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "$TMP_ROOT"' EXIT
MANIFEST_TMP="$TMP_ROOT/source_paths"
TMP_INDEX="$TMP_ROOT/index"
MASTER_HEAD="$(git rev-parse --verify refs/heads/master)"
MASTER_TREE="$(git rev-parse "$MASTER_HEAD^{tree}")"
MASTER_PROJECTION="$MASTER_HEAD"
MASTER_REINSTALL="$(git log -1 --format='%(trailers:key=KRD-Reinstall,valueonly)' "$MASTER_HEAD")"
if [ "$MASTER_REINSTALL" = true ]; then
	MASTER_PROJECTION="$(git rev-parse "$MASTER_HEAD^")"
fi
SOURCE_HEAD="$(git rev-parse --verify "refs/heads/$SOURCE_BRANCH")"
if git cat-file -e "$SOURCE_HEAD:makefiles/dlfmt_release_task.json" 2>/dev/null; then
	RELEASE_CONFIG="$TMP_ROOT/release.json"
	git show "$SOURCE_HEAD:makefiles/dlfmt_release_task.json" > "$RELEASE_CONFIG"
fi
BASE_CONFIG="$RELEASE_CONFIG"
if git cat-file -e "$MASTER_HEAD:makefiles/dlfmt_release_task.json" 2>/dev/null; then
	BASE_CONFIG="$TMP_ROOT/previous-release.json"
	git show "$MASTER_HEAD:makefiles/dlfmt_release_task.json" > "$BASE_CONFIG"
fi
BASE_DIRS="$(release_lua_directories "$BASE_CONFIG")"
BASE_EXCLUDES=()
while IFS= read -r dir; do
	BASE_EXCLUDES+=(":(exclude,glob)$dir/**/*.lua")
done <<< "$BASE_DIRS"

if git worktree list --porcelain | rg -Fx 'branch refs/heads/master' >/dev/null; then
	echo "错误: 请先退出已检出 master 的工作区。" >&2
	exit 1
fi

echo "源分支: $SOURCE_BRANCH"
git push origin "$SOURCE_HEAD:refs/heads/$SOURCE_BRANCH"

projection_tree() (
	set -e
	local ref="$1" config="$2" stage dirs dir
	local -a paths=()
	export GIT_INDEX_FILE="$TMP_INDEX"

	git read-tree --empty || return
	git read-tree "$ref" || return
	bash makefiles/gen_release_source_paths.sh "$ref" > "$MANIFEST_TMP" || return
	if [ -s "$MANIFEST_TMP" ]; then
		git update-index --force-remove --stdin < "$MANIFEST_TMP" || return
	fi

	if [ -n "$config" ]; then
		dirs="$(release_lua_directories "$config")" || return
		while IFS= read -r dir; do
			paths+=(":(glob)$dir/**/*.lua")
		done <<< "$dirs"
		git ls-files -z -- "${paths[@]}" > "$TMP_ROOT/lua_paths" || return
		if [ -s "$TMP_ROOT/lua_paths" ]; then
			stage="$(mktemp -d "$TMP_ROOT/stage.XXXXXX")" || return
			while IFS= read -r dir; do
				mkdir -p "$stage/$dir" || return
			done <<< "$dirs"
			git checkout-index --prefix="$stage/" -z --stdin < "$TMP_ROOT/lua_paths" || return
			(cd "$stage" && dlfmt --json-task "$config") >&2 || return
			(cd "$stage" && git --git-dir="$REPO_GIT_DIR" --work-tree=. --literal-pathspecs add \
				--pathspec-from-file="$TMP_ROOT/lua_paths" --pathspec-file-nul) || return
			rm -rf "$stage" || return
		fi
	fi

	git write-tree
)

matches_projection() {
	local commit="$1" tree
	tree="$(projection_tree "$commit" "")" || return 2
	if [ "$tree" = "$MASTER_TREE" ]; then
		return
	fi
	if git diff --quiet "$tree" "$MASTER_TREE" -- . "${BASE_EXCLUDES[@]}"; then
		tree="$(projection_tree "$commit" "$BASE_CONFIG")" || return 2
		[ "$tree" = "$MASTER_TREE" ]
	else
		return 1
	fi
}

resolve_base_commit() {
	local master_subject master_date commit subject date checked
	local -a candidates=()

	if git merge-base --is-ancestor "$MASTER_PROJECTION" "$SOURCE_HEAD"; then
		printf '%s\n' "$MASTER_PROJECTION"
		return
	fi

	master_subject="$(git log -1 --format=%s "$MASTER_PROJECTION")"
	master_date="$(git log -1 --format=%aI "$MASTER_PROJECTION")"

	while IFS=$'\t' read -r commit date subject; do
		if [ "$subject" = "$master_subject" ]; then
			if [ "$date" = "$master_date" ]; then
				if matches_projection "$commit"; then
					printf '%s\n' "$commit"
					return
				elif [ "$?" -ne 1 ]; then
					return 1
				fi
			else
				candidates+=("$commit")
			fi
		fi
	done < <(git log --format=$'%H\t%aI\t%s' "$SOURCE_HEAD")

	for commit in "${candidates[@]}"; do
		if matches_projection "$commit"; then
			printf '%s\n' "$commit"
			return
		elif [ "$?" -ne 1 ]; then
			return 1
		fi
	done

	checked=0
	while IFS= read -r commit; do
		checked=$((checked + 1))
		if [ "$checked" -gt 300 ]; then
			break
		fi
		if matches_projection "$commit"; then
			printf '%s\n' "$commit"
			return
		elif [ "$?" -ne 1 ]; then
			return 1
		fi
	done < <(git rev-list "$SOURCE_HEAD")

	return 1
}

if ! BASE_COMMIT="$(resolve_base_commit)"; then
	echo "错误: 无法确定 master HEAD 对应的源分支提交。" >&2
	echo "      master HEAD: $(git log -1 --format='%h %s' "$MASTER_HEAD")" >&2
	exit 1
fi

echo "上次已投影的开发提交: $(git log -1 --format='%h %s' "$BASE_COMMIT")"

BASE_TREE="$(projection_tree "$BASE_COMMIT" "$RELEASE_CONFIG")"
REPLAY_LIST="$(git rev-list --reverse --topo-order "$BASE_COMMIT..$SOURCE_HEAD")"
if [ "$BASE_TREE" != "$MASTER_TREE" ]; then
	REPLAY_LIST="$BASE_COMMIT"$'\n'"$REPLAY_LIST"
fi

NEXT_HEAD="$MASTER_HEAD"
REPLAY_COUNT=0
while IFS= read -r commit; do
	[ -n "$commit" ] || continue

	if [ "$commit" = "$BASE_COMMIT" ]; then
		tree="$BASE_TREE"
	else
		tree="$(projection_tree "$commit" "$RELEASE_CONFIG")"
	fi

	NEXT_HEAD="$(git cat-file commit "$commit" | sed '1,/^$/d' | \
		GIT_AUTHOR_NAME="$(git show -s --format=%an "$commit")" \
		GIT_AUTHOR_EMAIL="$(git show -s --format=%ae "$commit")" \
		GIT_AUTHOR_DATE="$(git show -s --format=%aI "$commit")" \
		git commit-tree "$tree" -p "$NEXT_HEAD")"
	REPLAY_COUNT=$((REPLAY_COUNT + 1))
done <<< "$REPLAY_LIST"

if [ "$REINSTALL" = 1 ] && { [ "$REPLAY_COUNT" -gt 0 ] || [ "$MASTER_REINSTALL" != true ]; }; then
	NEXT_HEAD="$(git commit-tree "$NEXT_HEAD^{tree}" -p "$NEXT_HEAD" \
		-m 'release: 需要重新安装游戏本体' -m 'KRD-Reinstall: true')"
	echo "已标记 $NEXT_HEAD 需要重新安装游戏本体。"
fi

git update-ref refs/heads/master "$NEXT_HEAD" "$MASTER_HEAD"
if [ "$NEXT_HEAD" = "$MASTER_HEAD" ]; then
	echo "master 已与 $SOURCE_BRANCH 对齐，无需新增提交。"
elif [ "$REPLAY_COUNT" -gt 0 ]; then
	echo "master 已追加 $REPLAY_COUNT 条投影提交（提交信息/作者/日期与 $SOURCE_BRANCH 一致）。"
fi
