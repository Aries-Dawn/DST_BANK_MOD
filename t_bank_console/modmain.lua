-- T 键银行控制台 - 主模块
-- 完全独立，不依赖任何其他模组

-- 模组配置数据
local ModConfig = {
    console_key = 116, -- T 键
    enable_bank_building = true,
    loan_period_days = 7,
    loan_period_seasons = 0,
    enable_punishment = true,
    debug_mode = false,
}

-- 读取模组配置（安全版本）
local function LoadConfig()
    -- 在服务器环境中，KnownModIndex 可能不可用，使用默认配置
    if not KnownModIndex then
        return
    end
    
    local success, options = pcall(function()
        return KnownModIndex:GetModConfigurationOptions("t_bank_console")
    end)
    
    if success and options then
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
        ThePlayer.components.talker:Say("[Bank] " .. tostring(str))
    end
end

-- 基础物品价值表
local BaseValues = {
    ["cutgrass"] = 1,
    ["twigs"] = 1,
    ["flint"] = 2,
    ["rocks"] = 1,
    ["log"] = 2,
    ["carrot"] = 2,
    ["berry"] = 1,
    ["goldnugget"] = 5,
    ["transistor"] = 8,
    ["marble"] = 6,
    ["thulecite"] = 20,
    ["nightmarefuel"] = 10,
    ["livinglog"] = 15,
    ["jade"] = 8,
    ["ruby"] = 8,
    ["pure_horror"] = 50,
    ["pure_terror"] = 50,
    ["brightshade_sword"] = 100,
    ["shadow_blade"] = 80,
}

-- 计算物品价值
local function CalculateItemValue(prefab, count)
    count = count or 1
    local base_value = BaseValues[prefab] or 5
    local days = TheWorld and TheWorld.state.dayselapsed or 1
    local multiplier = 1 + (days / 100) * 0.5
    return math.floor(base_value * count * multiplier)
end

-- 玩家数据管理
local PlayerData = {}

local function GetPlayerData(userid)
    if not userid then return nil end
    if not PlayerData[userid] then
        PlayerData[userid] = {
            currency = 0,
            credit_score = 100,
            max_loan = 500,
            loans = {},
            member_level = 0,
        }
    end
    return PlayerData[userid]
end

-- 银行系统
local BankSystem = {}

function BankSystem.ApplyLoan(player, amount)
    local data = GetPlayerData(player.userid)
    if not data then return false, "No player data" end
    if amount > data.max_loan then return false, "Exceeds max loan" end
    if data.credit_score < 50 then return false, "Credit too low" end
    
    data.currency = data.currency + amount
    table.insert(data.loans, {
        amount = amount,
        due_day = TheWorld.state.dayselapsed + ModConfig.loan_period_days,
    })
    return true, "Loan successful: " .. amount
end

-- 显示控制台
local function ShowBankConsole()
    local player = ThePlayer
    if not player then return end
    
    local data = GetPlayerData(player.userid)
    if not data then return end
    
    local info = string.format(
        "===== Bank Console =====\n" ..
        "Currency: %d\n" ..
        "Credit: %d\n" ..
        "Max Loan: %d\n" ..
        "Loans: %d\n" ..
        "======================",
        data.currency,
        data.credit_score,
        data.max_loan,
        #data.loans
    )
    
    if player.components.talker then
        player.components.talker:Say(info)
    end
end

-- 按键监听（安全版本）
local function AddKeyHandler()
    if not AddClassPostConstruct then
        return
    end
    
    local success, err = pcall(function()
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
    end)
    
    if not success then
        -- 如果 AddClassPostConstruct 失败，使用备用方案
        -- 在服务器端通过控制台命令访问
    end
end

-- 初始化
LoadConfig()
AddKeyHandler()

-- 导出命令
GLOBAL.c_bank = function(cmd, ...)
    local player = ThePlayer
    if not player then return "No player" end
    
    local data = GetPlayerData(player.userid)
    
    if cmd == "add" then
        local amount = tonumber(...) or 100
        data.currency = data.currency + amount
        return "Added " .. amount .. ", balance: " .. data.currency
    elseif cmd == "info" then
        return "Currency: " .. data.currency .. ", Credit: " .. data.credit_score
    elseif cmd == "loan" then
        local amount = tonumber(...) or 100
        local success, msg = BankSystem.ApplyLoan(player, amount)
        return msg
    elseif cmd == "reset" then
        PlayerData[player.userid] = nil
        return "Data reset"
    end
    
    return "Commands: c_bank('add', amt), c_bank('info'), c_bank('loan', amt), c_bank('reset')"
end
