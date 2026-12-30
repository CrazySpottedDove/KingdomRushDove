MAKE_FILE_DIR:=makefiles
KRD_ENGINE_DIR ?= $(HOME)/CrazySpottedDove/KingdomRushDove-Love2d
WINDOWS_DIR:=$(file <$(MAKE_FILE_DIR)/.windows_kr_dove_dir)
LOVE:=$(file <$(MAKE_FILE_DIR)/.love_dir)
WINDOWS_DIR_WIN=$(shell wslpath -w "$(WINDOWS_DIR)")
MAIN_VERSION_COMMIT_HASH_FILE := $(MAKE_FILE_DIR)/.main_version_commit_hash
CURRENT_ID=$(shell awk -F'"' '/version\.id[ ]*=/ {print $$2}' "./version.lua" | head -n 1)
.PHONY: all debug package repackage sync branch master index main_version_jump check-text organize_strings version_check android windows dev-windows dev-installer publish publish_retry compile compile_animations compile_atlas compile_exos compile_exos_check assets-commit assets-checkout
.PHONY: sync-engine sync-full windows_quick installer installer_quick installer_build

all: sync
	cd "$(WINDOWS_DIR)" && "$(LOVE)" "$(WINDOWS_DIR_WIN)"

sync-engine:
	@$(MAKE) -C "$(KRD_ENGINE_DIR)" windows RELEASE=1
	@flock "$(KRD_ENGINE_DIR)/build/windows.lock" python3 $(MAKE_FILE_DIR)/sync_windows_runtime.py "$(KRD_ENGINE_DIR)" "$(LOVE)"

sync sync-full: _examine_dir_map sync-engine
windows dev-windows dev-installer windows_quick installer installer_quick installer_build publish: sync-engine

_examine_dir_map:
	@if [ ! -d "$(WINDOWS_DIR)" ]; then \
		echo "错误: 目录 $(WINDOWS_DIR) 不存在，请创建该目录或修改 .windows_kr_dove_dir 文件中的路径。"; \
		exit 1; \
	fi
	@if [ -z "$(LOVE)" ]; then \
		echo "请在 makefiles/.love_dir 中填写 Windows 版 love.exe 的路径。"; \
		exit 1; \
	fi

changelog:
	@luajit scripts/gen_changelog.lua

# 检查 scripts/version_tasks.lua 中到期的版本任务。
version_check:
	@luajit ./scripts/check_version_tasks.lua

# 替代 git commit，自动将本次提交记入更新日志。
# 用法: make commit msg="feat: 新增某某功能"
commit:
	@bash scripts/git-commit.sh -m "$(msg)"
# sync 目标只在开发者游戏放在 windows 上，但是代码开发在 linux 上时作为同步代码资源脚本来使用
sync:
	@bash $(MAKE_FILE_DIR)/sync.sh "$(WINDOWS_DIR)"

sync-full:
	@bash $(MAKE_FILE_DIR)/sync-full.sh "$(WINDOWS_DIR)"

debug: sync
	cd "$(WINDOWS_DIR)" && "$(LOVE)" "$(WINDOWS_DIR_WIN)" debug


# 用于发布小的版本更新，使得更新器端可以在 master 分支上检查到最新更新
# master 由 master.sh 生成，包含压缩后的发布 Lua 和编译产物
# 每次打包会把 dev 上未投影的提交逐条投影，提交信息/作者/日期与 dev 一致
package:
# 	@bash $(MAKE_FILE_DIR)/package.sh
# 	git add .
# 	git commit -m "UPDATE VERSION COMMIT HASH"
	@bash $(MAKE_FILE_DIR)/master.sh
	@if ping -c 1 -W 1 10.112.99.5 > /dev/null 2>&1; then \
		echo "内网，使用 IPv4 直连"; \
		git push ssh://dove@10.112.99.5:60001/srv/git/KingdomRushDove.git master; \
	else \
		echo "外网，使用域名(IPv6)"; \
		git push server master; \
	fi
	git push origin master
# 	git push gitee master

branch:
	@bash $(MAKE_FILE_DIR)/branch.sh

master:
	@bash $(MAKE_FILE_DIR)/master.sh

# 建立运行时资源索引；assets/ 只是 PNG 存档，没有索引
index:
	@luajit scripts/assets/index.lua build-runtime

# 在 assets 仓库提交，提交信息为主仓库 commit hash
assets-commit:
	@luajit scripts/assets/repo.lua commit "$(shell git rev-parse HEAD)"

assets-checkout:
	@luajit scripts/assets/repo.lua checkout "$(main)"

# deprecated
# main_version_jump: sync
# 	git rev-parse HEAD > $(MAIN_VERSION_COMMIT_HASH_FILE)

