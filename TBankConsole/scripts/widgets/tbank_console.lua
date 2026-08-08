-- T 键银行控制台 UI 界面
-- 完全独立的客户端界面，不依赖任何其它模组

local modname = "TBankConsole"

-- 获取全局变量
local GLOBAL = GLOBAL
setfenv(1, setmetatable({}, {__index = GLOBAL}))

-- 导入必要的库
local Widget = require "widgets/widget"
local Image = require "widgets/image"
local Text = require "widgets/text"
local Button = require "widgets/button"
local TextInput = require "widgets/textinput"
local ScrollablePanel = require "widgets/scrollablepanel"

-- 银行控制台主界面类
local TBankConsole = Class(Widget, function(self, owner)
    Widget._ctor(self, "TBankConsole")
    
    self.owner = owner
    self.is_open = false
    self.current_tab = "bank"  -- 当前标签页：bank, loan, credit, member, settings
    
    -- 玩家数据缓存
    self.player_data = nil
    self.item_values = {}
    
    -- 创建界面元素
    self:CreateUI()
end)

-- 创建 UI 界面
function TBankConsole:CreateUI()
    -- 背景面板
    self.bg = self:AddChild(Image("images/global.xml", "square.tex"))
    self.bg:SetScale(0.8, 0.6)
    self.bg:SetColour(0.1, 0.1, 0.15, 0.9)
    
    -- 标题
    self.title = self:AddChild(Text(GAMEBUTTON, 0, 0, 0))
    self.title:SetString("T 键银行控制台")
    self.title:SetColour(1, 0.84, 0, 1)  -- 金色
    self.title:SetPosition(0, 200)
    
    -- 标签页按钮
    self.tabs = {}
    local tab_names = {
        {id = "bank", name = "银行"},
        {id = "loan", name = "贷款"},
        {id = "credit", name = "信用"},
        {id = "member", name = "会员"},
        {id = "settings", name = "设置"},
    }
    
    local tab_width = 100
    local total_width = tab_width * #tab_names
    local start_x = -total_width / 2 + tab_width / 2
    
    for i, tab in ipairs(tab_names) do
        local x = start_x + (i - 1) * tab_width
        local btn = self:CreateTabButton(tab.id, tab.name, x, 150)
        self.tabs[tab.id] = btn
    end
    
    -- 内容区域容器
    self.content = self:AddChild(Widget("content"))
    self.content:SetPosition(0, -20)
    
    -- 初始化各标签页内容
    self:CreateBankTab()
    self:CreateLoanTab()
    self:CreateCreditTab()
    self:CreateMemberTab()
    self:CreateSettingsTab()
    
    -- 默认显示银行标签页
    self:SwitchTab("bank")
    
    -- 隐藏界面
    self:Hide()
end

-- 创建标签页按钮
function TBankConsole:CreateTabButton(id, name, x, y)
    local bg = self:AddChild(Image("images/global.xml", "square.tex"))
    bg:SetScale(0.2, 0.08)
    bg:SetPosition(x, y)
    
    local text = self:AddChild(Text(BUTTONFONT, 0, 0, 0))
    text:SetString(name)
    text:SetColour(1, 1, 1, 1)
    text:SetPosition(x, y)
    
    local btn = self:AddChild(Button(bg, function()
        self:SwitchTab(id)
    end))
    btn:SetPosition(x, y)
    
    return {bg = bg, text = text, btn = btn}
end

-- 切换标签页
function TBankConsole:SwitchTab(tab_id)
    self.current_tab = tab_id
    
    -- 更新按钮状态
    for id, tab in pairs(self.tabs) do
        if id == tab_id then
            tab.text:SetColour(1, 0.84, 0, 1)  -- 选中为金色
        else
            tab.text:SetColour(1, 1, 1, 1)  -- 未选中为白色
        end
    end
    
    -- 隐藏所有内容
    if self.bank_content then self.bank_content:Hide() end
    if self.loan_content then self.loan_content:Hide() end
    if self.credit_content then self.credit_content:Hide() end
    if self.member_content then self.member_content:Hide() end
    if self.settings_content then self.settings_content:Hide() end
    
    -- 显示选中的内容
    if tab_id == "bank" and self.bank_content then self.bank_content:Show() end
    if tab_id == "loan" and self.loan_content then self.loan_content:Show() end
    if tab_id == "credit" and self.credit_content then self.credit_content:Show() end
    if tab_id == "member" and self.member_content then self.member_content:Show() end
    if tab_id == "settings" and self.settings_content then self.settings_content:Show() end
    
    -- 刷新数据
    self:RefreshData()
