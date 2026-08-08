-- T键银行控制台 - 主模块
-- 完全独立，不依赖任何其他模组

local GLOBAL = _G
setfenv(1, setmetatable({}, {__index = function(t, k) return GLOBAL[k] end}))

-- 模组配置数据
local ModConfig = {
    console_key = 116, -- 默认T键
    enable_bank_building = true,
    loan_period_days = 7,
    loan_period_seasons = 0,
    enable_punishment = true,
    debug_mode = false,
}

-- 读取模组配置
local function LoadConfig()
    local options = KnownModIndex:GetModConfigurationOptions("t_bank_console")
    if options then
        for key, value in pairs(options) do
            if ModConfig[key] ~= nil then
                ModConfig[key] = value
            end
        end
    end
end

-- 调试输出
local function Debug(str)
    if ModConfig.debug_mode and ThePlayer then
        ThePlayer.components.talker:Say("[银行控制台] " .. tostring(str))
    end
end

-- 资源价值计算系统
local ItemValues = {}

-- 基础物品价值表（参考饥荒稀有度）
local BaseValues = {
    -- 基础资源
    ["cutgrass"] = 1,
    ["twigs"] = 1,
    ["flint"] = 2,
    ["rocks"] = 1,
    ["log"] = 2,
    ["pinecone"] = 1,
    
    -- 食物类
    ["carrot"] = 2,
    ["berry"] = 1,
    ["mushroom"] = 2,
    ["seed"] = 1,
    
    -- 高级资源
    ["goldnugget"] = 5,
    ["transistor"] = 8,
    ["marble"] = 6,
    ["thulecite"] = 20,
    ["thulecite_pieces"] = 15,
    
    -- 稀有材料
    ["nightmarefuel"] = 10,
    ["livinglog"] = 15,
    ["jade"] = 8,
    ["ruby"] = 8,
    ["amethyst"] = 8,
    ["orange_gem"] = 8,
    ["yellow_gem"] = 8,
    ["green_gem"] = 8,
    ["blue_gem"] = 8,
    ["red_gem"] = 8,
    
    -- 后期建造资源
    ["pure_horror"] = 50,
    ["pure_terror"] = 50,
    ["enlightened_shard"] = 40,
    ["crystal_shard"] = 30,
    
    -- 武器类
    ["brightshade_sword"] = 100,
    ["shadow_blade"] = 80,
    ["tentaclespike"] = 40,
    ["batbat"] = 35,
    ["ham_bat"] = 30,
    
    -- 特殊物品
    ["grimoire_summon"] = 60,
    ["grimoire_growth"] = 60,
    ["grimoire_wither"] = 60,
    ["grimoire_teleport"] = 60,
}

-- 计算物品价值（阶梯计价）
local function CalculateItemValue(prefab, count)
    count = count or 1
    local base_value = BaseValues[prefab] or 5 -- 默认价值5
    
    -- 根据游戏进度增加价值系数
    local days = TheWorld and TheWorld.state.dayselapsed or 1
    local multiplier = 1 + (days / 100) * 0.5 -- 每100天价值提升50%
    
    return math.floor(base_value * count * multiplier)
end

-- 玩家数据管理
local PlayerData = {}

local function GetPlayerData(userid)
    if not userid then return nil end
    if not PlayerData[userid] then
        PlayerData[userid] = {
            currency = 0, -- 饥分
            credit_score = 100, -- 信用积分
            max_loan = 500, -- 最大贷款额度
            loans = {}, -- 当前贷款列表
            member_level = 0, -- 会员等级
            last_login = os.time(),
        }
    end
    return PlayerData[userid]
end

-- 银行交易系统
local BankSystem = {}

function BankSystem.Deposit(player, item, count)
    local userid = player.userid
    local data = GetPlayerData(userid)
    if not data then return false, "无法获取玩家数据" end
    
    local value = CalculateItemValue(item.prefab, count)
    data.currency = data.currency + value
    data.credit_score = math.min(100, data.credit_score + 1) -- 存款增加信用分
    
    Debug(string.format("存入 %s x%d, 获得 %d 饥分，当前余额：%d", item.prefab, count, value, data.currency))
    return true, string.format("成功存入物品，获得 %d 饥分", value)
end

function BankSystem.Withdraw(player, amount)
    local userid = player.userid
    local data = GetPlayerData(userid)
    if not data then return false, "无法获取玩家数据" end
    
    if data.currency < amount then
        return false, "饥分不足"
    end
    
    data.currency = data.currency - amount
    Debug(string.format("取出 %d 饥分，剩余：%d", amount, data.currency))
    return true, string.format("成功取出 %d 饥分", amount)
end

