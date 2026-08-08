if m_util:IsMilker() then return end
local save_id, str_show = "sw_wall", "不要打墙"
local default_data = {
    sw = true,
}
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)

local comp_rep = require "components/combat_replica"
local _IsAlly = comp_rep.IsAlly
comp_rep.IsAlly = function(self, guy, ...)
    if self.inst ~= ThePlayer then
        return
    end
    if save_data.sw then
        if guy:HasTag("wall") then
            return true
        else
            local prefab = guy.prefab
            if prefab == "pumpkin_lantern" or (prefab == "stalker_atrium" and e_util:FindEnt(guy, "shadowchanneler", 30)) or
                ((guy:HasTag("stalkerminion") and Mod_ShroomMilk.Func.CanAttackSM and Mod_ShroomMilk.Func.CanAttackSM())) or
                (prefab == "daywalker" and e_util:FindEnt(guy, "shadow_leech", 30)) then
                return true
            end
        end
    end
    return _IsAlly(self, guy, ...)
end

m_util:AddGameData("sw_a_tiny", str_show, {
    id = "sw",
    fn = fn_save("sw"),
    hover = "强制攻击不会打墙和南瓜灯, 除非按住CTRL去点",
    default = fn_get,
    type = "dashimg",
    prefab = "wall_stone_item",
    data = {
        [true] = {label = "强制攻击打墙", color = "蓝色"},
        [false] = {label = "不作任何修改"}
    },
})
