name = "群鸟绘卷 · 夏󰀈"
version = "10.62"


description =
	"	󰀃当前版本：夏满芒夏 " .. version .. "󰀃\n\n" ..
	[[


	夏满芒夏 是绘卷的第二篇，包含授权的功能和不再维护的功能。
	此篇绘卷需要同时启用 绘卷·春 才能启用。





	󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚󰀚
	󰀬：遇到问题请附日志可加Q群 2155066095
																					󰀍
]]

author = "呼吸"
forumthread = ""
api_version = 10
icon_atlas = "modicon.xml"
icon = "modicon.tex"
all_clients_require_mod = false
client_only_mod = true
dst_compatible = true
priority = 999

local function addTitle(title)
	return {
		name = "huxi",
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
	AddOpt("I", 105, "该项是饥荒检查自身皮肤的默认按键, 不怕冲突可以选"),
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
	AddOpt("减号-", 45, "该项是OB视角的默认键位, 使用此快捷键请关闭OB视角"),
	AddOpt("加号+", 61, "该项是OB视角的默认键位, 使用此快捷键请关闭OB视角"),
	AddOpt("鼠标 侧键A", 1005, "不同鼠标可能不生效"),
	AddOpt("鼠标 侧键B", 1006, "不同鼠标可能不生效"),
	AddOpt("关闭", false, " ↑↑↑ 上面不是有关闭按钮嘛 ↑↑↑ ,干嘛要在这里关"),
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
	AddOpt("方向键(↑)", 273),
	AddOpt("方向键(↓)", 274),
	AddOpt("方向键(←)", 276),
	AddOpt("方向键(→)", 275),
	AddOpt("关闭", false, " ↑↑↑ 上面不是有关闭按钮嘛 ↑↑↑ ,干嘛要在这里关"),
	AddOpt("PageUp", 280, "PageUp"),
	AddOpt("PageDown", 281, "PageDown"),
	AddOpt("Home", 278, "Home"),
	AddOpt("Insert", 277, "Insert"),
	AddOpt("Delete", 127, "Delete"),
	AddOpt("End", 279, "End"),
	AddOpt("Pause", 19, "Pause"),
	AddOpt("Scroll Lock", 145, "Scroll Lock"),
	AddOpt("CAPSLOCK大写锁定", 301, "CAPSLOCK大写锁定"),
	AddOpt("左ALT", 308, "游戏默认的检查键, 请确保不冲突再使用此按键"),
	AddOpt("右ALT", 307, "游戏默认的检查键, 请确保不冲突再使用此按键"),
	AddOpt("左CTRL", 306, "左CTRL"),
	AddOpt("右CTRL", 305, "右CTRL"),
	AddOpt("右Shift", 303, "右Shift"),
	AddOpt("小键盘0", 256, "小键盘0"),
	AddOpt("小键盘1", 257, "小键盘1"),
	AddOpt("小键盘2", 258, "小键盘2"),
	AddOpt("小键盘3", 259, "小键盘3"),
	AddOpt("小键盘4", 260, "小键盘4"),
	AddOpt("小键盘5", 261, "小键盘5"),
	AddOpt("小键盘6", 262, "小键盘6"),
	AddOpt("小键盘7", 263, "小键盘7"),
	AddOpt("小键盘8", 264, "小键盘8"),
	AddOpt("小键盘9", 265, "小键盘9"),
	AddOpt("小键盘 .", 266, "小键盘 ."),
	AddOpt("小键盘 /", 267, "小键盘 /"),
	AddOpt("小键盘 *", 268, "小键盘 *"),
	AddOpt("小键盘 -", 269, "小键盘 -"),
	AddOpt("小键盘 +", 270, "小键盘 +"),
	AddOpt("关闭", false, " ↑↑↑ 上面不是有关闭按钮嘛 ↑↑↑ ,干嘛要在这里关"),
}
local theBoardKeys = { AddOpt("功能面板", "biubiu", "将该功能在功能面板显示") }
for i = 2, #theKeys + 1 do
	theBoardKeys[i] = theKeys[i - 1]
end

local tof = {
	{ description = "开启", data = true, },
	{ description = "关闭", data = false, },
}
configuration_options =
{
	{
		name = "sw_CB",
		label = "远控面板",
		hover = "按下此键显示远控面板（作为T键控制台的替代）",
		options = theKeys,
		default = 116,
	},
	
	addTitle("超级宣告"),
	{
		name = "sw_ann",
		label = "快捷宣告",
		hover = "快捷宣告物品/状态 的绑定设置",
		options = theBoardKeys,
		default = "biubiu",
	},

	addTitle("排队论加强"),
	{
		name = "littledro",
		label = "排队论加强",
		hover = "排队论加强 的绑定设置",
		options = theBoardKeys,
		default = "biubiu",
	},
	{
		name = "QAAQ_from",
		label = "工具位置",
		hover = "自动切哪里的工具",
		options = {
            {description = "全部", data = "all"},
			{description = "仅物品栏", data = "body"},
			{description = "仅背包", data = "cont"},
		},
		default = "all",
	},
	{
		name = "QAAQ_cane",
		label = "手杖过渡",
		hover = "选中目标过远时是否切手杖赶路",
		options = tof,
		default = true,
	},
	{
		name = "QAAQ_dig",
		label = "铲除树根",
		hover = "排队论砍树后是否允许自动铲树根",
		options = tof,
		default = true,
	},
}