end

-- 创建银行标签页内容
function TBankConsole:CreateBankTab()
    self.bank_content = self:AddChild(Widget("bank_content"))
    
    -- 余额显示
    self.balance_text = self.bank_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    self.balance_text:SetString("余额：加载中...")
    self.balance_text:SetColour(0, 1, 0, 1)
    self.balance_text:SetPosition(0, 100)
    
    -- 存款按钮
    local deposit_btn_bg = self.bank_content:AddChild(Image("images/global.xml", "square.tex"))
    deposit_btn_bg:SetScale(0.3, 0.1)
    deposit_btn_bg:SetPosition(-150, 0)
    
    local deposit_btn_text = self.bank_content:AddChild(Text(BUTTONFONT, 0, 0, 0))
    deposit_btn_text:SetString("存款")
    deposit_btn_text:SetPosition(-150, 0)
    
    self.deposit_btn = self.bank_content:AddChild(Button(deposit_btn_bg, function()
        self:DepositItem()
    end))
    self.deposit_btn:SetPosition(-150, 0)
    
    -- 取款按钮
    local withdraw_btn_bg = self.bank_content:AddChild(Image("images/global.xml", "square.tex"))
    withdraw_btn_bg:SetScale(0.3, 0.1)
    withdraw_btn_bg:SetPosition(150, 0)
    
    local withdraw_btn_text = self.bank_content:AddChild(Text(BUTTONFONT, 0, 0, 0))
    withdraw_btn_text:SetString("取款")
    withdraw_btn_text:SetPosition(150, 0)
    
    self.withdraw_btn = self.bank_content:AddChild(Button(withdraw_btn_bg, function()
        self:WithdrawItem()
    end))
    self.withdraw_btn:SetPosition(150, 0)
    
    -- 物品价值查询
    local query_label = self.bank_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    query_label:SetString("物品价值查询:")
    query_label:SetPosition(-200, -80)
    
    self.query_input = self.bank_content:AddChild(TextInput(TEXTFIELD, 0, 0, 0, 200, 30))
    self.query_input:SetPosition(0, -80)
    
    local query_btn_bg = self.bank_content:AddChild(Image("images/global.xml", "square.tex"))
    query_btn_bg:SetScale(0.2, 0.08)
    query_btn_bg:SetPosition(200, -80)
    
    local query_btn_text = self.bank_content:AddChild(Text(BUTTONFONT, 0, 0, 0))
    query_btn_text:SetString("查询")
    query_btn_text:SetPosition(200, -80)
    
    self.query_btn = self.bank_content:AddChild(Button(query_btn_bg, function()
        self:QueryItemValue()
    end))
    self.query_btn:SetPosition(200, -80)
    
    -- 查询结果显示
    self.query_result = self.bank_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    self.query_result:SetString("")
    self.query_result:SetPosition(0, -120)
    
    self.bank_content:Hide()
end

-- 创建贷款标签页内容
function TBankConsole:CreateLoanTab()
    self.loan_content = self:AddChild(Widget("loan_content"))
    
    -- 当前贷款显示
    self.loan_info_text = self.loan_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    self.loan_info_text:SetString("当前贷款：加载中...")
    self.loan_info_text:SetPosition(0, 100)
    
    -- 申请贷款输入框
    local loan_amount_label = self.loan_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    loan_amount_label:SetString("贷款金额:")
    loan_amount_label:SetPosition(-150, 20)
    
    self.loan_amount_input = self.loan_content:AddChild(TextInput(TEXTFIELD, 0, 0, 0, 150, 30))
    self.loan_amount_input:SetPosition(0, 20)
    
    -- 申请贷款按钮
    local apply_loan_btn_bg = self.loan_content:AddChild(Image("images/global.xml", "square.tex"))
    apply_loan_btn_bg:SetScale(0.3, 0.1)
    apply_loan_btn_bg:SetPosition(0, -40)
    
    local apply_loan_btn_text = self.loan_content:AddChild(Text(BUTTONFONT, 0, 0, 0))
    apply_loan_btn_text:SetString("申请贷款")
    apply_loan_btn_text:SetPosition(0, -40)
    
    self.apply_loan_btn = self.loan_content:AddChild(Button(apply_loan_btn_bg, function()
        self:ApplyLoan()
    end))
    self.apply_loan_btn:SetPosition(0, -40)
    
    -- 还款按钮
    local repay_loan_btn_bg = self.loan_content:AddChild(Image("images/global.xml", "square.tex"))
    repay_loan_btn_bg:SetScale(0.3, 0.1)
    repay_loan_btn_bg:SetPosition(0, -100)
    
    local repay_loan_btn_text = self.loan_content:AddChild(Text(BUTTONFONT, 0, 0, 0))
    repay_loan_btn_text:SetString("全部还款")
    repay_loan_btn_text:SetPosition(0, -100)
    
    self.repay_loan_btn = self.loan_content:AddChild(Button(repay_loan_btn_bg, function()
        self:RepayLoan()
    end))
    self.repay_loan_btn:SetPosition(0, -100)
    
    self.loan_content:Hide()
