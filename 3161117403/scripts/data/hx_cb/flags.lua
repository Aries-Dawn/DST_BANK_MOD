local c_util, e_util, h_util, m_util, t_util, p_util = 
require "util/calcutil",
require "util/entutil",
require "util/hudutil",
require "util/modutil",
require "util/tableutil",
require "util/playerutil"
local l_wet = require "widgets/hx_cb/console/lines"
local isHuxi = m_util:IsHuxi()

return {{
    prefab = "common",
    name = "常用",
    icon = "filter_common",
    ui = function()
        return l_wet:PackLines(
            l_wet:world_season(),
            l_wet:world_phase(),
            l_wet:world_weather(),
            l_wet:cave_npc(),
            l_wet:ent_near(),
            l_wet:ent_all(),
            l_wet:server_common(),
            l_wet:player_single(),
            l_wet:player_speed(),
            l_wet:server_rollback()
        )
    end
}, {
    prefab = "world",
    name = "世界或服务器",
    icon = "filter_world",
    ui = function()
        return l_wet:PackLines(
            l_wet:world_season(),
            l_wet:world_phase(),
            l_wet:world_weather(),
            l_wet:cave_npc(),
            l_wet:world_star(),
            l_wet:server_common(),
            l_wet:server_speed(),
            l_wet:server_rollback(),
            l_wet:server_advance()
        )
    end
}, {
    prefab = "player",
    name = "冒险家们",
    icon = "filter_player",
    ui = function()
        return l_wet:PackLines(
            l_wet:player_single(),
            l_wet:player_all(),
            l_wet:player_unlock(),
            l_wet:player_speed(),
            l_wet:player_telepos(),
            l_wet:player_hunger(),
            l_wet:player_announce(),
            l_wet:player_advance()
        )
    end
}, {
    prefab = "entity",
    name = "物品或生物",
    icon = "filter_gardening",
    ui = function()
        return l_wet:PackLines(
            l_wet:ent_near(),
            l_wet:ent_plant(),
            l_wet:ent_beef(),
            l_wet:ent_all(),
            l_wet:ent_spawn()
        )
    end
},{
    prefab = "role",
    name = "角色专属",
    icon = "station_celestial",
    ui = function()
        return l_wet:PackRoleStats()
    end
},{
    prefab = "modder1",
    name = isHuxi and "功能调试" or "预留功能",
    icon = "yellowmooneye",
    ui = function()
        return isHuxi and
            l_wet:PackLines(
                l_wet:test_boss(),
                l_wet:test_treerock(),
                l_wet:test_beebox()
            ) or l_wet:test_show()
    end
}, {
    prefab = "modder2",
    name = "预留功能",
    icon = "station_science",
    ui = function()
        return l_wet:test_show()
    end
},}