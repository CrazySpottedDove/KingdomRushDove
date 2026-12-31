-- auto-generated
return {
	{
		date = "2026-12-29",
		author = "CrazySpottedDove",
		message = "fix: 修复雪傀儡占位的不当写法，并修正tw_repair可能导致的贷款问题"
	},
	{
		date = "2026-12-29",
		author = "CrazySpottedDove",
		message = "feat: 初步移植天朝支线"
	},
	{
		date = "2026-12-29",
		author = "CrazySpottedDove",
		message = "feat: 初步移植鬼王支线"
	},
	{
		date = "2026-12-29",
		author = "CrazySpottedDove",
		message = "feat: 初步移植原始支线"
	},
	{
		date = "2026-12-29",
		author = "CrazySpottedDove",
		message = "feat: 初步移植战锤支线"
	},
	{
		date = "2026-12-29",
		author = "CrazySpottedDove",
		message = "feat: 初步移植海盗王支线"
	},
	{
		date = "2026-12-29",
		author = "CrazySpottedDove",
		message = "fix: 修正炼丹炉特效和支线分关"
	},
	{
		date = "2026-12-29",
		author = "CrazySpottedDove",
		message = "fix: 修正四代支线的部分细节问题"
	},
	{
		date = "2026-12-30",
		author = "CrazySpottedDove",
		message = "refactor: 与魔改love2d接口做适配更新"
	},
	{
		date = "2026-12-30",
		author = "CrazySpottedDove",
		message = "fix: 修正地图和关卡切换时的界面缩放，回收同名覆盖的图集帧"
	},
	{
		date = "2026-12-30",
		author = "CrazySpottedDove",
		message = "perf: 按声道上限合并群杀时连续的同一爆炸死亡音效请求"
	},
	{
		date = "2026-12-30",
		author = "CrazySpottedDove",
		message = "refactor: 调整按声道上限合并的不当实现"
	},
	{
		date = "2026-12-30",
		author = "CrazySpottedDove",
		message = "perf: 通过合并的coroutine.resumeWithStatus接口来避免重复通信，减少协程系统开销"
	},
	{
		date = "2026-12-30",
		author = "CrazySpottedDove",
		message = "refactor: 分离渲染和逻辑，添加on_tick_update系统钩子，固定逻辑步进，拆分渲染数据和动画数据，批量提交渲染批次"
	},
	{
		date = "2026-12-30",
		author = "CrazySpottedDove",
		message = "perf: 调整seek.lua写法以减少luajit trace数量；改为静态链接自研lua-https和luajit"
	},
	{
		date = "2026-12-30",
		author = "CrazySpottedDove",
		message = "perf: 使用原生table.deepclone实现，并添加gc锁机制"
	},
	{
		date = "2026-12-30",
		author = "CrazySpottedDove",
		message = "refactor: 统一部分模块加载路径（破坏性）"
	},
	{
		date = "2026-12-30",
		author = "CrazySpottedDove",
		message = "perf: 发布包和插件包改用压缩文件系统"
	},
	{
		date = "2026-12-31",
		author = "CrazySpottedDove",
		message = "perf: 使用更多的原生table内存操作方法"
	},
	{
		date = "2026-12-31",
		author = "CrazySpottedDove",
		message = "fix: 修正初步移植支线的一些未还原问题"
	},
	{
		date = "2026-12-31",
		author = "CrazySpottedDove",
		message = "perf: 插值帧计算操作移交引擎，并开放gui快速变换提交通道"
	},
	{
		date = "2026-12-31",
		author = "CrazySpottedDove",
		message = "perf: 利用共享缓冲区和渲染提交合批，以及对渲染/逻辑帧区分，优化伤害数字的渲染性能"
	},
	{
		date = "2026-12-31",
		author = "CrazySpottedDove",
		message = "feat: 支持在启动器中选择渲染后端"
	},
	{
		date = "2026-12-31",
		author = "CrazySpottedDove",
		message = "perf: 锁定手机端的逻辑帧率为30"
	},
	{
		date = "2026-12-31",
		author = "CrazySpottedDove",
		message = "doc: 更新项目文档"
	}
}