end

-- 创建信用标签页内容
function TBankConsole:CreateCreditTab()
    self.credit_content = self:AddChild(Widget("credit_content"))
    
    -- 信用分显示
    self.credit_score_text = self.credit_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    self.credit_score_text:SetString("信用分：加载中...")
    self.credit_score_text:SetColour(0, 1, 0, 1)
    self.credit_score_text:SetPosition(0, 100)
    
    -- 信用说明
    local credit_desc = self.credit_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    credit_desc:SetString("信用分说明:\n- 初始 100 分\n- 按时还款 +5 分\n- 逾期每天扣分\n- 影响贷款额度")
    credit_desc:SetPosition(0, 0)
    
    self.credit_content:Hide()
end

-- 创建会员标签页内容
function TBankConsole:CreateMemberTab()
    self.member_content = self:AddChild(Widget("member_content"))
    
    -- 会员等级显示
    self.member_level_text = self.member_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    self.member_level_text:SetString("会员等级：加载中...")
    self.member_level_text:SetPosition(0, 100)
    
    -- 会员经验显示
    self.member_exp_text = self.member_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    self.member_exp_text:SetString("经验值：加载中...")
    self.member_exp_text:SetPosition(0, 60)
    
    -- 会员权益
    self.member_benefits_text = self.member_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    self.member_benefits_text:SetString("当前权益：加载中...")
    self.member_benefits_text:SetPosition(0, 0)
    
    -- 随身终端状态
    self.terminal_status_text = self.member_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    self.terminal_status_text:SetString("随身终端：未解锁")
    self.terminal_status_text:SetPosition(0, -60)
    
    self.member_content:Hide()
end

-- 创建设置标签页内容
function TBankConsole:CreateSettingsTab()
    self.settings_content = self:AddChild(Widget("settings_content"))
    
    local settings_desc = self.settings_content:AddChild(Text(TEXTFIELD, 0, 0, 0))
    settings_desc:SetString("设置请在游戏暂停菜单的模组配置中调整\n\n可配置项:\n- 唤醒按键\n- 货币单位\n- 计价模式\n- 贷款周期\n- 惩罚难度\n- 会员等级要求")
    settings_desc:SetPosition(0, 0)
    
    self.settings_content:Hide()
end

-- 刷新数据
function TBankConsole:RefreshData()
    -- 通过 RPC 获取玩家数据
    if SendModRPCToServer and SendModRPCToServer[modname] then
        SendModRPCToServer[modname].GetPlayerData(nil, function(data, msg)
            if data then
                self.player_data = data
                self:UpdateUI()
            end
        end)
        
        SendModRPCToServer[modname].GetMemberInfo(nil, function(data, msg)
            if data then
                self:UpdateMemberUI(data)
            end
        end)
    end
end

