name = "T键银行控制台"
version = "1.0.0"

description = 
	"当前版本：" .. version .. "\n\n" ..
	[[

	T键银行控制台 - 完全独立的经济系统模组（不依赖任何其它模组）
	
	主要功能：
	1. 资源价值计算系统 - 阶梯计价，越难获取的物资价值越高
	2. 银行交易系统 - 使用"饥分"作为货币单位，可买卖资源
	3. 信用积分系统 - 根据交易和贷款行为累积或减少信誉
	4. 贷款系统 - 根据信用分提供贷款额度，支持自定义周期（天数/季节/年）
	5. 惩罚机制 - 超期不还将扣除信用分、触发怪物追逐等惩罚
	6. 会员等级系统 - 在猪王旁设置固定建筑，提升会员等级后可使用随身银行终端
	7. 高难度物品限制 - 部分后期物品只允许归还不允许货币兑换
	
	支持服务器端运行，普通玩家无需管理员权限即可使用。
	
	界面语言：中文（UTF-8编码）
	
	]]

author = "Custom Mod"
forumthread = ""
api_version = 10
icon_atlas = "modicon.xml"
icon = "modicon.tex"
all_clients_require_mod = false
client_only_mod = false  -- 服务器端模组
dst_compatible = true
priority = 500

local function addTitle(title)
	return {
		name = "tbank",
		label = title,
		options = {
			{ description = "", data = 0 },
		},
		default = 0,
	}
end

local function AddOpt(desc, data, hover)
	return { description = desc, data = data, hover = hover }
end

local theKeys = {
	AddOpt("关闭", false),
	AddOpt("B", 98),
	AddOpt("C", 99),
	AddOpt("G", 103),
	AddOpt("H", 104),
	AddOpt("I", 105, "该项是饥荒检查自身皮肤的默认按键，不怕冲突可以选"),
	AddOpt("J", 106),
	AddOpt("K", 107),
	AddOpt("L", 108),
	AddOpt("N", 110),
	AddOpt("O", 111),
	AddOpt("P", 112),
	AddOpt("R", 114),
	AddOpt("T", 116),
	AddOpt("V", 118),
	AddOpt("X", 120),
	AddOpt("Z", 122),
	AddOpt("减号-", 45),
	AddOpt("加号+", 61),
	AddOpt("鼠标 侧键 A", 1005, "不同鼠标可能不生效"),
	AddOpt("鼠标 侧键 B", 1006, "不同鼠标可能不生效"),
	AddOpt("<", 44, "小于号或者逗号"),
	AddOpt(">", 46, "大于号或者小数点"),
	AddOpt(":", 59, "冒号或者分号"),
	AddOpt("'", 39, "单引号或者双引号"),
	AddOpt("[", 91, "左括号"),
	AddOpt("]", 93, "右括号"),
	AddOpt("\\", 92, "右斜杠"),
	AddOpt("F1", 282),
	AddOpt("F2", 283),
	AddOpt("F3", 284),
	AddOpt("F4", 285),
	AddOpt("F5", 286),
	AddOpt("F6", 287),
	AddOpt("F7", 288),
	AddOpt("F8", 289),
	AddOpt("F9", 290),
	AddOpt("F10", 291),
	AddOpt("F11", 292),
	AddOpt("方向键 (↑)", 273),
	AddOpt("方向键 (↓)", 274),
	AddOpt("方向键 (←)", 276),
	AddOpt("方向键 (→)", 275),
	AddOpt("PageUp", 280, "PageUp"),
	AddOpt("PageDown", 281, "PageDown"),
	AddOpt("Home", 278, "Home"),
	AddOpt("Insert", 277, "Insert"),
	AddOpt("Delete", 127, "Delete"),
	AddOpt("End", 279, "End"),
	AddOpt("Pause", 19, "Pause"),
	AddOpt("Scroll Lock", 145, "Scroll Lock"),
	AddOpt("CAPSLOCK 大写锁定", 301, "CAPSLOCK 大写锁定"),
	AddOpt("左 ALT", 308, "游戏默认的检查键，请确保不冲突再使用此按键"),
	AddOpt("右 ALT", 307, "游戏默认的检查键，请确保不冲突再使用此按键"),
	AddOpt("左 CTRL", 306, "左 CTRL"),
	AddOpt("右 CTRL", 305, "右 CTRL"),
	AddOpt("右 Shift", 303, "右 Shift"),
	AddOpt("小键盘 0", 256, "小键盘 0"),
	AddOpt("小键盘 1", 257, "小键盘 1"),
	AddOpt("小键盘 2", 258, "小键盘 2"),
	AddOpt("小键盘 3", 259, "小键盘 3"),
	AddOpt("小键盘 4", 260, "小键盘 4"),
	AddOpt("小键盘 5", 261, "小键盘 5"),
	AddOpt("小键盘 6", 262, "小键盘 6"),
	AddOpt("小键盘 7", 263, "小键盘 7"),
	AddOpt("小键盘 8", 264, "小键盘 8"),
	AddOpt("小键盘 9", 265, "小键盘 9"),
	AddOpt("小键盘 .", 266, "小键盘 ."),
	AddOpt("小键盘 /", 267, "小键盘 /"),
	AddOpt("小键盘 *", 268, "小键盘 *"),
	AddOpt("小键盘 -", 269, "小键盘 -"),
	AddOpt("小键盘 +", 270, "小键盘 +"),
}

