
if (m_util:IsServer() and not m_util:IsLava())or (TheNet:GetIsClient() and not TheNet:GetIsServerAdmin()) then return end

local HX_CB = require "widgets/hx_cb/main"
local f_util = require "util/fn_hxcb"
local save_data = f_util.save_data
local g_util = require "util/fn_gallery"

i_util:AddPlayerDeactivatedFunc(function(player, world)
    local load_data = f_util.load_data
    t_util:Pairs(load_data, function(k)
        load_data[k] = nil
    end)
    f_util:FingerStop() 
end)

local function fn_left()
    local hud = m_util:InHUD()
    if hud then
        if h_util:IsValid(hud.hx_cb) then
            if hud.hx_cb.shown then
                hud.hx_cb:Hide()
            else
                hud.hx_cb:Show()
            end
        else
            hud.hx_cb = hud:AddChild(HX_CB())
        end
    end
end



m_util:AddBindConf("sw_CB", fn_left, true, nil, modname)

local function SetManneColor(inst)
    local color = t_util:GetRecur(inst or {}, "components.talker.colour")
    if color then
        local r,g,b,u = unpack(h_util:GetRGB('春绿色'))
        color.x, color.y, color.z = r, g, b
    end
end

AddPrefabPostInit("sewing_mannequin", function(inst)
    inst:DoTaskInTime(0.5, SetManneColor)
end)



m_util:AddKeyBind(function() f_util:FingerStop() end, KEY_ESCAPE, true)
i_util:AddRightClickFunc(function(pc, player, down)if down then return f_util:FingerStop() end end)


i_util:AddLeftClickFunc(function(pc, player, down)
    return down and (f_util:FingerGold() or f_util:FingerCopper())
end)

i_util:AddLeftClickFunc(function(pc, player, down, act_left, ent_mouse)
    if down then
        
        return f_util:FingerSilverDown(ent_mouse)
    else
        
        return f_util:FingerSilverUp()
    end
end)


if m_util:IsHuxi() and save_data.immodder then
    i_util:AddSessionLoadFunc(function()
        f_util.Fn_SuperGodMode()
        f_util.Fn_CraftMode()
        f_util:ExRemote('TheWorld:PushEvent("ms_setclocksegs",{day=16,dusk=0,night=0})')
    end)
end





local hxcb_tags = require "data/hx_cb/tags"


i_util:AddPlayerActivatedFunc(function(player, world, pusher, saver)
    
    pusher:RegEquip(g_util.equip_save)

    
    t_util:IPairs(hxcb_tags, function(tag)
        local tid = tag.id
        local status, tinfo = pcall(require, "data/hx_cb/cates/"..tid)
        
        
        if table.contains({"craft", "all", "mod"}, tid) then return end
        if status and tinfo.cates then
            t_util:IPairs(tinfo.cates, function(cate)
                if not cate.hot then
                    local pfs = cate.prefabs
                    if not cate.nosort and pfs then
                        if type(pfs) == "function" then
                            pfs = pfs()
                        end
                        table.sort(pfs, g_util.SortSB)
                        cate.prefabs = pfs
                    end
                end
            end)
        end
    end)

    
    if player.HUD then
        player.HUD.hx_cb = player.HUD:AddChild(HX_CB())
        player.HUD.hx_cb:Hide()
    end
end)