-- 更新 UI 显示
function TBankConsole:UpdateUI()
    if not self.player_data then return end
    
    local data = self.player_data
    local currency = data.currency or "饥分"
    
    -- 更新余额
    if self.balance_text then
        self.balance_text:SetString("余额：" .. tostring(data.balance) .. " " .. currency)
    end
    
    -- 更新贷款信息
    if self.loan_info_text then
        if data.current_loan > 0 then
            local due_day_str = data.loan_due_day and string.format("(到期：%d 天)", math.floor(data.loan_due_day)) or ""
            self.loan_info_text:SetString("当前贷款：" .. tostring(data.current_loan) .. " " .. currency .. " " .. due_day_str)
            self.loan_info_text:SetColour(1, 0, 0, 1)
        else
            self.loan_info_text:SetString("当前无贷款")
            self.loan_info_text:SetColour(0, 1, 0, 1)
        end
    end
    
    -- 更新信用分
    if self.credit_score_text then
        local score = data.credit_score or 100
        self.credit_score_text:SetString("信用分：" .. tostring(score))
        if score >= 80 then
            self.credit_score_text:SetColour(0, 1, 0, 1)
        elseif score >= 50 then
            self.credit_score_text:SetColour(1, 1, 0, 1)
        else
            self.credit_score_text:SetColour(1, 0, 0, 1)
        end
    end
end

-- 更新会员 UI
function TBankConsole:UpdateMemberUI(data)
    if self.member_level_text then
        self.member_level_text:SetString("会员等级：" .. tostring(data.level) .. " 级")
    end
    
    if self.member_exp_text then
        self.member_exp_text:SetString("经验值：" .. tostring(data.exp) .. " / " .. tostring(data.next_level_exp))
    end
    
    if self.member_benefits_text then
        self.member_benefits_text:SetString("当前权益：" .. tostring(data.benefits))
    end
    
    if self.terminal_status_text then
        if data.can_use_terminal then
            self.terminal_status_text:SetString("随身终端：已解锁 (按 T 键随时打开)")
            self.terminal_status_text:SetColour(0, 1, 0, 1)
        else
            self.terminal_status_text:SetString("随身终端：未解锁 (需要更高等级)")
            self.terminal_status_text:SetColour(1, 1, 0, 1)
        end
    end
end

-- 存款操作
function TBankConsole:DepositItem()
    -- 这里需要实现物品选择逻辑
    -- 简化版本：直接存入背包中的所有物品
    print("[TBank] 存款功能待实现完整物品选择界面")
end

-- 取款操作
function TBankConsole:WithdrawItem()
    print("[TBank] 取款功能待实现完整物品选择界面")
end

-- 查询物品价值
function TBankConsole:QueryItemValue()
    if not self.query_input or not self.query_input:GetText then return end
    
    local prefab = self.query_input:GetText()
    if prefab and prefab ~= "" then
        if SendModRPCToServer and SendModRPCToServer[modname] then
            SendModRPCToServer[modname].GetItemValue(nil, prefab, 1, function(value, msg)
                if value then
                    local restricted = (msg == "restricted") and " (限制兑换)" or ""
                    if self.query_result then
                        self.query_result:SetString(prefab .. " 价值：" .. tostring(value) .. " 饥分" .. restricted)
                    end
                end
            end)
        end
    end
end

-- 申请贷款
function TBankConsole:ApplyLoan()
    if not self.loan_amount_input or not self.loan_amount_input:GetText then return end
    
    local amount = tonumber(self.loan_amount_input:GetText())
    if amount and amount > 0 then
        if SendModRPCToServer and SendModRPCToServer[modname] then
            SendModRPCToServer[modname].ApplyLoan(nil, amount, function(success, msg)
                print("[TBank] 贷款结果：" .. tostring(success) .. " - " .. tostring(msg))
                self:RefreshData()
            end)
        end
    end
end

-- 还款
function TBankConsole:RepayLoan()
    if not self.player_data or self.player_data.current_loan <= 0 then
        print("[TBank] 没有未还清的贷款")
        return
    end
    
    local amount = self.player_data.current_loan
    if SendModRPCToServer and SendModRPCToServer[modname] then
        SendModRPCToServer[modname].RepayLoan(nil, amount, function(success, msg)
            print("[TBank] 还款结果：" .. tostring(success) .. " - " .. tostring(msg))
            self:RefreshData()
        end)
    end
end

-- 显示界面
function TBankConsole:Show()
    Widget.Show(self)
    self.is_open = true
    self:RefreshData()
end

-- 隐藏界面
function TBankConsole:Hide()
    Widget.Hide(self)
    self.is_open = false
end

-- 切换显示状态
function TBankConsole:Toggle()
    if self.is_open then
        self:Hide()
    else
        self:Show()
    end
end

return TBankConsole
