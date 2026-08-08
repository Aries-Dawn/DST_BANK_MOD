-- T 键银行控制台 - 主入口文件
-- 完全独立的服务器端模组，不依赖任何其它模组（403/308）
-- 普通玩家无需管理员权限即可使用

local modname = "TBankConsole"

-- 加载配置数据
local save_data = {}

local function InitSaveData()
    save_data = {
        key = GetModConfigOption("tbank_key") or 116,  -- 默认 T 键
        enabled = GetModConfigOption("tbank_enabled") or true,
        currency = GetModConfigOption("tbank_currency") or "饥分",
        pricing_mode = GetModConfigOption("tbank_pricing_mode") or "tiered",
        loan_period_type = GetModConfigOption("tbank_loan_period_type") or "day",
        loan_period_value = GetModConfigOption("tbank_loan_period_value") or 7,
        max_loan_ratio = GetModConfigOption("tbank_max_loan_ratio") or 1.0,
        punishment_enabled = GetModConfigOption("tbank_punishment_enabled") or true,
        punishment_level = GetModConfigOption("tbank_punishment_level") or "medium",
        member_enabled = GetModConfigOption("tbank_member_enabled") or true,
        member_terminal_unlock = GetModConfigOption("tbank_member_terminal_unlock") or 3,
        restricted_items = GetModConfigOption("tbank_restricted_items") or "all",
    }
end

InitSaveData()

-- ============================================
-- 玩家经济数据管理
-- ============================================
local player_economy_data = {}

local function GetPlayerEconomyData(userid)
    if not player_economy_data[userid] then
        player_economy_data[userid] = {
            balance = 0,              -- 当前余额（饥分）
            credit_score = 100,       -- 信用积分（初始 100）
            max_loan = 0,             -- 最大贷款额度
            current_loan = 0,         -- 当前贷款金额
            loan_due_day = nil,       -- 贷款到期天数
            member_level = 0,         -- 会员等级
            member_exp = 0,           -- 会员经验值
            transaction_history = {}, -- 交易历史记录
            overdue_count = 0,        -- 逾期次数
        }
    end
    return player_economy_data[userid]
end

-- ============================================
-- 物品价值计算系统（阶梯计价）
-- ============================================
local base_item_values = {
    -- ===== 早期资源（价值 1-3）=====
    ["cutgrass"] = 1,        -- 草
    ["twigs"] = 1,           -- 树枝
    ["flint"] = 2,           -- 燧石
    ["rocks"] = 1,           -- 石头
    ["log"] = 2,             -- 木头
    ["pinecone"] = 1,        -- 松果
    ["berrybush"] = 1,       -- 浆果丛
    ["grass"] = 1,           -- 草（采集后）
    ["sapling"] = 1,         -- 树苗
    
    -- ===== 食物类（价值 1-5）=====
    ["carrot"] = 2,          -- 胡萝卜
    ["berries"] = 1,         -- 浆果
    ["corn"] = 3,            -- 玉米
    ["potato"] = 3,          -- 土豆
    ["tomato"] = 4,          -- 番茄
    ["eggplant"] = 4,        -- 茄子
    ["pumpkin"] = 3,         -- 南瓜
    ["watermelon"] = 3,      -- 西瓜
    ["dragonfruit"] = 5,     -- 火龙果
    
    -- ===== 中级资源（价值 5-15）=====
    ["goldnugget"] = 5,      -- 金块
    ["transistor"] = 8,      -- 晶体管
    ["marble"] = 6,          -- 大理石
    ["thulecite"] = 15,      -- 铥矿
    ["thulecite_pieces"] = 12, -- 铥矿碎片
    ["nightmarefuel"] = 10,  -- 噩梦燃料
    ["batwing"] = 20,        -- 蝙蝠翅膀
    ["slurper_pelt"] = 15,   -- 啜食者毛皮
    ["deerclops_eyeball"] = 50, -- 独眼巨鹿眼球
    
    -- ===== 高级资源（价值 50-200）=====
    ["thulecite_crown"] = 500,   -- 铥矿皇冠
    ["thulecite_suit"] = 400,    -- 铥矿护甲
    ["thulecite_medal"] = 300,   -- 铥矿奖章
    ["ruins_bat"] = 80,          -- 遗迹蝙蝠
    ["ancient_gateway"] = 200,   -- 远古大门
    
    -- ===== 纯粹辉煌系列（超高难度，价值 1000+）=====
    ["pure_blowhot"] = 1000,     -- 纯粹吹息
    ["pure_growhot"] = 1000,     -- 纯粹生长
    ["pure_horror"] = 1000,      -- 纯粹恐惧
    ["pure_unity"] = 1000,       -- 纯粹和谐
    ["pure_breath"] = 1000,      -- 纯粹气息
    ["pure_growth"] = 1000,      -- 纯粹成长
    
    -- ===== 亮茄武器系列（高难度，价值 700-900）=====
    ["brightshade_hammer"] = 800,    -- 亮茄锤
    ["brightshade_smasher"] = 850,   -- 亮茄粉碎者
    ["brightshade_shield"] = 700,    -- 亮茄盾
    ["brightshade_sword"] = 750,     -- 亮茄剑
    ["brightshade_bomb"] = 600,      -- 亮茄炸弹
    
    -- ===== 暗影武器系列（高难度，价值 700-800）=====
    ["shadow_blade"] = 750,          -- 暗影剑
    ["shadow_armor"] = 700,          -- 暗影护甲
    ["shadow_shield"] = 650,         -- 暗影盾
    
    -- ===== 其他特殊物品 =====
    ["blueprint"] = 50,              -- 蓝图
    ["rare_blueprint"] = 100,        -- 稀有蓝图
    ["treasure_chest"] = 200,        -- 宝箱
}

