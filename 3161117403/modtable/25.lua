local default_data = {
    tip = true,
    color = "黄色",
}
local save_id, str_show = "sw_vault", "追随者谜题"
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)
local prefab_lagj, prefab_vuzi, prefab_iszi, prefab_tele = "abysspillar_trial", "abysspillar", "abysspillar_minion", "vault_teleporter"
local tags_vuzi = {"abysspillar"}
local wait_spawn = 1
local time_last,time_spawn = 0, 0
local v_util = require "util/vault_util"
local pos_targets = {}
local GameStart
local rgb_table = (require "data/valuetable").RGB_datatable
local ents_vuzi = {}
local ColorStart

local function WalkTo(pos)
    if GameStart and pos then
        if m_util:IsMovePressing() then
            GameStart = false
            u_util:Say(str_show, GameStart, nil, nil, true)
        end
        p_util:WalkTo(Vector3(pos.x, 0, pos.z))
    end
end


local function fn(player)
    if not ColorStart then return end
    local lg = e_util:FindEnt(nil, prefab_lagj)
    if not lg then return end
    local now = GetTime()
    local lgx, _, lgz = lg.Transform:GetWorldPosition()
    local px, _, pz = player.Transform:GetWorldPosition()
    local tid = TheWorld.Map:GetTileAtPoint(px, 0, pz)
    local p_loc = v_util:fn_pillar(px, pz)
    if p_loc then
        h_util.SetAddColor(p_loc)
    end
    if tid == 1 and p_loc then
        
        if #pos_targets > 0 then
            local iszis = e_util:FindEnts(nil, prefab_iszi, nil, nil, nil, nil, nil, function(inst)
                return v_util:GetFacing(inst)
            end)
            if #iszis == 2 then
                local pos_start = p_loc:GetPosition()
                local pos_m1, pos_m2 = iszis[1]:GetPosition(), iszis[2]:GetPosition()
                local p_m1 = v_util:fn_pillar(pos_m1.x, pos_m1.z)
                local p_m2 = v_util:fn_pillar(pos_m2.x, pos_m2.z)
                if p_m1 and p_m2 then
                    local pos_list = v_util:get_next_step(pos_start, p_m1:GetPosition(), p_m2:GetPosition(), pos_targets)
                    
                    
                    
                    
                    local pos_next = pos_list and pos_list[1]
                    if pos_next then
                        local p_next = v_util:fn_pillar(pos_next.x, pos_next.z)
                        if p_next then
                            if save_data.tip then
                                h_util.SetAddColor(p_next, save_data.color)
                                
                                
                                
                            end
                            WalkTo(pos_next)
                        end
                    else
                        
                        if t_util:IGetElement(pos_targets, function(pos)
                            return v_util:fn_samepos(pos.x, pos.z, px, pz)
                        end) then
                            
                            local pos_arrive = t_util:IGetElement({{0,1},{1,0},{0,-1},{-1,0}}, function(dir)
                                local pos = Vector3(px, 0, pz) + Vector3(dir[1], 0, dir[2]) * 6
                                local tid = TheWorld.Map:GetTileAtPoint(pos.x, 0, pos.z)
                                return tid ~= 1 and pos
                            end)
                            WalkTo(pos_arrive)
                        else
                            
                        end
                    end
                end
            else
                
            end
        end
    else
        
        if now - time_spawn > wait_spawn then
            local pos_in, pos_outs = v_util:find_back_and_opposite_all(lgx, lgz)
            local p_in = pos_in and v_util:fn_pillar(pos_in.x, pos_in.z)
            local p_outs = t_util:IPairFilter(pos_outs or {}, function(pos_out)
                return v_util:fn_pillar(pos_out.x, pos_out.z)
            end)
            if p_in and #p_outs > 0 then
                pos_targets = pos_outs
                if save_data.tip then
                    h_util.SetAddColor(p_in, save_data.color)
                    
                    
                    
                end
                WalkTo(pos_in)
            end
        end
    end    
end


AddPrefabPostInit(prefab_vuzi, function(inst)
    time_spawn = GetTime()
    inst:DoTaskInTime(wait_spawn, function()
        local now = GetTime()
        if now - time_spawn > wait_spawn-.5 and now - time_last > wait_spawn-.5 then
            
            v_util:SpawnMatrix()
            time_last = now
            ColorStart = true
            GameStart = false
        end
    end)
    local pusher = m_util:GetPusher()
    if not pusher then return end
    pusher:RegNearStart(inst, function()
        t_util:Add(ents_vuzi, inst)
        pusher:RegPeriodic(fn, save_id)
    end, function()
        t_util:Sub(ents_vuzi, inst)
        if #ents_vuzi == 0 then
            ColorStart = nil
            pusher:RemovePeriodic(save_id)
        end
    end)
end)
AddPrefabPostInit(prefab_iszi, function(inst)
    inst.task_idle = inst:DoPeriodicTask(.1, function(inst)
        local anim = e_util:GetAnim(inst)
        if anim then
            if anim:find("turn_on") then
                inst._wait_idle = true
            elseif anim == "idle_on" then
                if inst._wait_idle then
                    v_util:fn_facing(inst)
                    inst._wait_idle = nil
                end
            end
        end
    end)
end)
local function fn_left()
    GameStart = not GameStart
    u_util:Say(str_show, GameStart, nil, nil, true)
end


local screen_data = {
    {
        id = "tip",
        label = "石柱提示",
        hover = "拉动杠杆后提示需要踩点的石柱",
        default = fn_get,
        fn = fn_save("tip"),
    },
    {
        id = "color",
        label = "提示颜色：",
        hover = "【石柱提示】所显示的提示颜色",
        default = fn_get,
        type = "radio",
        data = rgb_table,
        fn = fn_save("color"),
    },
}


local fn_right = m_util:AddBindShowScreen({
    title = str_show,
    id = "hx_" .. save_id,
    data = screen_data
})
m_util:AddBindConf(save_id, fn_left, nil, {str_show, prefab_iszi,
                                           STRINGS.LMB .. '快捷开关' .. STRINGS.RMB .. '高级设置', true, fn_left,
                                           fn_right})










