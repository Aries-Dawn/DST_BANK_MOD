

GLOBAL.setmetatable(env, {
    __index = function(k, v)
        return GLOBAL.rawget(GLOBAL, v)
    end
})

c_util, e_util, h_util, i_util, m_util, p_util, t_util, s_mana, u_util, d_util = 
require "util/calcutil",
require "util/entutil",
require "util/hudutil",
require "util/inpututil",
require "util/modutil",
require "util/playerutil",
require "util/tableutil",
require "util/settingmanager",
require "util/userutil",
require "util/threadutil"


local function import_mod_name(m_name)
    modimport("modtable/" .. m_name .. ".lua")
end
local function iMod(m_name)
    if type(m_name) == "table" then
        t_util:IPairs(m_name, import_mod_name)
    else
        import_mod_name(m_name or {})
    end
end

iMod("preload")
local mod_table = {
    {
        {"sw_CB"},
        {"远控面板", "Too Many", "T键"},
        2,
    },
    {
        "sw_ann",
        {"快捷宣告","Status Announcements"},
        4,
    },
    {
        "littledro",
        {"排队论加强","quickactionforactionqueue",},
        3,
    },
}

local mods = require "data/modtable"
t_util:IPairs(mod_table, function(moddata)
    local modconf, banlist, mod_name = unpack(moddata)
    if not m_util:IsTurnOn(modconf, modname) then
        return
    end
    local modname_con = m_util:IsInBan(banlist)
    if modname_con then
        local deedname = type(banlist) == "table" and banlist[1] or banlist
        t_util:Add(mods.clash, modname_con)
        t_util:Add(mods.close, deedname)
    else
        iMod(mod_name)
    end
end)