-- 阶梯乘数
local tier_multipliers = {
    ["early"] = 1.0,       -- 早期物品
    ["mid"] = 1.5,         -- 中期物品
    ["late"] = 2.5,        -- 后期物品
    ["endgame"] = 5.0,     -- 终局物品
}

-- 获取物品的阶梯分类
local function GetItemTier(prefab)
    local base_value = base_item_values[prefab]
    if not base_value then
        return "early"  -- 未知物品默认为早期
    end
    
    if base_value <= 3 then
        return "early"
    elseif base_value <= 15 then
        return "mid"
    elseif base_value <= 100 then
        return "late"
    else
        return "endgame"
    end
end

-- 计算物品价值（对外接口）
function CalculateItemValue(prefab, count)
    count = count or 1
    local base_value = base_item_values[prefab] or 1
    
    if save_data.pricing_mode == "tiered" then
        local tier = GetItemTier(prefab)
        local multiplier = tier_multipliers[tier] or 1.0
        return math.floor(base_value * multiplier * count)
    else
        return math.floor(base_value * count)
    end
end

-- 获取所有已知物品的价值表（用于 UI 显示）
function GetAllItemValues()
    return base_item_values
end

-- ============================================
-- 限制物品检查
-- ============================================
function IsRestrictedItem(prefab)
    if save_data.restricted_items == "none" then
        return false
    end
    
    local restricted_resources = {
        ["pure_blowhot"] = true,
        ["pure_growhot"] = true,
        ["pure_horror"] = true,
        ["pure_unity"] = true,
        ["pure_breath"] = true,
        ["pure_growth"] = true,
    }
    
    local restricted_weapons = {
        ["brightshade_hammer"] = true,
        ["brightshade_smasher"] = true,
        ["brightshade_shield"] = true,
        ["brightshade_sword"] = true,
        ["brightshade_bomb"] = true,
        ["shadow_blade"] = true,
        ["shadow_armor"] = true,
        ["shadow_shield"] = true,
    }
    
    if save_data.restricted_items == "resources" then
        return restricted_resources[prefab] or false
    elseif save_data.restricted_items == "weapons" then
        return restricted_weapons[prefab] or false
    elseif save_data.restricted_items == "all" then
        return restricted_resources[prefab] or restricted_weapons[prefab] or false
    end
    
    return false
end

-- ============================================
-- 交易系统
-- ============================================
local function DepositItem(player, prefab, count)
    local userid = player.userid
    local data = GetPlayerEconomyData(userid)
    local value = CalculateItemValue(prefab, count)
    
    data.balance = data.balance + value
    data.member_exp = data.member_exp + value  -- 交易获得会员经验
    
    table.insert(data.transaction_history, {
        type = "deposit",
        prefab = prefab,
        count = count,
        value = value,
        day = GetWorldTimeInDays(),
    })
    
    -- 保留最近 100 条交易记录
    if #data.transaction_history > 100 then
        table.remove(data.transaction_history, 1)
    end
    
    return value
end

local function WithdrawItem(player, prefab, count)
    local userid = player.userid
    local data = GetPlayerEconomyData(userid)
    local value = CalculateItemValue(prefab, count)
    
    -- 检查是否为限制兑换的物品
    if IsRestrictedItem(prefab) then
        return false, "该物品为高难度物品，只允许归还不允许兑换"
    end
    
    if data.balance >= value then
        data.balance = data.balance - value
        table.insert(data.transaction_history, {
            type = "withdraw",
            prefab = prefab,
            count = count,
            value = value,
            day = GetWorldTimeInDays(),
        })
        
        if #data.transaction_history > 100 then
            table.remove(data.transaction_history, 1)
        end
        
        return true, value
    else
        return false, "余额不足，当前余额：" .. data.balance .. " " .. save_data.currency
    end