android:
	@bash $(MAKE_FILE_DIR)/package.sh
	JOBS=8 bash $(MAKE_FILE_DIR)/pack_android.sh sd
	JOBS=8 bash $(MAKE_FILE_DIR)/pack_android.sh hd
	JOBS=8 bash $(MAKE_FILE_DIR)/pack_android.sh uhd

windows:
	@bash $(MAKE_FILE_DIR)/package.sh
	bash $(MAKE_FILE_DIR)/pack_windows.sh

dev-windows:
	@bash $(MAKE_FILE_DIR)/package.sh
	PACKAGE_BRANCH=dev PACKAGE_TAG=-开发预览版 bash $(MAKE_FILE_DIR)/pack_windows.sh

dev-installer:
	@bash $(MAKE_FILE_DIR)/package.sh
	PACKAGE_BRANCH=dev PACKAGE_TAG=-开发预览版 bash $(MAKE_FILE_DIR)/pack_windows_installer.sh

linux:
	@bash $(MAKE_FILE_DIR)/package.sh
	bash $(MAKE_FILE_DIR)/pack_linux.sh

windows_quick:
	@bash $(MAKE_FILE_DIR)/package.sh
	bash $(MAKE_FILE_DIR)/pack_windows.sh quick

installer:
	@bash $(MAKE_FILE_DIR)/package.sh
	bash $(MAKE_FILE_DIR)/pack_windows_installer.sh

installer_quick:
	@bash $(MAKE_FILE_DIR)/package.sh
	bash $(MAKE_FILE_DIR)/pack_windows_installer.sh quick

installer_build:
	@bash $(MAKE_FILE_DIR)/package.sh
	bash $(MAKE_FILE_DIR)/pack_windows_installer.sh no-upload

android_quick:
	@bash $(MAKE_FILE_DIR)/package.sh
	JOBS=8 bash $(MAKE_FILE_DIR)/pack_android.sh sd quick
	JOBS=8 bash $(MAKE_FILE_DIR)/pack_android.sh hd quick
	JOBS=8 bash $(MAKE_FILE_DIR)/pack_android.sh uhd quick

linux_quick:
	@bash $(MAKE_FILE_DIR)/package.sh
	bash $(MAKE_FILE_DIR)/pack_linux.sh quick

publish:
	JOBS=8 bash $(MAKE_FILE_DIR)/publish_parallel.sh

publish_retry:
	JOBS=8 bash $(MAKE_FILE_DIR)/publish_parallel.sh upload-only

android_build:
# 	@bash $(MAKE_FILE_DIR)/package.sh
	JOBS=8 bash $(MAKE_FILE_DIR)/pack_android.sh sd no-upload

android_hd_build:
# 	@bash $(MAKE_FILE_DIR)/package.sh
	JOBS=8 bash $(MAKE_FILE_DIR)/pack_android.sh hd no-upload

android_uhd_build:
# 	@bash $(MAKE_FILE_DIR)/package.sh
	JOBS=8 bash $(MAKE_FILE_DIR)/pack_android.sh uhd no-upload

push:
	git push origin dev
	@if ping -c 1 -W 1 10.112.99.5 > /dev/null 2>&1; then \
		echo "内网，使用 IPv4 直连"; \
		git push ssh://dove@10.112.99.5:60001/srv/git/KingdomRushDove.git dev; \
	else \
		echo "外网，使用域名(IPv6)"; \
		git push server dev; \
	fi

format:
	dlfmt --json-task ./dlfmt_task.json

# 整理 i18n 文本：排序 + 把内容完全相同的动态文案提成文件开头的 local，重复 key 引用它。
# 仅当 en.lua / zh-Hans.lua 相对 HEAD 有改动时才重写文件。
organize_strings:
	@luajit ./scripts/organize_strings.lua
	@dlfmt --json-task ./dlfmt_task.json

# 先 format，再整理文本，整理完后再 format 一次（脚本的原始输出需要 dlfmt 统一格式）
add:
	dlfmt --json-task ./dlfmt_task.json
	luajit ./scripts/organize_strings.lua
	dlfmt --json-task ./dlfmt_task.json
	git add .

compile: compile_animations compile_atlas compile_exos

compile_animations:
	luajit ./scripts/compile_game_animations.lua
	@for f in kr1/heroes/*/animations.lua; do \
		[ -e "$$f" ] || continue; \
		luajit ./scripts/compile_game_animations.lua "$$f" "$${f%.lua}.bin"; \
	done

compile_atlas:
	luajit ./scripts/compile_image_atlas.lua

compile_exos:
	luajit ./scripts/compile_exoskeletons.lua

# 编译 exo 并做逐字段 round-trip 校验（较慢，建议提交前/CI 使用）
compile_exos_check:
	luajit ./scripts/compile_exoskeletons.lua kr1/data/exoskeletons --check

# 文案内嵌表达式检查：加载 entity_db 后逐条展开 %$...%$，验证模板/字段/数值格式
check-text:
	@luajit ./scripts/ci/check_text_expr.lua
