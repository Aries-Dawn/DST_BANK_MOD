local save_id, str_show = "sw_tele", "传送标记"
local default_data = {
    sw = true,
}
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)

i_util:AddRightClickFunc(function(pc, player, down, act_right, ent)
    if ent and act_right and act_right.action == ACTIONS.CASTSPELL and not ent:HasTag("player") and save_data.sw then
        local equip = p_util:GetEquip("hands")
        if equip and equip.prefab == "telestaff" then
            local pos = ent:GetPosition()
            e_util:WaitToDo(player, 0.1, 100, function()
                if e_util:IsValid(ent) then
                    local _pos = ent:GetPosition()
                    if c_util:GetDist(pos.x, pos.z, _pos.x, _pos.z) > 20 then
                        return true
                    else
                        pos = _pos
                    end
                else
                    return true
                end
            end, function()
                SpawnPrefab("reticule").Transform:SetPosition(pos.x, 0, pos.z)
                u_util:Say("传送标记", pos, "self", "紫色", true)
            end)
        end
    end
end)


m_util:AddGameData("sw_a_tiny", str_show, {
    id = "sw",
    fn = fn_save("sw"),
    hover = "传送走生物后原地留下一个位置标记",
    default = fn_get,
    type = "dashimg",
    prefab = "telestaff",
    data = {
        [true] = {label = "传送后留下标记", color = "蓝色"},
        [false] = {label = "不作任何修改"}
    },
})