function BankSystem.ApplyLoan(player, amount)
    local userid = player.userid
    local data = GetPlayerData(userid)
    if not data then return false, "无法获取玩家数据" end
    
    if amount > data.max_loan then
        return false, "超过最大贷款额度"
    end
    
    if data.credit_score < 50 then
        return false, "信用积分过低，无法贷款"
    end
    
    data.currency = data.currency + amount
    table.insert(data.loans, {
        amount = amount,
        due_day = TheWorld.state.dayselapsed + ModConfig.loan_period_days,
        credit_score_cost = math.max(1, math.floor(amount / 50)),
    })
    
    Debug(string.format("贷款 %d 饥分，还款期限：%d 天", amount, ModConfig.loan_period_days))
    return true, string.format("成功贷款 %d 饥分，请在 %d 天内归还", amount, ModConfig.loan_period_days)
end

function BankSystem.RepayLoan(player, loan_index)
    local userid = player.userid
    local data = GetPlayerData(userid)
    if not data then return false, "无法获取玩家数据" end
    
    local loan = data.loans[loan_index]
    if not loan then return false, "贷款不存在" end
    
    if data.currency < loan.amount then
        return false, "饥分不足，无法还款"
    end
    
    data.currency = data.currency - loan.amount
    table.remove(data.loans, loan_index)
    data.credit_score = math.min(100, data.credit_score + 2) -- 按时还款增加信用分
    
    Debug("成功还款，信用积分 +2")
    return true, "成功还款，信用积分提升"
end

-- 检查贷款逾期
function BankSystem.CheckOverdue(player)
    local userid = player.userid
    local data = GetPlayerData(userid)
    if not data then return end
    
    local current_day = TheWorld.state.dayselapsed
    for i = #data.loans, 1, -1 do
        local loan = data.loans[i]
        if current_day > loan.due_day then
            -- 逾期惩罚
            data.credit_score = math.max(0, data.credit_score - loan.credit_score_cost)
            data.max_loan = math.max(0, data.max_loan - 50)
            
            if ModConfig.enable_punishment and data.credit_score < 30 then
                -- 触发怪物追逐惩罚（简化版）
                Debug("警告：贷款逾期严重，信用积分过低！")
            end
            
            Debug(string.format("贷款逾期！扣除信用分 %d", loan.credit_score_cost))
        end
    end
end

-- 控制台界面（简化版）
local ConsoleScreen = require "screens/consolescreen"

local function ShowBankConsole()
    local player = ThePlayer
    if not player then return end
    
    local data = GetPlayerData(player.userid)
    if not data then return end
    
    -- 检查逾期贷款
    BankSystem.CheckOverdue(player)
    
    -- 显示控制台信息
    local info = string.format(
        "===== 银行控制台 =====\n" ..
        "饥分余额：%d\n" ..
        "信用积分：%d\n" ..
        "最大贷款额度：%d\n" ..
        "会员等级：%d\n" ..
        "当前贷款笔数：%d\n" ..
        "====================",
        data.currency,
        data.credit_score,
        data.max_loan,
        data.member_level,
        #data.loans
    )
    
    if ThePlayer and ThePlayer.components.talker then
        ThePlayer.components.talker:Say(info)
    end
    
    Debug("银行控制台已打开")
end

-- 按键监听
local function OnKeyDown(key)
    if key == ModConfig.console_key then
        ShowBankConsole()
        return true
    end
    return false
end

-- 添加按键监听
AddClassPostConstruct("widgets/controls", function(self)
    local old_OnControl = self.OnControl
    self.OnControl = function(self, control, down)
        if down then
            local key_code = GetControlKeyCode(control)
            if key_code == ModConfig.console_key then
                ShowBankConsole()
                return true
            end
        end
        return old_OnControl(self, control, down)
    end
end)

-- 初始化
LoadConfig()
Debug("T键银行控制台已加载")

-- 导出命令供测试用
GLOBAL.c_bank = function(cmd, ...)
    local player = ThePlayer
    if not player then return "没有玩家" end
    
    local data = GetPlayerData(player.userid)
    
    if cmd == "add" then
        local amount = tonumber(...) or 100
        data.currency = data.currency + amount
        return string.format("添加 %d 饥分，当前余额：%d", amount, data.currency)
    elseif cmd == "info" then
        return string.format("饥分：%d, 信用：%d, 贷款额度：%d", 
            data.currency, data.credit_score, data.max_loan)
    elseif cmd == "loan" then
        local amount = tonumber(...) or 100
        local success, msg = BankSystem.ApplyLoan(player, amount)
        return msg
    elseif cmd == "reset" then
        PlayerData[player.userid] = nil
        return "玩家数据已重置"
    end
    
    return "未知命令。可用：c_bank('add', 数量), c_bank('info'), c_bank('loan', 数量), c_bank('reset')"
end
