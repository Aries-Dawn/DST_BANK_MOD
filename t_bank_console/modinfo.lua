name = "T键银行控制台"
version = "1.0.0"
description = [[
一个独立的T键控制台模组，整合了资源价值计算、银行交易、信用积分系统。
主要功能：
- T键唤醒控制台（可自定义按键）
- 资源价值计算系统（阶梯计价，越稀有价值越高）
- 银行交易系统（使用"饥分"作为货币单位）
- 信用积分系统（贷款、超期惩罚）
- 会员等级系统（猪王旁固定建筑，高等级可使用随身终端）

本模组完全独立，不依赖其他任何模组。
]]
author = "Custom Mod"
api_version = 10
-- icon_atlas = "modicon.xml"
-- icon = "modicon.tex"
all_clients_require_mod = false
client_only_mod = false
dst_compatible = true
dont_starve_compatible = false
reign_of_giants_compatible = false
hamlet_compatible = false

-- 按键配置选项
local function AddOpt(desc, data, hover)
    return { description = desc, data = data, hover = hover }
end

local theKeys = {
    AddOpt("关闭", false),
    AddOpt("B", 98),
    AddOpt("C", 99),
    AddOpt("G", 103),
    AddOpt("H", 104),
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
    AddOpt("鼠标 侧键A", 1005, "不同鼠标可能不生效"),
    AddOpt("鼠标 侧键B", 1006, "不同鼠标可能不生效"),
    AddOpt("<", 44, "小于号或者逗号"),
    AddOpt(">", 46, "大于号或者小数点"),
    AddOpt("[", 91, "左括号"),
    AddOpt("]", 93, "右括号"),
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
    AddOpt("PageUp", 280, "PageUp"),
    AddOpt("PageDown", 281, "PageDown"),
    AddOpt("Home", 278, "Home"),
    AddOpt("Insert", 277, "Insert"),
    AddOpt("Delete", 127, "Delete"),
    AddOpt("End", 279, "End"),
    AddOpt("CAPSLOCK大写锁定", 301, "CAPSLOCK大写锁定"),
    AddOpt("左ALT", 308, "游戏默认的检查键，请确保不冲突再使用此按键"),
    AddOpt("右ALT", 307, "游戏默认的检查键，请确保不冲突再使用此按键"),
    AddOpt("左CTRL", 306, "左CTRL"),
    AddOpt("右CTRL", 305, "右CTRL"),
    AddOpt("右Shift", 303, "右Shift"),
}

local tof = {
    { description = "开启", data = true },
    { description = "关闭", data = false },
}

configuration_options = {
    {
        name = "console_key",
        label = "控制台唤醒按键",
        hover = "按下此键打开/关闭银行控制台界面",
        options = theKeys,
        default = 116, -- T键
    },
    {
        name = "enable_bank_building",
        label = "启用银行建筑",
        hover = "在猪王旁边生成万能银行终端建筑",
        options = tof,
        default = true,
    },
    {
        name = "loan_period_days",
        label = "贷款周期（天数）",
        hover = "贷款的还款期限，以游戏天数计算",
        options = {
            AddOpt("3天", 3),
            AddOpt("5天", 5),
            AddOpt("7天", 7),
            AddOpt("10天", 10),
            AddOpt("15天", 15),
            AddOpt("20天", 20),
            AddOpt("30天", 30),
        },
        default = 7,
    },
    {
        name = "loan_period_seasons",
        label = "贷款周期（季节）",
        hover = "贷款的还款期限，以季节计算（1季节=15天）",
        options = {
            AddOpt("关闭", 0),
            AddOpt("1季节", 1),
            AddOpt("2季节", 2),
            AddOpt("3季节", 3),
            AddOpt("4季节（1年）", 4),
            AddOpt("1年", 4),
            AddOpt("2年", 8),
        },
        default = 0,
    },
    {
        name = "enable_punishment",
        label = "启用超期惩罚",
        hover = "贷款超期不还将触发惩罚机制",
        options = tof,
        default = true,
    },
    {
        name = "debug_mode",
        label = "调试模式",
        hover = "开启后会在聊天栏显示调试信息",
        options = tof,
        default = false,
    },
}