local tof = {
	{ description = "开启", data = true },
	{ description = "关闭", data = false },
}

configuration_options = {
	addTitle("通用设置"),
	{
		name = "tbank_key",
		label = "唤醒按键",
		hover = "打开银行控制台的快捷键，可手动调整配置",
		options = theKeys,
		default = 116,  -- T 键
	},
	{
		name = "tbank_enabled",
		label = "启用银行系统",
		hover = "是否启用 T 键银行控制台模组",
		options = tof,
		default = true,
	},
	
	addTitle("经济系统设置"),
	{
		name = "tbank_currency",
		label = "货币单位",
		hover = "银行交易使用的货币名称",
		options = {
			{ description = "饥分", data = "饥分" },
			{ description = "金币", data = "金币" },
			{ description = "信用点", data = "信用点" },
		},
		default = "饥分",
	},
	{
		name = "tbank_pricing_mode",
		label = "计价模式",
		hover = "资源价值计算方式",
		options = {
			{ description = "阶梯计价", data = "tiered", hover = "越难获取的物资价值越高，后期物资价值更高" },
			{ description = "固定价格", data = "fixed", hover = "所有物品使用固定价格表" },
		},
		default = "tiered",
	},
	
	addTitle("贷款系统设置"),
	{
		name = "tbank_loan_period_type",
		label = "贷款周期类型",
		hover = "贷款周期的计算单位",
		options = {
			{ description = "游戏天数", data = "day", hover = "按游戏内天数计算" },
			{ description = "季节", data = "season", hover = "按季节计算（1 季节=15 天）" },
			{ description = "年", data = "year", hover = "按年计算（1 年=60 天）" },
		},
		default = "day",
	},
	{
		name = "tbank_loan_period_value",
		label = "贷款周期数值",
		hover = "贷款周期的具体数值（根据上方选择的类型）",
		options = {
			{ description = "1", data = 1 },
			{ description = "3", data = 3 },
			{ description = "5", data = 5 },
			{ description = "7", data = 7 },
			{ description = "10", data = 10 },
			{ description = "15", data = 15 },
			{ description = "30", data = 30 },
		},
		default = 7,
	},
	{
		name = "tbank_max_loan_ratio",
		label = "最大贷款比例",
		hover = "根据信用分可贷款的最大金额比例",
		options = {
			{ description = "50%", data = 0.5 },
			{ description = "100%", data = 1.0 },
			{ description = "150%", data = 1.5 },
			{ description = "200%", data = 2.0 },
		},
		default = 1.0,
	},
	
	addTitle("惩罚系统设置"),
	{
		name = "tbank_punishment_enabled",
		label = "启用惩罚机制",
		hover = "超期不还是否触发惩罚",
		options = tof,
		default = true,
	},
	{
		name = "tbank_punishment_level",
		label = "惩罚难度",
		hover = "惩罚机制的严厉程度",
		options = {
			{ description = "简单", data = "easy", hover = "仅扣除信用分" },
			{ description = "中等", data = "medium", hover = "扣除信用分 + 轻微怪物追逐" },
			{ description = "困难", data = "hard", hover = "重度扣除信用分 + 强力怪物追逐" },
		},
		default = "medium",
	},
	
	addTitle("会员系统设置"),
	{
		name = "tbank_member_enabled",
		label = "启用会员系统",
		hover = "是否在猪王旁设置固定银行建筑",
		options = tof,
		default = true,
	},
	{
		name = "tbank_member_terminal_unlock",
		label = "随身终端解锁等级",
		hover = "会员等级达到多少级后可以使用随身银行终端",
		options = {
			{ description = "1 级", data = 1 },
			{ description = "2 级", data = 2 },
			{ description = "3 级", data = 3 },
			{ description = "5 级", data = 5 },
			{ description = "10 级", data = 10 },
		},
		default = 3,
	},
	
	addTitle("物品限制设置"),
	{
		name = "tbank_restricted_items",
		label = "限制兑换的物品类型",
		hover = "这些高难度物品只允许归还不允许用货币兑换",
		options = {
			{ description = "无限制", data = "none" },
			{ description = "仅纯粹辉煌等资源", data = "resources" },
			{ description = "仅亮茄/暗影武器", data = "weapons" },
			{ description = "全部后期物品", data = "all" },
		},
		default = "all",
	},
}