end

-- ============================================
-- 贷款系统
-- ============================================
function GetWorldTimeInDays()
    if TheWorld and TheWorld.net and TheWorld.net.components.clock then
        return TheWorld.net.components.clock:GetTotalTime() / 480
    end
    return 0
end

local function ApplyForLoan(player, amount)
    local userid = player.userid
    local data = GetPlayerEconomyData(userid)
    
    -- 计算最大可贷款额度（基于信用分）
    local max_loan = data.credit_score * save_data.max_loan_ratio
    
    if data.current_loan > 0 then
        return false, "已有未还清贷款，请先归还当前贷款"
    end
    
    if amount > max_loan then
        return false, "超过最大贷款额度（当前信用分可贷：" .. math.floor(max_loan) .. " " .. save_data.currency .. ")"
    end
    
    if amount <= 0 then
        return false, "贷款金额必须大于 0"
    end
    
    -- 设置贷款
    data.current_loan = amount
    data.balance = data.balance + amount
    
    -- 计算到期时间
    local period_days = save_data.loan_period_value
    if save_data.loan_period_type == "season" then
        period_days = period_days * 15
    elseif save_data.loan_period_type == "year" then
        period_days = period_days * 60
    end
    
    data.loan_due_day = GetWorldTimeInDays() + period_days
    
    table.insert(data.transaction_history, {
        type = "loan",
        amount = amount,
        due_day = data.loan_due_day,
        day = GetWorldTimeInDays(),
    })
    
    return true, "贷款成功，请在 " .. period_days .. " 天内归还 " .. amount .. " " .. save_data.currency
end

local function RepayLoan(player, amount)
    local userid = player.userid
    local data = GetPlayerEconomyData(userid)
    
    if data.current_loan <= 0 then
        return false, "没有未还清的贷款"
    end
    
    if amount <= 0 then
        return false, "还款金额必须大于 0"
    end
    
    if data.balance < amount then
        return false, "余额不足，当前余额：" .. data.balance .. " " .. save_data.currency
    end
    
    local repay_amount = math.min(amount, data.current_loan)
    data.balance = data.balance - repay_amount
    data.current_loan = data.current_loan - repay_amount
    
    -- 如果全部还清，增加信用分
    if data.current_loan == 0 then
        data.credit_score = math.min(100, data.credit_score + 5)
        data.loan_due_day = nil
        data.overdue_count = 0  -- 清除逾期记录
    end
    
    table.insert(data.transaction_history, {
        type = "repay",
        amount = repay_amount,
        remaining_loan = data.current_loan,
        day = GetWorldTimeInDays(),
    })
    
    return true, "还款成功，剩余贷款：" .. data.current_loan .. " " .. save_data.currency
end

-- ============================================
-- 惩罚系统
-- ============================================
local function CheckOverdueLoans()
    if not save_data.punishment_enabled then
        return
    end
    
    local current_day = GetWorldTimeInDays()
    
    for userid, data in pairs(player_economy_data) do
        if data.current_loan > 0 and data.loan_due_day and current_day > data.loan_due_day then
            local overdue_days = current_day - data.loan_due_day
            
            -- 每天只惩罚一次
            local last_punish_day = data.last_punish_day or 0
            if current_day - last_punish_day >= 1 then
                data.overdue_count = data.overdue_count + 1
                data.last_punish_day = current_day
                
                -- 根据惩罚等级执行不同惩罚
                if save_data.punishment_level == "easy" then
                    -- 简单：仅扣除信用分
                    data.credit_score = math.max(0, data.credit_score - 10)
                elseif save_data.punishment_level == "medium" then
                    -- 中等：扣除信用分 + 轻微怪物追逐
                    data.credit_score = math.max(0, data.credit_score - 15)
                    SpawnPunishmentMonster(userid, "hound")
                elseif save_data.punishment_level == "hard" then
                    -- 困难：重度扣除信用分 + 强力怪物追逐
                    data.credit_score = math.max(0, data.credit_score - 25)
                    SpawnPunishmentMonster(userid, "shadow_piece")
                end
            end
        end
    end
end

