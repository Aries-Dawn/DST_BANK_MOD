local default_data = {
    tip = true,
    color = "黄色",
    warn = "红色",
}
local save_id, str_show = "sw_torch", "火焰谜题"
local prefab_fire, prefab_torch = "vault_torch_flame", "vault_torch"
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)
local rgb_table = (require "data/valuetable").RGB_datatable
local v_util = require "util/torch_util"
local ents_torch = {}
local SW

local function fn(player)
    local path = v_util:FindPath()
    local ret = path and path[1]
    local torch = ret and v_util:GetTorch(ret.x, ret.z)
    local ent_to, isspecial
    t_util:IPairs(ents_torch, function(ent)
        if ent == torch and save_data.tip then
            if v_util:IsSpecialEnt(ent) then
                h_util.SetAddColor(ent, save_data.warn)
                isspecial = true
            else
                h_util.SetAddColor(ent, save_data.color)
            end
            ent_to = ent
        else
            h_util.SetAddColor(ent)
        end
    end)
    if SW and ent_to then
        if m_util:IsMovePressing() then
            SW = false
            u_util:Say(str_show, "玩家打断", nil, nil, true)
        else
            if isspecial then
                p_util:StopWalking(true)
            elseif ent_to then
                local act, right = p_util:GetMouseActionSoft({"TURNON", "TURNOFF"}, ent_to)
                if act then
                    if act.action.id == "TURNON" and ret.target then
                        p_util:DoMouseAction(act, right)
                    elseif act.action.id == "TURNOFF" and not ret.target then
                        p_util:DoMouseAction(act, right)
                    end
                end
            end
        end
    end
end


AddPrefabPostInit(prefab_torch, function(inst)
    inst:DoTaskInTime(.1, function(inst)
        local pusher = m_util:GetPusher(inst)
        if not pusher then return end
        pusher:RegNearStart(inst, function()
            t_util:Add(ents_torch, inst)
            if #ents_torch == 9 then
                SW = nil
                v_util:SpawnMatrix(ents_torch)
                pusher:RegPeriodic(fn, save_id)
            end
        end, function()
            SW = nil
            pusher:RemovePeriodic(save_id)
            t_util:Sub(ents_torch, inst)
        end)
    end)
end)
local function fn_left()
    SW = not SW
    u_util:Say(str_show, SW and "已开启" or "已关闭", nil, nil, true)
end


local screen_data = {
    {
        id = "tip",
        label = "火炬提示",
        hover = "火炬是否跟着变色",
        default = fn_get,
        fn = fn_save("tip"),
    },
    {
        id = "color",
        label = "提示颜色：",
        hover = "【火炬提示】所显示的提示颜色",
        default = fn_get,
        type = "radio",
        data = rgb_table,
        fn = fn_save("color"),
    },
    {
        id = "warn",
        label = "警告颜色：",
        hover = "【火炬提示】需要等待鬼手去熄灭的提示颜色",
        default = fn_get,
        type = "radio",
        data = rgb_table,
        fn = fn_save("warn"),
    },
}


local fn_right = m_util:AddBindShowScreen{
    title = str_show,
    id = "hx_" .. save_id,
    data = screen_data,
    icon = {{
        id = "thanks",
        prefab = "abigail_flower_handmedown",
        hover = "特别鸣谢",
        fn = function()
            h_util:CreatePopupWithClose("󰀜 特别鸣谢 󰀜", "火焰谜题功能由玩家'世世'定制。\n\n留言：温蒂阿比惹人爱。", {{text = "󰀜"}})
        end,
    }},
}
m_util:AddBindConf(save_id, fn_left, nil, {str_show, prefab_torch,
                                           STRINGS.LMB .. '快捷开关' .. STRINGS.RMB .. '高级设置', true, fn_left,
                                           fn_right}, modname)