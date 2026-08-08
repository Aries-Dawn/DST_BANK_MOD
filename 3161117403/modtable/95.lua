local save_id, str_show, logo = "sw_a_tiny", "小功能设置", "carpentry_station"


local function fn_screen()
    local screen_data = t_util:PairToIPair(m_util:GetGameData(save_id) or {}, function(id, data)
        return data
    end)
    return t_util:SortIPair(screen_data)
end

m_util:AddBindShowScreen(save_id, str_show, logo, "多个小功能的局内设置", {
    title = str_show,
    id = save_id,
    data = fn_screen
}, nil, 199)



local default_data = {
    opbp = true,
}
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)


if m_util:HasModName("四五六格") then
    m_util:AddGameData(save_id, "复活打开背包", {
        id = "opbp",
        fn = fn_save("opbp"),
        hover = "修复四五六格装备栏和死亡不掉落的模组的冲突",
        default = fn_get,
        type = "dashimg",
        prefab = "backpack",
        data = {
            [true] = {label = "复活自动打开背包", color = "蓝色"},
            [false] = {label = "不作任何修改"}
        },
        priority = 999,
    })

    i_util:AddPlayerActivatedFunc(function(player)
        p_util:SetBindEvent("isghostmodedirty", function(pc)
            if not save_data.opbp or p_util:IsDead() then
                return
            end
            local bp = p_util:GetBackpack()
            if not bp or p_util:IsOpenContainer(bp) then return end
            e_util:WaitToDo(bp, .5, 20, function()
                if p_util:IsOpenContainer(bp) then
                    return true
                end
                local act = p_util:GetAction("inv", "RUMMAGE", true, bp)
                if act then
                    p_util:DoAction(act, RPC.UseItemFromInvTile, ACTIONS.RUMMAGE.code, bp, nil, act.action.mod_name)
                end
            end)
        end)
    end)
end