-- 生成惩罚怪物（需要对接游戏实际生成逻辑）
function SpawnPunishmentMonster(userid, monster_prefab)
    -- 这里需要通过 RPC 通知客户端生成怪物
    -- 实际实现需要在客户端生成怪物并追踪玩家
    print("[TBank] 惩罚怪物生成：" .. monster_prefab .. " 针对用户：" .. tostring(userid))
end

-- ============================================
-- 会员系统
-- ============================================
local function AddMemberExp(userid, exp)
    local data = GetPlayerEconomyData(userid)
    data.member_exp = data.member_exp + exp
    
    -- 计算新等级（每 1000 经验升一级）
    local new_level = math.floor(data.member_exp / 1000)
    if new_level > data.member_level then
        data.member_level = new_level
        return true, "会员等级提升至：" .. new_level .. " 级"
    end
    return false, "经验值不足以下升级"
end

local function CanUseTerminal(userid)
    local data = GetPlayerEconomyData(userid)
    return data.member_level >= save_data.member_terminal_unlock
end

local function GetMemberBenefits(level)
    local benefits = {
        [1] = "基础银行服务",
        [2] = "贷款利率优惠 5%",
        [3] = "解锁随身银行终端",
        [5] = "交易手续费减免 10%",
        [10] = "专属客服优先支持",
    }
    return benefits[level] or "未知等级"
end

-- ============================================
-- RPC 接口（供客户端调用）
-- ============================================
AddModRPCHandler(modname, "GetPlayerData", function(player)
    if not save_data.enabled then
        return nil, "银行系统未启用"
    end
    
    local data = GetPlayerEconomyData(player.userid)
    return {
        balance = data.balance,
        credit_score = data.credit_score,
        current_loan = data.current_loan,
        loan_due_day = data.loan_due_day,
        member_level = data.member_level,
        member_exp = data.member_exp,
        currency = save_data.currency,
        can_use_terminal = CanUseTerminal(player.userid),
    }, "success"
end)

AddModRPCHandler(modname, "DepositItem", function(player, prefab, count)
    if not save_data.enabled then
        return false, "银行系统未启用"
    end
    
    local value = DepositItem(player, prefab, count)
    AddMemberExp(player.userid, value)  -- 存款获得会员经验
    return true, "存款成功，获得 " .. value .. " " .. save_data.currency
end)

AddModRPCHandler(modname, "WithdrawItem", function(player, prefab, count)
    if not save_data.enabled then
        return false, "银行系统未启用"
    end
    
    local success, result = WithdrawItem(player, prefab, count)
    if success then
        AddMemberExp(player.userid, result)  -- 取款也获得少量经验
    end
    return success, result
end)

AddModRPCHandler(modname, "ApplyLoan", function(player, amount)
    if not save_data.enabled then
        return false, "银行系统未启用"
    end
    
    return ApplyForLoan(player, amount)
end)

AddModRPCHandler(modname, "RepayLoan", function(player, amount)
    if not save_data.enabled then
        return false, "银行系统未启用"
    end
    
    return RepayLoan(player, amount)
end)

AddModRPCHandler(modname, "GetItemValue", function(player, prefab, count)
    if not save_data.enabled then
        return 0, "银行系统未启用"
    end
    
    local value = CalculateItemValue(prefab, count)
    local restricted = IsRestrictedItem(prefab)
    return value, restricted and "restricted" or "ok"
end)

AddModRPCHandler(modname, "GetAllItemValues", function(player)
    if not save_data.enabled then
        return {}, "银行系统未启用"
    end
    
    return base_item_values, "success"
end)

AddModRPCHandler(modname, "GetMemberInfo", function(player)
    if not save_data.enabled then
        return nil, "银行系统未启用"
    end
    
    local data = GetPlayerEconomyData(player.userid)
    return {
        level = data.member_level,
        exp = data.member_exp,
        next_level_exp = (data.member_level + 1) * 1000,
        benefits = GetMemberBenefits(data.member_level),
        can_use_terminal = CanUseTerminal(player.userid),
    }, "success"
end)

-- ============================================
-- 定时任务
-- ============================================
if TheWorld then
    TheWorld:DoPeriodicTask(60, CheckOverdueLoans)  -- 每 60 秒检查一次逾期贷款
end

-- ============================================
-- 导出全局函数（供其他模块使用）
-- ============================================
return {
    save_data = save_data,
    GetPlayerEconomyData = GetPlayerEconomyData,
    CalculateItemValue = CalculateItemValue,
    IsRestrictedItem = IsRestrictedItem,
    GetWorldTimeInDays = GetWorldTimeInDays,
    GetAllItemValues = GetAllItemValues,
    GetMemberBenefits = GetMemberBenefits,
}
