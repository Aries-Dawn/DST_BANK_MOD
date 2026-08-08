

local default_data = {
    newline = true, 
    prefix = 11, 
    file = "default", 
    emoji = true, 
    explicit = true, 
    unit = "T", 
    rain = true, 
    total = "second", 
    mine = "ping",  
    printcode = true, 
    
    key_pub = "csa",    
    key_pri = "sa",     
    count = "ground", 
    merge = false, 
    equip = true, 
    press_true = true, 
    _lock_system = false, 
    _lock_announce = false,
    fuzzy = 2,
}
local save_id, str_show = "sw_ann", "快捷宣告"
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)

local Prefix = {{"\238\132\128", "\238\132\129"}, 
{"\238\132\132", "\238\132\131"}, 
{"\238\128\128", "\238\128\129"}, 
{"\238\128\129", "\238\128\128"}, {"\238\128\130", "\238\128\131"}, 
{"\238\128\131", "\238\128\130"}, {"\238\128\133", "\238\128\132"}, 
{"\238\128\134", "\238\128\137"}, 
{"\238\136\128", "\238\136\129"}, 
{"\238\136\129", "\238\136\128"}, {"\238\136\130", "\238\136\131"}, 
{"\238\136\131", "\238\136\130"}}

local tags_paper ={"blueprint", "sketch", "tacklesketch"}
local str_status = "controls.status."
local default_thresholds = {0.15, 0.35, 0.55, 0.75}
local str_thresholds = {"EMPTY", "LOW", "MID", "HIGH", "FULL"}
local hud_data = {} 
local ANT = {} 
local slot_data, ent_data, ents_data, skilltree_data, pop_data = {}, {}, {}, {}, {}
local id_stew, id_bundle_info = "_hx_stewer_data", "_huxi_bundle_info"
local img_ann = "horn"
local press_data = {
    a = {
        name = "ALT",
        fn = function()
            if save_data.press_true then
                return TheInput:IsControlPressed(CONTROL_FORCE_INSPECT)
            else
                return TheInput:IsKeyDown(KEY_ALT)
            end
        end
    },
    ca = {
        name = "CTRL+ALT",
        fn = function()
            if save_data.press_true then
                return TheInput:IsControlPressed(CONTROL_FORCE_STACK)
            else
                return TheInput:IsKeyDown(KEY_CTRL)
            end
        end
    },
    sa = {
        name = "SHIFT+ALT",
        fn = function()
            if save_data.press_true then
                return TheInput:IsControlPressed(CONTROL_FORCE_TRADE)
            else
                return TheInput:IsKeyDown(KEY_SHIFT)
            end
        end
    },
    csa = {
        name = "CTL+SFT+ALT",
        fn = function()
            if save_data.press_true then
                return TheInput:IsControlPressed(CONTROL_FORCE_STACK) and TheInput:IsControlPressed(CONTROL_FORCE_TRADE)
            else
                return TheInput:IsKeyDown(KEY_SHIFT) and TheInput:IsKeyDown(KEY_CTRL)
            end
        end
    }
}
local key_press_get = t_util:PairToIPair(press_data, function(key, t)
    return {
        data = key,
        description = t.name
    }
end)



local function pressBtn(ispublic)
    local press = save_data[ispublic and "key_pub" or "key_pri"]
    local fn = press and press_data[press] and press_data[press].fn
    return fn and fn()
end

local function isWhisper()
    local pub, pri = pressBtn(true), pressBtn(false)
    if pub and pri then
        local len_pub, len_pri = tostring(save_data.key_pub):len(), tostring(save_data.key_pri):len()
        return len_pri > len_pub
    end
    return pri
end

local net = t_util:GetMetaIndex(TheNet)
local _Say = net.Say
net.Say = function(self, str, whisper, lock, ...)
    return _Say(self, str, whisper, save_data._lock_system, ...)
end
local function getMsgTable(str, prefab)
    if type(str) ~= "string" then
        return
    end
    
    
    local ant_player, ant_defalut, prefab = ANT[save_data.file], ANT.default, prefab or (ThePlayer and ThePlayer.prefab) or "default"
    prefab, str = prefab:upper(), str:upper()
    return t_util:GetRecur(ant_player and ant_player[prefab], str) or t_util:GetRecur(ant_player and ant_player.DEFAULT, str) or
                        t_util:GetRecur(ant_defalut[prefab], str) or t_util:GetRecur(ant_defalut.DEFAULT, str)
end

local InCooldown
local function toAnnounce(str, rmb, ignore_newline, always_public)
    if type(str) ~= "string" then
        return
    end
    
    if save_data.newline and not ignore_newline then
        local _str = string.gsub(str, "\n", "\t")
        str = ""
        for w in string.gmatch(_str, "[^\t]+") do
            local __str = str ~= "" and str .. "\t" .. w or w
            if __str:utf8len() <= 150 then
                str = __str
            end
        end
    end
    
    local str_prefix = ""
    if save_data.prefix ~= 0 then
        local prefix_t = Prefix[save_data.prefix] or Prefix[1]
        str_prefix = rmb and prefix_t[2] or prefix_t[1]
    end
    
    str = str_prefix .." ".. str
    local isWhisper = (always_public == true and {false} or {isWhisper()})[1]
    
    local str_replace = getMsgTable("replace")
    if type(str_replace) == "table" then
        t_util:IPairs(str_replace, function(replace)
            if type(replace) == "table" then
                local old, new = replace[1], replace[2]
                if type(old) == "string" and type(new) == "string" then
                    str = str:gsub(old, new)
                end
            end
        end)
    end
    _Say(TheNet, str, isWhisper, save_data._lock_announce)
    return true
end

local function loadAnnounce(t)
    assert(type(t) == "table", "语料包非法导入！")
    local id, name = t.ID, t.NAME
    assert(id and name and not ANT[id], "语料包注册失败，请检查ID和NAME")
    ANT[id] = t
end



local function getMessage(str, prefab)
    local ms_id, message = t_util:GetRandomItem(getMsgTable(str, prefab))
    return type(ms_id) == "number" and type(message) == "string" and message
end
local function hasEmoji(emoji)
    if save_data.emoji and type(emoji) == "string" then
        emoji = emoji:lower()
        local item_type = t_util:GetElement(EMOJI_ITEMS or {}, function(item_type, data)
            return data.input_name == emoji and item_type
        end)
        return item_type and TheInventory:CheckOwnership(item_type) and emoji
    end
end
local function getStatEmoji(stat)
    local errorstring = "emoji非法, 请联系开发者"
    if type(stat) ~= "string" then
        return errorstring
    end
    local emoji = getMessage("stat_emoji." .. stat)
    if hasEmoji(emoji) then
        return ":" .. emoji
    end
    return getMessage("stat_name." .. stat) or errorstring
end

local function uiFocus(w)
    return h_util:IsValid(w) and w.focus and w
end

local function pcode(...)
    if save_data.printcode then
        return print(...)
    end
end

local function pent(ent)
    t_util:JoinDebug(ent)
end

local function getPrefabCount(prefab, range, allowTags, banTags, allowAnims, banAnims, pos, func)
    if not banTags and save_data.count == "all" then
        banTags = {'FX','DECOR','NOCLICK', 'player'}
    end
    local ents = e_util:FindEnts(pos, prefab, range, allowTags, banTags, allowAnims, banAnims, func)
    local count = 0
	t_util:IPairs(ents, function (ent)
		count = count + e_util:GetStackSize(ent)
	end)
	return count
end




local function getName(ent, inst, notprefab)
    local prefab = type(ent) == "string" and ent or (e_util:IsValid(ent) and ent.prefab)
    if prefab and not notprefab then
        
        local name = hasEmoji(getMessage("reemoji."..prefab))
        if name then return ":"..name..":" end
        
        name = getMessage("rename." .. prefab) or STRINGS.NAMES[prefab:upper()]
        if name then return name end
    end
    local function GetEntityName(target)
        if e_util:IsValid(target) then
            local name = target:GetBasicDisplayName()
            return name ~= "MISSING NAME" and name
        end
    end
    return GetEntityName(ent) or GetEntityName(inst) or prefab or getMessage("rename.unknown_item") or ""
end


local function getContainerName(inst)
    local prefab = inst.prefab
    if not prefab then
        return getName("unknown_container")
    end
    if prefab:find("beard_sack") then
        return getName("beardhair")
    elseif prefab == "shadow_container" then
        prefab = "magician_chest"
    elseif prefab == "rabbitkinghorn_container" then
        prefab = "rabbitkinghorn_chest"
    elseif prefab == "bundle_container" then
        return STRINGS.SKIN_NAMES.bundle_vintage or e_util:GetPrefabName("giftwrap")
    end
    return getName(prefab, inst)
end



local tags = {"structure", "_container", "stewer"}
local StewerFn = {}
local function IsStewer(ent)
    if e_util:IsValid(ent) and ent:HasTags(tags) then    
        local container = e_util:GetContainer(ent)
        local btn = container and container:GetWidget() and container:GetWidget().buttoninfo
        return btn and btn.fn and btn.validfn and btn
    end
end
local function saveStewerData(cont)
    local container = e_util:GetContainer(cont)
    if not container then return end
    local data = {
        prefab = cont.prefab,
        num = container:GetNumSlots(),
        foods = {},
        time = GetTime(),
    }
    local null
    for i = 1, data.num do
        local item = container:GetItemInSlot(i)
        local prefab = item and item.prefab
        if prefab then
            data.foods[i] = prefab
        else
            null = true
            break
        end
    end
    if not null then
        cont[id_stew] = data
    end
end

local function toCountWorldEntity(ent, name, count)
    
    local message
    if e_util:IsValid(ent) and ent:HasTag("_inventoryitem") then
        local count_near = getPrefabCount(ent.prefab, 4, nil, { 'FX', 'DECOR', 'INLIMBO', 'NOCLICK', 'player'})
        if count_near == count then
            message = getMessage("count.here")
        end
    end
    message = message or getMessage("count."..(count == 1 and "one" or "many"))
    local ret = {COUNT = count, NAME = name}
    return message and type(name)=="string" and subfmt(message, ret)
end

local function onPPopupLeftAnnounce(pop)
    return toAnnounce(t_util:IGetElement(pop_data, function(fn)
        return fn(pop)
    end))
end

local function onTabLeftAnnounce(tab)
    local function resub(str, ret)
        local msg = getMessage(str)
        return toAnnounce(msg and subfmt(msg, ret), nil, nil, true)
    end
    
end

local function onSTLeftAnnounce(st)
    return toAnnounce(t_util:IGetElement(skilltree_data, function(fn)
        return fn(st)
    end), nil, true)
end

local function onHudLeftAnnounce(hud)
    local message
    if TheInput:GetHUDEntityUnderMouse() then
        
        message = t_util:GetElement(hud_data, function(str_w, fn_getmessage)
            local w = uiFocus(t_util:GetRecur(hud, str_w))
            return w and fn_getmessage(w)
        end)
    else
        local function onEntLeftAnnounce(ent, name, count)
            local prefab = ent and ent.prefab
            if prefab then
                pcode(prefab)
                pent(ent)
                message = t_util:IGetElement(ent_data, function(fn)
                    return fn(ent, name, count)
                end) or toCountWorldEntity(ent, name, count)
            end
        end
        local ent = TheInput:GetWorldEntityUnderMouse()
        if ent and ent.prefab then
            onEntLeftAnnounce(ent, getName(ent.prefab, ent), getPrefabCount(ent.prefab))
        else
            
            local pos = TheInput:GetWorldPosition()
            local ents = e_util:FindEnts(pos, nil, 8, nil, {"inlimbo", "player", "huxi"})
            message = t_util:IGetElement(ents_data, function(fn)
                return fn(ents, pos)
            end)
            ent = ents[1]
            if not message and ent then
                
                local pos_near = ent.prefab and ent.Transform and ent:GetPosition()
                if pos_near and c_util:GetDist(pos.x, pos.z, pos_near.x, pos_near.z) < save_data.fuzzy then
                    onEntLeftAnnounce(ent, getName(ent.prefab, ent), getPrefabCount(ent.prefab, nil, nil, {"inlimbo", "player", "huxi"}))
                end
            end
        end
    end
    return toAnnounce(message)
end

local function addHUDStringData(str, fn_getmessage)
    hud_data[str] = fn_getmessage
end

local function addCtrlsData(str, fn_getmessage)
    return addHUDStringData("controls." .. str, fn_getmessage)
end



local function addSlotFn(fn_result)
    table.insert(slot_data, fn_result)
end
local function addEntFn(fn)
    table.insert(ent_data, fn)
end
local function addEntsFn(fn)
    table.insert(ents_data, fn)
end
local function addSTFn(fn)
    table.insert(skilltree_data, fn)
end
local function addPopFn(fn)
    table.insert(pop_data, fn)
end







local function registHUDstat(str_hud, stat_name, value_fn, num_tolds, str_tolds, prefab_fn)
    assert(type(stat_name) == "string" or type(stat_name) == "function", "非法注册")
    assert(type(str_hud) == "string" and type(value_fn) == "function", "非法注册")
    assert(not num_tolds or type(num_tolds) == "table", "非法注册")
    assert(not str_tolds or type(str_tolds) == "table", "非法注册")
    assert(not prefab_fn or type(prefab_fn) == "function", "非法注册")
    addHUDStringData(str_hud, function(w)
        local cur, max = value_fn(w)
        cur, max = tonumber(cur), tonumber(max)
        if not cur or not max then
            return
        end
        num_tolds, str_tolds = num_tolds or default_thresholds, str_tolds or str_thresholds 
        local rate = cur / max
        local threshold = str_tolds[t_util:NumThreshold(rate, num_tolds)]
        stat_name = type(stat_name) == "function" and stat_name(w) or stat_name
        prefab_fn = prefab_fn or function()
            return ThePlayer.weremode and ThePlayer.weremode:value() ~= 0 and "ANIMAL"
        end
        local str = getMessage(stat_name .. "." .. threshold, prefab_fn(w))
        if not str then return end
        local stat_emoji = getStatEmoji(stat_name)
        return save_data.explicit and stat_emoji and string.format("(%s: %d/%d) %s", stat_emoji, cur, max, str) or
                   string.format("%s", str)
    end)
end
local function registstatus_ui_fn(num_max, num_min)
    return function(w)
        return tostring(w.num):match("(%d+)") or num_min or 0, tostring(w.maxnum):match("(%d+)") or num_max or 100
    end
end

local function registstatus(str_ui, stat_name, value_fn, num_tolds, str_tolds, prefab_fn)
    registHUDstat(str_status..str_ui, stat_name, value_fn or registstatus_ui_fn(), num_tolds, str_tolds, prefab_fn)
end

local num_pings = {5, 30, 80, 500}
local str_pings = {"best", "good", "normal", "bad", "worst"}
local fn_total = {
    ping = {
        name = "宣告玩家延迟",
        fn = function()
            local ping = TheNet:GetAveragePing()
            local threshold = str_pings[t_util:NumThreshold(ping, num_pings)]
            local str = getMessage("ping." .. threshold)
            local message = subfmt(str, {
                PING = ping
            })
            local emoji = hasEmoji(getMessage("stat_emoji.ping"))
            if emoji then
                message = ":" .. emoji .. ":" .. message
            end
            return message
        end
    },
    day = {
        name = "宣告世界天数",
        fn = function()
            local saver = m_util:GetSaver()
            if saver then
                local DAY1 = saver:GetWorldDays()
                local DAY2 = ThePlayer.Network:GetPlayerAge()
                local message = getMessage("world_day")
                return message and subfmt(message, {
                    DAY1 = DAY1,
                    DAY2 = DAY2
                })
            end
        end
    },
    second = {
        name = "宣告剩余秒数",
        fn = function()
            local saver = m_util:GetSaver()
            if saver then
                local fb_db = t_util:GetRecur(TheWorld, "net.components.clock.GetDebugString")
                if not fb_db then
                    return
                end
    
                local fn_env = c_util:GetFnEnv(fb_db)
                local TIME_TODAY = saver:GetTotalDayTime() - saver:GetTodayTime()
                local id_phase = fn_env._phase and fn_env._phase:value() or 1
                local phase_names = fn_env.PHASE_NAMES or {}
                local phase = phase_names[id_phase] or ""
                local PHASE_NAME = t_util:GetRecur(STRINGS, "UI.SERVERLISTINGSCREEN.PHASES." .. phase:upper())
                if not PHASE_NAME then
                    return
                end
    
                local TIME_PHASE = fn_env._remainingtimeinphase and fn_env._remainingtimeinphase:value() or 0
                TIME_TODAY, TIME_PHASE = math.floor(TIME_TODAY), math.floor(TIME_PHASE)
                local message = getMessage("second." .. (TIME_TODAY == TIME_PHASE and "only" or "total"))
                return message and subfmt(message, {
                    TIME_TODAY = TIME_TODAY,
                    TIME_PHASE = TIME_PHASE,
                    PHASE_NAME = PHASE_NAME
                })
            end
        end,
    },
    data = {
        name = "宣告现实时间",
        fn = function()
            return os.date(getMessage("date"))
        end,
    },
    fps = {
        name = "宣告游戏帧率",
        fn = function()
            local num = TheSim:GetFPS()
            local w, h = TheSim:GetScreenSize()
            local message = getMessage("fps")
            return message and subfmt(message, {
                FPS = string.format("%d", num),
                WIDTH = w,
                HEIGHT = h,
            })
        end
    },
    pos = {
        name = "宣告当前坐标",
        fn = function(data)
            local x, _, z = ThePlayer.Transform:GetWorldPosition()
            local message = getMessage("pos")
            return message and subfmt(message, {
                X = string.format("%.2f", x),
                Z = string.format("%.2f", z),
            })
        end
    }
}

loadAnnounce(require("data/announce_default"))
loadAnnounce(require "data/announce_cat")
loadAnnounce(require "data/announce_meow")
loadAnnounce(require "data/announce_nie")
loadAnnounce(require "data/announce_time")

local function getAvatarData(ui)
    if ui then
        return ui.data or getAvatarData(ui.parent)
    end
end
local function getAvatarName(ui)
    local p_data = getAvatarData(ui)
    local name = p_data and p_data.name
    return ThePlayer and p_data and ThePlayer.userid == p_data.userid and getMessage("skilltree.i") or name or getMessage("skilltree.i") or ""
end

local function GetEquipSkin(slot, data)
    local status, EquipSlot = pcall(require, "equipslotutil")
    if not status then return end
    data = data or (ThePlayer and TheNet:GetClientTableForUser(ThePlayer.userid))
    local name = data and data.equip and data.equip[EquipSlot.ToID(slot)]
    if not name or name == "" then return end
    pcode(name)
    pent(p_util:GetEquip(slot))
    return STRINGS.NAMES[string.upper(name)] or GetSkinName(name)
end
local function GetBodySkin(slot, data)
    data = data or (ThePlayer and TheNet:GetClientTableForUser(ThePlayer.userid))
    local name = slot and data and data[slot]
    if not name then return end
    pcode(name)
    pent(p_util:GetEquip(slot))
    return STRINGS.NAMES[string.upper(name)] or GetSkinName(name)
end

local function announceESlot(slot, ui)
    local adj = slot and getMessage("equip.slot." .. slot) or getMessage("equip.slot.default")
    local p_data = getAvatarData(ui)
    local namestr = GetEquipSkin(slot, p_data) or GetBodySkin(slot, p_data)
    if not (adj and namestr) then
        return
    end
    local message = getMessage("equip.avatar")
    return message and subfmt(message, {
        ADJ = adj,
        ITEM_NAME = namestr,
        PLAYER = getAvatarName(ui),
    })
end

addPopFn(function(pop)
    local e_data = {
        head_equip_image = EQUIPSLOTS.HEAD,
        hand_equip_image = EQUIPSLOTS.HANDS,
        body_equip_image = EQUIPSLOTS.BODY,
    }
    local slot = t_util:GetElement(e_data, function(img, slot)
        return uiFocus(pop[img]) and slot
    end)
    return announceESlot(slot, pop)
end)

addPopFn(function(pop)
    local b_data = {
        body_image = "body_skin",
        hand_image = "hand_skin",
        legs_image = "legs_skin",
        feet_image = "feet_skin",
        base_image = "base_skin",
    }
    local slot = t_util:GetElement(b_data, function(img, slot)
        return uiFocus(pop[img]) and slot
    end)
    return announceESlot(slot, pop)
end)

addSTFn(function(st)
    local root = st.root
    if not root then return end
    if uiFocus(root.xpicon) or uiFocus(root.xptotal) or uiFocus(root.xp_tospend) then
        local xp = root.xptotal and root.xptotal:GetString()
        if xp then
            local message = getMessage("skilltree.xp")
            return message and subfmt(message, {
                XP = xp,
                PLAYER = getAvatarName(st),
            })
        end
    end
end)

addSTFn(function(st)
    local skill_data = t_util:GetElement(st.skillgraphics or {}, function(skill, data)
        return uiFocus(data.button) and {skill = skill, status = data.status or {}}
    end)
    local skill_name = skill_data and skill_data.skill
    local info = skill_name and st.skilltreedef[skill_name]
    if not (info and info.title) then return end
    pcode(skill_name)
    local ret = {PLAYER = getAvatarName(st), SKILL_NAME = info.title, SKILL_DESC = info.desc}
    local str = "unactivatable"
    if skill_data.status.activated then
        str = "activated"
    elseif skill_data.status.activatable then
        str = "activatable"
    end
    local message = getMessage("skilltree."..str)
    return message and subfmt(message, ret)
end)

addEntsFn(function(ents)
    local ent = t_util:IGetElement(ents, function(ent)
        return ent.prefab == "icefishing_hole" and ent
    end)
    if ent then
        pcode(ent.prefab)
        pent(ent)
        local name = getName("icefishing_hole")
        return name and toCountWorldEntity(ent, name, 1)
    end
end)

addEntsFn(function(ents)
    local ent = t_util:IGetElement(ents, function(ent)
        return ent:HasTags({"antlion_sinkhole","antlion_sinkhole_blocker"}) and ent
    end)
    if ent then
        pcode(ent.prefab)
        pent(ent)
        local name = getName("antlion_hole")
        return name and toCountWorldEntity(ent, name, 1)
    end
end)

addEntsFn(function(ents)
    local ent = t_util:IGetElement(ents, function(ent)
        return ent:HasTags({"oceanfishable", "oceanfishinghookable"}) and ent
    end)
    if ent then
        pcode(ent.prefab)
        pent(ent)
        local str = STRINGS.UI.OBJECTOWNERSHIP
        local adj = STRINGS.UI.CUSTOMIZATIONSCREEN.OCEAN_SHOAL
        local name = str and adj and subfmt(str, {owner = ent.name, object = adj})
        return name and toCountWorldEntity(ent, name, 1)
    end
end)

local function getFoodADJ(prefab)
    local adj = ""
    local hea, san, hun = hasEmoji("heart"), hasEmoji("sanity"), hasEmoji("hunger")
    if hea and san and hun then
        local edible = e_util:ClonePrefab(prefab).components.edible
        if edible then
            local health = edible.spice == "SPICE_SALT" and edible.healthvalue * 1.25 or edible.healthvalue
            local sanity = edible.sanityvalue
            local hunger = edible.hungervalue
            if type(health) == "number" and type(sanity) == "number" and type(hunger) == "number" then
                return string.format("(:%s:%s:%s:%s:%s:%s)", hea, health, san, sanity, hun, hunger)
            end
        end
    end
    return adj
end
addEntFn(function(ent, name, count)
    if not IsStewer(ent) then return end
    local cont_data = ent[id_stew]
    local now = GetTime()
    local function getCookTime()
        if not cont_data then return end
        local cook_product, cook_pct = require("cooking").CalculateRecipe(ent.prefab, cont_data.foods)
        if not cook_pct then return end
        return cook_product, cook_pct * TUNING.BASE_COOK_TIME
    end
    local cook_product, cook_time = getCookTime()
    local msg
    local ret = {
        FIRE = getMessage("cookpot.fire"),
        WAY = getMessage("cookpot.way"),
        COOKPOT = getName(ent)
    }
    if p_util:GetMouseActionSoft({"HARVEST"}, ent) then
        local _, sb_food = ent.AnimState:GetSymbolOverride("swap_cooked")
        local _, sb_spice = ent.AnimState:GetSymbolOverride("swap_garnish")
        local prefab_food = sb_food and t_util:GetElement(_G.Prefabs, function(prefab)
            return c_util:HashEqual(sb_food, prefab) and prefab
        end)
        local prefab_spice = sb_spice and t_util:IGetElement({"spice_garlic", "spice_sugar", "spice_chili", "spice_salt"}, function(prefab)
            return c_util:HashEqual(sb_spice, prefab) and prefab
        end)
        prefab_food = prefab_spice and prefab_food.."_"..prefab_spice or prefab_food
        ret.FOOD = e_util:ClonePrefab(prefab_food).name
        ret.ADJ = getFoodADJ(prefab_food)
        if cook_product and cook_product == prefab_food and cont_data.time + cook_time + 60 > now then
            msg = "cookpot.me"
        else
            msg = "cookpot.he.ed"
        end
    elseif e_util:IsAnim({"cooking_loop","cooking_pst"}, ent) then
        if cook_product and cont_data.time + cook_time >= now then
            ret.FOOD = e_util:ClonePrefab(cook_product).name
            ret.ADJ = getFoodADJ(cook_product)
            msg = "cookpot.me"
        else
            msg = "cookpot.he.ing"
        end
    end
    msg = getMessage(msg)
    return msg and toAnnounce(subfmt(msg, ret))
end)

addEntFn(function(ent, name)
    if not (ent:HasTag("player") and ent.name) then return end
    if ent == ThePlayer then
        local fn = save_data.mine and fn_total[save_data.mine] and fn_total[save_data.mine].fn
        return fn and fn()
    else
        local ret = {PLAYER = ent.name}
        local item = p_util:GetActiveItem()
        local str
        if item then
            pcode(item.prefab)
            pent(item)
            ret.ITEM_NAME = getName(item, nil, true)
            ret.COUNT = e_util:GetStackSize(item)
            str = ret.COUNT == 1 and "item" or "items"
        else
            local g_me, g_ent = ThePlayer:HasTag("playerghost"), ent:HasTag("playerghost")
            if g_me and g_ent then
                str = "ghost.we"
            elseif g_me then
                str = "ghost.me"
            elseif g_ent then
                str = "ghost.ent"
            else
                str = "greet"
            end
        end
        local message = getMessage("player." .. str)
        return message and subfmt(message, ret)
    end
end)

local function parse_line(line)
    local name, count, time

    
    if not line:find(":") then
        name = line
        count = 1
    else
        local left, right = line:match("^(.-):(.*)$")
        
        local name_part, count_str = left:match("^(.-)%((%d+)%)$")
        if name_part then
            name = name_part
            count = tonumber(count_str) or 1  
        else
            name = left
            count = 1
        end

        
        local has_digit = right:find("%d")
        if has_digit then
            local time_str = right:match("%d+")  
            time = tonumber(time_str)
        else
            name = nil  
        end
    end

    return name, count, time
end
local function getBundle(ent)
    if not ent:HasOneOfTags({"unwrappable", "bundle"}) then
        return
    end
    local ctrls = h_util:GetControls()
    local hover = ctrls.hover
    local contents = {}
    local str
    if hover then
        if hover.insightText then 
            str = hover.insightText.raw_text or ""
            for line in str:gmatch("([^\n]+)") do
                local count = tonumber(line:match("%(%D*(%d+)"))
                if count then
                    local prefab = line:match("prefab=([^>]+)")
                    local name = line:match('<color=.->(.-)</color>')
                    table.insert(contents, {
                        NAME = prefab and getName(prefab) or name or "",
                        COUNT = count
                    })
                end
            end
        elseif m_util:EnableShowme() and hover.text then 
            str = hover.text:GetString()
            local name_start = e_util:GetPrefabName(ent.prefab, ent)
            local start
            for line in str:gmatch("[^\r\n]+") do
                if start then
                    local name, count, time = parse_line(line)
                    if name and c_util:TrimString(name) ~= "" then
                        table.insert(contents, {
                            NAME = name,
                            COUNT = count,
                        })
                    end
                end
                if line:rfind_plain(name_start) then
                    start = true
                end
            end
        elseif ent[id_bundle_info] then
            local data = ent[id_bundle_info]
            t_util:Pairs(data, function(slot, info)
                local prefab = info.prefab
                local count = tonumber(info.stack)
                if prefab and count then
                    table.insert(contents, {
                        NAME = getName(prefab),
                        COUNT = count
                    })
                end
            end)
        end
    end
    if #contents > 0 then
        local rets_str = t_util:IPairToIPair(contents, function(ret)
            if ret.COUNT > 1 then
                return subfmt(getMessage("count.bundle") or "", ret)
            else
                return ret.NAME
            end
        end)
        return table.concat(rets_str, ", ")
    end
end
addEntFn(function(ent, name, count)
    local str = getBundle(ent)
    if not str then return end
    local msg = getMessage("count."..(count > 1 and "many_bundle" or "one_bundle"))
    return msg and subfmt(msg, {
        NAME = name,
        COUNT = count,
        BUNDLE = str,
    })
end)

addEntFn(function(ent, name, count)
    if count == 0 and IsEntityDead(ent) then
        local msg = getMessage("defeat")
        return msg and subfmt(msg, {
            NAME = name,
        })
    end
end)

addEntFn(function(ent, name, count)
    if not ent:HasTag("tree") then return end
    local function IsTall(ent)
        return e_util:IsAnim(function(anim)
            return anim:find("tall")
        end, ent)
    end
    if not IsTall(ent) then return end
    local num = getPrefabCount(ent.prefab, nil, nil, nil, nil, nil, nil, IsTall)
    local message = getMessage("tree."..(num == count and "all" or "some"))
    return message and subfmt(message, {
        COUNT = count,
        NAME = name,
        NUM = num,
    })
end)

addEntFn(function(ent, name, count)
    if table.contains(tags_paper, ent.prefab) then
        local name_true = getName(ent, nil, true)
        if count > 1 then
            name = getMessage("item.paper."..ent.prefab)
            local message = getMessage("paper")
            return name and message and subfmt(message, {
                COUNT = count,
                NAME = name,
                ITEM_NAME = name_true,
            })
        else
            return toCountWorldEntity(ent, name_true, count)
        end
    end
end)

addEntFn(function(ent, name, count)
    if ent.prefab:find("deer_antler") then
        count = getPrefabCount({"deer_antler","deer_antler1","deer_antler2","deer_antler3"})
        return toCountWorldEntity(ent, name, count)
    end
end)

addEntFn(function(ent, name, count)
    if ent.prefab == "meatrack" and count > 1 then
        local anim = e_util:GetAnim(ent)
        if anim and table.contains({"idle_full", "drying_loop"}, anim) then
            local num_full = getPrefabCount(ent.prefab, nil, nil, nil, {"idle_full"})
            local num_idle = getPrefabCount(prefab, nil, nil, nil, {"drying_loop", "idle_full"})
            local is_full = anim == "idle_full"
            local num = is_full and num_full or num_idle
            local adj = getMessage("meatrack.adj."..(is_full and "full" or "fresh"))
            if adj then
                local message = getMessage("meatrack."..(count == num and "all" or "some"))
                local ret = {ADJ = adj, NUM = num, COUNT = count, NAME = name }
                return message and subfmt(message, ret)
            end
        end
    end
end)

addEntFn(function(ent, name, count)
    if ent.prefab == "beebox" and e_util:IsAnim({"honey1", "honey2", "honey3"}, ent) and count > 1 then
        local num_full = getPrefabCount(ent.prefab, nil, nil, nil, {"honey3"})
        local num_have = getPrefabCount(ent.prefab, nil, nil, nil, {"honey1", "honey2", "honey3"})
        local is_full = e_util:IsAnim("honey3", ent)
        local num = is_full and num_full or num_have
        local adj = getMessage("honey.adj."..(is_full and "full" or "have"))
        if adj then
            local message = getMessage("honey."..(count == num and "all" or "some"))
            local ret = {ADJ = adj, NUM = num, COUNT = count, NAME = name }
            return message and subfmt(message, ret)
        end
    end
end)

addEntFn(function(ent, name, count)
    if ent.prefab == "terrarium" then
        local off = ent:HasTag("trader") or ent:HasTag("alltrader")
        local adj = getMessage("count.adj."..(off and "off" or "on"))
        if adj then
            return toCountWorldEntity(ent, name..adj, 1)
        end
    end
end)

addEntFn(function(ent, name, count)
    if not (ent:HasTag("farm_plant") and count > 1) then
        return
    end
    local anim = e_util:GetAnim(ent)
    if not anim then return end
    local num = 0
    local prefab = ent.prefab
    local stat
    if anim == "crop_seed" then
        stat = "seed"
        num = getPrefabCount(prefab, nil, {"farm_plant"}, nil, anim)
    elseif table.contains({"crop_sprout", "crop_small", "crop_med"}, anim) then
        stat = "grow"
        num = getPrefabCount(prefab, nil, {"farm_plant"}, nil, {"crop_sprout", "crop_small", "crop_med"})
    elseif anim == "crop_full" then
        stat = "full"
        num = getPrefabCount(prefab, nil, {"farm_plant"}, nil, anim)
    elseif anim == "crop_oversized" then
        stat = "over"
        num = getPrefabCount(prefab, nil, {"farm_plant"}, nil, anim)
    elseif table.contains({"crop_rot", "crop_rot_oversized"}, anim) then
        stat = "rot"
        num = getPrefabCount(prefab, nil, {"farm_plant"}, nil, {"crop_rot", "crop_rot_oversized"})
    end
    if stat then
        local adj = getMessage("crop.adj."..stat)
        if adj then
            local message = getMessage("crop."..(num == count and "equal" or "describe"))
            return message and subfmt(message, {
                NAME = name,
                NUM = num,
                ADJ = adj,
                COUNT = count,
            })
        end
    end
end)

local loose_plants = {"lureplant", "bullkelp_plant"}    
local npick_plants = {"bambootree", "bush_vine", "lureplant"}   
addEntFn(function(ent, name, count)
    local prefab = ent.prefab
    if (ent:HasTag("plant") or ent:HasTag("planted") or ent:HasTag("kelp")) 
    and (not ent:HasTag("tree"))
    and (not ent:HasTag("farm_plant"))
    and getPrefabCount(prefab, 10, nil, nil, nil, nil, ent:GetPosition()) > (table.contains(loose_plants, prefab) and 3 or 9) then
        local anim_dead = {"idle_dead", "dead", "dead1"}
        local anim_idle = {"idle", "sway", "idle_out", "taunt", "idle3", "idle_big"}
        local num = count
        local stat = ""
        if ent:HasTag("pickable") or (table.contains(npick_plants, prefab) and e_util:IsAnim(anim_idle, ent)) then
            num = getPrefabCount(prefab, nil, (not table.contains(npick_plants, prefab)) and {"pickable"}, nil, anim_idle)
            stat = "idle"
        elseif ent:HasTag("witherable") and e_util:IsAnim(anim_dead, ent) then
            num = getPrefabCount(prefab, nil, {"witherable"}, nil, anim_dead)
            stat = "dead"
        end
        local ret = {COUNT = count, NAME = name, ADJ = getMessage("plant.adj."..stat), NUM = num}
        local message
        if stat == "idle" or stat == "dead" then
            message = getMessage("plant."..(num == count and "equal" or "describe"))
        else
            message = getMessage("plant.default")
        end
        return message and subfmt(message, ret)
    end
end)

addEntFn(function(ent, name, count)
    if table.contains({"marbleshrub", "spiderden"}, ent.prefab) and e_util:IsAnim({"idle_tall", "cocoon_large"}, ent) then
        local num = getPrefabCount(ent.prefab, nil, nil, nil, {"idle_tall", "cocoon_large"})
        local str = "spiderden."
        local ret = {ADJ = getMessage(str.."adj") or "", NAME = name, COUNT = count, NUM = num}
        local sel = "less"
        if num == 1 then
            sel = "only"
        elseif num == count then
            sel = "equal"
        elseif count > num then
            sel = "greater"
        end
        local message = getMessage(str..sel)
        return message and subfmt(message, ret)
    end
end)

addEntFn(function(ent, name, count)
    if ent.prefab == "deer" then
        local num = getPrefabCount(ent.prefab, nil, nil, nil, nil, nil, function(ent)
            return ent and ent.AnimState and ent.AnimState:GetSymbolOverride("swap_antler_red")
        end)
        if num > 0 then
            local message = getMessage("deer")
            return message and subfmt(message, {NUM = num, COUNT = count, NAME = name})
        end
    end
end)

addEntFn(function(ent, name, count)
    if table.contains({"shadowthrall_centipede_head", "shadowthrall_centipede_body"}, ent.prefab)then
        local num = getPrefabCount("shadowthrall_centipede_head")
        return num > 0 and toCountWorldEntity(ent, name, math.ceil(num/2))
    end
end)
addEntFn(function(ent, name, count)
    return "worm_boss_dirt" == ent.prefab and toCountWorldEntity(ent, name, 1)
end)

addEntFn(function(ent, name)
    if ent.prefab == "townportal" then
        local message = getMessage("portal."..(e_util:IsAnim("idle_on_loop", ent) and "on" or "off"))
        return message and subfmt(message, {NAME = name})
    end
end)

addEntFn(function(ent, name)
    if ent:HasTag("fire") and not ent:HasTag("campfire") and not ent:HasTag("tree") then
        local message = getMessage("fire")
        local str = message and subfmt(message, {NAME = ent.prefab == "houndfire" and "" or name}) or ""
        if hasEmoji("fire") then
            str = ":fire::fire:"..str..":fire::fire:"
        end
        return str
    end
end)

addEntFn(function(ent, name)
    if ent:HasTag("burnt") and ent:HasTag("structure") then
        local message = getMessage("burnt")
        return message and subfmt(message, {NAME = name})
    end
end)

local function getHealthy(ent)
    local ctrls = h_util:GetControls()
    local hp, mp, str
    local hover = ctrls.hover
    if hover then
        if hover.insightText then 
            str = hover.insightText.raw_text
            if str then
                hp, mp = str:match("HEALTH>(%-?%d+%.*%d*)</color> / <color=HEALTH>(%-?%d+%.*%d*)")
            end
        elseif m_util:EnableShowme() and hover.text then 
            str = hover.text:GetString()
            hp, mp = str:match("(%-?%d+%.*%d*) / (%-?%d+%.*%d*)")
        end
    end
    if not (hp and mp) then
        if ent.dychealthbar then 
            str = ent.dychealthbar
            if str then
                hp, mp = str.dychp_net:value(), str.dychpmax_net:value()
            end
        
        elseif ctrls.epichealthbar then
            str = ctrls.epichealthbar
            if str and str.name_text and str.name_text:GetString() == ent.name and str.currenthealth_text and str.maxhealth_text then
                hp, mp = str.currenthealth_text:GetString():gsub(",",""), str.maxhealth_text:GetString():gsub(",","")
            end
        end
    end
    
    local boat_chs = not hp and ent:HasTag("boat") and t_util:GetRecur(ent, "components.healthsyncer")
    if boat_chs then
        mp = boat_chs.max_health
        local pct = boat_chs.GetPercent and boat_chs:GetPercent() or 1
        hp = mp and mp * pct
    end
    if tonumber(hp) and tonumber(mp) then
        return string.format("%.f", hp), string.format("%.f", mp)
    end
end
addEntFn(function(ent, name, count)
    local hp, mp = getHealthy(ent)
    if not hp then return end
    local msg = getMessage("count."..(count > 1 and "many_hea" or "one_hea"))
    return msg and toAnnounce(subfmt(msg, {
        NAME = name,
        COUNT = count,
        HP = hp,
        MP = mp,
        STAT = getStatEmoji("health"),
    }))
end)

addSlotFn(function(ret)
    local item, prefab = ret.ITEM, ret.PREFAB
    if prefab ~= "heatrock" then
        return
    end
    local skin_build = item and item.AnimState and item.AnimState:GetSkinBuild()
    skin_build = skin_build == "" and "heat_rock" or skin_build
    local hash_lookup = {}
    for i = 1, 5 do
        hash_lookup[hash(skin_build .. i .. ".tex")] = i
    end
    local _, image_hash = e_util:GetAtlasAndImage(item)
    if image_hash then
        local range = hash_lookup[image_hash]
        if range and range >= 1 and range <= 5 then
            local adj = getMessage("heatrock." .. range)
            if adj then
                ret.ITEM_NAME = adj .. getName(prefab, item)
            end
        end
    end
end)

addSlotFn(function(ret)
    local item = ret.ITEM
    if table.contains(tags_paper, ret.PREFAB) then
        ret.ITEM_NAME = getName(item, nil, true)
        if ret.COUNT > 1 then
            ret.PAPER_NAME = getMessage("item.paper." .. ret.PREFAB)
            local msg = getMessage("item.paper.announce")
            return ret.PAPER_NAME and msg and subfmt(msg, ret)
        end
    end
end)

addSlotFn(function(ret)
    local item, slot, tile = ret.ITEM, ret.SLOT, ret.TILE
    local cd = item:HasTag("rechargeable") and ret.ISMINE and type(tile.rechargetime) == "number" and tile.rechargepct and tile.rechargetime
    if not (cd and cd > 30) then return end
    local timeleft = math.floor(cd - (cd * tile.rechargepct))
    timeleft = timeleft <= 1 and 1 or timeleft+1
    local minute = math.floor(timeleft / 60)
    local second = timeleft % 60
    ret.TIME = string.format("%02d:%02d", minute, second)
    local stat = timeleft <= 1 and "over" or (timeleft <= 10 and "soon" or "left")
    local msg = getMessage("item.recharge." .. stat)
    return msg and subfmt(msg, ret)
end)

local function announceItem(cont_inst, slot)
    local tile = slot.tile
    local item = tile.item
    local prefab = item.prefab
    pcode(prefab, cont_inst.prefab)
    pent(item)
    local ismine = cont_inst == ThePlayer or cont_inst:HasTag("inlimbo")
    local container_name = getContainerName(cont_inst)
    local isself = ismine or c_util:TrimString(container_name) == ""
    local str = "item." .. (isself and "i." or "we.")
    local num = 0
    local flag_overflow
    p_util:GetSlotsFromAll(prefab, nil, function(item, cont)
        if ismine or cont == cont_inst then
            local size_stack = e_util:GetStackSize(item)
            if size_stack == 4096 then
                flag_overflow = true
            end
            num = size_stack + num
        end
    end, ismine and {"mouse", "body", "equip", "backpack"} or "container")
    local str_bundle = getBundle(item)
    str = str .. (num == 1 and "one." or "many.")
    local str_add = "perfect"
    if tile.percent then
        str_add = "percent.durability"
    elseif tile.hasspoilage then
        str_add = "percent.fresh"
    elseif str_bundle then
        str_add = "bundle"
    end
    local count = flag_overflow and "999+" or num
    local percent = string.format("%d%%", e_util:GetPercent(item))
    local result = {
        COUNT = count,
        ITEM_NAME = getName(prefab, item),
        CONTAINER_NAME = container_name,
        PERCENT = percent,
        BUNDLE = str_bundle,
        
        SLOT = slot,
        ISMINE = ismine,
        NUM = num,
        PREFAB = prefab,
        ITEM = item,
        TILE = tile,
    }
    
    local msg = getMessage(str.."prefab."..prefab.."."..str_add)
    if msg then
        return subfmt(msg, result)
    end
    
    local ret = t_util:IGetElement(slot_data, function(slot_fn)
        return slot_fn(result)
    end)
    if type(ret) == "string" then
        return ret
    end
    
    msg = getMessage(str..str_add)
    return msg and subfmt(msg, result)
end

local function announceSpace(inst, cont)
    local count = cont.GetNumSlots and cont.GetItems and cont:GetNumSlots()
    if not count then
        return
    end
    local str = getMessage("space." ..
                               (inst == ThePlayer and "player" or (inst:HasTag("inlimbo") and "inv" or "container")))
    t_util:Pairs(cont:GetItems() or {}, function(slot, item)
        count = count - (item and 1 or 0)
    end)
    return str and subfmt(str, {
        COUNT = count,
        CONTAINER_NAME = getContainerName(inst)
    })
end

local function announceBuild(slot, container_name)
    local cont_child = slot.parent and slot.parent.children
    local act_str, need, count, item_name
    t_util:Pairs(cont_child or {}, function(_, ui)
        if not type(ui) == "table" then
            return
        end
        if ui.text then
            act_str = type(ui.name) == "string" and ui.name
        elseif ui.focus then
            local prefab = ui.bgimage2 and type(ui.bgimage2.texture) == "string" and
                               ui.bgimage2.texture:match('[^/]+$'):gsub('%.tex$', '')
            pcode(prefab)
            pent(prefab)
            item_name = getName(prefab)
            t_util:GetElement(ui.children or {}, function(_, wig)
                if type(wig) == "table" and wig.font and type(wig.string) == "string" then
                    need, count = string.match(wig.string, "(%d+)/(%d+)")
                    need, count = tonumber(need), tonumber(count)
                    if need and count then
                        need = count - need
                    end
                    return true
                end
            end)
        end
    end)
    if act_str and need and count and container_name and item_name then
        local str = need <= 0 and "ok" or (need == 1 and "one" or "many")
        local message = getMessage("build." .. str)
        return message and subfmt(message, {
            ACT = act_str,
            CONTAINER_NAME = container_name,
            ITEM_NAME = item_name,
            COUNT = count,
            NEED = need
        })
    end
end

local function isBuildSlot(cont_inst)
    local cbui = t_util:GetRecur(ThePlayer, "components.constructionbuilderuidata")
    local cb_cont_inst = cbui and cbui.GetContainer and cbui:GetContainer()
    local cb_target = cbui and cbui.GetTarget and cbui:GetTarget()
    return cont_inst == cb_cont_inst and cb_target and getName(cb_target.prefab, cb_target)
end

local function announceEquip(slot, equip)
    if not (equip and equip.prefab) then return end 
    pcode(equip.prefab)
    pent(equip)
    return announceESlot(slot)
end

local function onSlotLeftAnnounce(slot)
    local container = slot.container
    local cont_inst = container and container.inst
    local message
    local tile = slot.tile
    local item = tile and tile.item
    local equipslot = slot.equipslot
    if cont_inst then
        local cb_target_name = isBuildSlot(cont_inst)
        if cb_target_name then
            message = announceBuild(slot, cb_target_name)
        else
            local prefab = item and item.prefab
            if prefab then
                message = announceItem(cont_inst, slot)
            else
                message = announceSpace(cont_inst, container)
            end
        end
    elseif equipslot then
        if save_data.equip then
            message = announceEquip(equipslot, item)
        elseif t_util:GetRecur(slot, "tile.item.prefab") then
            message = announceItem(ThePlayer, slot)
        end
    end
    return toAnnounce(message)
end

addCtrlsData("item_notification", function(w)
    return w.enabled and getMessage("GIFT.CAN_OPEN") or getMessage("GIFT.CANT_OPEN")
end)

local function getBuildInv()
    local rep = ThePlayer and ThePlayer.replica 
    if not rep then
        return
    end
    return rep.builder, rep.inventory
end

local function getProtoStr(str)
    local name = hasEmoji(getMessage("prototyper_emoji."..str))
    return name and ":"..name..":" or getMessage("prototyper."..str)
end

local function getProto(recipe)
    
    local dr = t_util:GetRecur(ThePlayer, "HUD.controls.craftingmenu.craftingmenu.details_root")
    local prototyper_tree1 = dr and dr._GetHintTextForRecipe and dr:_GetHintTextForRecipe(ThePlayer, recipe) or ""
    local hint_text = c_util:GetFnEnv(dr and dr.UpdateBuildButton).hint_text or {}
    local prototyper_tree2 = hint_text[prototyper_tree1] or ""
    return getProtoStr(prototyper_tree1) or getProtoStr(prototyper_tree2) or getProtoStr("UNKNOWN_PROTOTYPE") or ""
end

local function getRecipeResult(recipe, ings)
    local builder, inv = getBuildInv()
    local prefab_recipe = recipe and recipe.product
    if not (prefab_recipe and builder and inv) then
        return
    end
    local freemode = builder:IsFreeBuildMode()
    local known = freemode or builder:KnowsRecipe(prefab_recipe) or
                      CanPrototypeRecipe(recipe.level, builder:GetTechTrees())
    local ret = {
        RECIPE_NAME = getName(prefab_recipe),
        PROTOTYPER = not known and getProto(recipe),
        BUFFERED = builder:IsBuildBuffered(prefab_recipe),
        HAS_RECIPE = freemode or builder:HasIngredients(recipe),
        PREFAB_RECIPE = prefab_recipe
    }
    
    if ings then
        local function get_ing_data(ing)
            local prefab_ing = ing and ing.recipe_type
            if not prefab_ing then return end
            local ing_name = getName(prefab_ing)
            local has = freemode or ing.has_enough
            local num_str = ing.quant and ing.quant:GetString() or ""
            local num_has, num_all = num_str:match("(%d+)/(%d+)")
            num_has, num_all = tonumber(num_has), tonumber(num_all)
            local num = 0
            if num_has and num_all then
                num = math.floor(has and num_has / num_all or num_all - num_has)
            end
            local desc
            if not has then
                local msg = getMessage("ingredients.one") or "{COUNT} {ING_NAME}"
                desc = num == 0 and ing_name or subfmt(msg, {ING_NAME = ing_name, COUNT = num})
            end
            return {
                ING_NAME = ing_name,
                COUNT = num,
                HAS_ING = has,
                PREFAB_ING = prefab_ing,
                DESC = desc,
            }
        end
        local ing_focus = t_util:IGetElement(ings, uiFocus)
        if ing_focus then
            local data_focus = get_ing_data(ing_focus)
            ret.ING_NAME = data_focus.ING_NAME
            ret.COUNT = data_focus.COUNT
            ret.HAS_ING = data_focus.HAS_ING
            ret.PREFAB_ING = data_focus.PREFAB_ING
        end
        
        local descs = {}
        local data_all = t_util:IPairs(ings, function(ing)
            local data = get_ing_data(ing)
            if data and data.DESC then
                table.insert(descs, data.DESC)
            end
        end)
        if #descs > 0 then
            ret.INGS_NAME = table.concat(descs, ", ")
        end
    end
    return ret
end

local function getRecipeMessage(ret, focus_ui)
    local str
    if save_data.merge and focus_ui and ret.INGS_NAME then
        str = "ingredients.need.more." .. (ret.PROTOTYPER and "proto" or "known")
    elseif focus_ui then
        str = "ingredients." .. (ret.HAS_ING and "have." or "need.") .. (ret.COUNT == 0 and "zero." or "many.") ..
                      (ret.PROTOTYPER and "proto" or "known")
    else
        str = ret.BUFFERED and "recipe.buffered" or
                  (ret.PROTOTYPER and "recipe.proto" or "recipe." .. (ret.HAS_RECIPE and "have" or "need"))
    end
    return getMessage(str)
end

local function announceIngs(ings, prefab_recipe)
    if not (ings and prefab_recipe) then
        return
    end
    local recipe, btns = ings.recipe or AllRecipes[prefab_recipe], ings.ingredient_widgets
    local btn = t_util:IGetElement(btns or {}, uiFocus)
    local result = getRecipeResult(recipe, btns)
    local message = result and getRecipeMessage(result, btn)
    if message then
        local code = btn and result.PREFAB_ING or prefab_recipe or result.PREFAB_RECIPE
        pcode(code)
        pent(code)
        return subfmt(message, result)
    end
end

local function announcePinbar(pinbar)
    local pin_open = uiFocus(pinbar.pin_open)
    local pin_slots = pinbar.pin_slots
    if pin_open then
        return getMessage("pin_open")
    elseif pin_slots then
        local slot = t_util:IGetElement(pin_slots, uiFocus)
        local prefab_recipe = slot and slot.recipe_name
        return announceIngs(t_util:GetRecur(slot, "recipe_popup.ingredients"), prefab_recipe)
    end
end

local function announceDRoot(d_root)
    local recipe = t_util:GetRecur(d_root, "data.recipe")
    local prefab_recipe = recipe and recipe.product
    if not prefab_recipe then
        return
    end
    local skins_spinner = uiFocus(d_root.skins_spinner)
    local prefab_skin = skins_spinner and skins_spinner:GetItem()
    
    if prefab_skin and prefab_skin ~= prefab_recipe then
        local skin_name = GetSkinName(prefab_skin)
        local recipe_name = getName(prefab_recipe)
        local message = skin_name and getMessage("skin")
        if message then
            pcode(prefab_skin)
            pent(prefab_recipe)
            return subfmt(message, {
                SKIN = skin_name,
                RECIPE_NAME = recipe_name
            })
        end
    end
    
    return announceIngs(d_root.ingredients, prefab_recipe)
end

local function announceRGrid(grid)
    local index_f, index_d, items = grid.focused_widget_index, grid.displayed_start_index, grid.items
    if not (index_f and index_d and items) then
        return
    end
    local index = index_f + index_d
    local result = getRecipeResult(items[index] and items[index].recipe)
    local message = result and getRecipeMessage(result)
    if message then
        pcode(result.PREFAB_RECIPE)
        pent(result.PREFAB_RECIPE)
        return subfmt(message, result)
    end
end
addCtrlsData("craftingmenu", function(w)
    local pinbar = uiFocus(w.pinbar)
    local d_root = uiFocus(t_util:GetRecur(w, "craftingmenu.details_root"))
    local r_grid = uiFocus(t_util:GetRecur(w, "craftingmenu.recipe_grid"))
    if pinbar then
        return announcePinbar(pinbar)
    elseif d_root then
        return announceDRoot(d_root)
    elseif r_grid then
        return announceRGrid(r_grid)
    end
end)

local function gMM(str)
    return getMessage("moon." .. str)
end
local function getMoonPhase()
    return {
        new = {
            [true] = gMM("NEW"),
            [false] = gMM("NEW")
        },
        quarter = {
            [true] = gMM("WAXINGCRESCENT"),
            [false] = gMM("WANINGCRESCENT")
        },
        half = {
            [true] = gMM("FIRSTQUARTER"),
            [false] = gMM("LASTQUARTER")
        },
        threequarter = {
            [true] = gMM("WAXINGGIBBOUS"),
            [false] = gMM("WANINGGIBBOUS")
        },
        full = {
            [true] = gMM("FULL"),
            [false] = gMM("FULL")
        }
    }
end
addCtrlsData("clock._moonanim", function()
    local saver = m_util:GetSaver()
    if saver then
        local days = saver:GetWorldDays()
        local data = saver:GetNewMoonDay()
        local message
        if days <= 11 then 
            if data.phase == "new" then
                message = gMM("first_new")
            elseif data.phase == "full" then
                message = gMM("first_full")
            end
        end
        if data.alter then
            message = gMM("alter_string")
        end
        if not message then
            if data.phase == "new" then
                message = gMM("new_string")
            elseif data.phase == "full" then
                message = gMM("full_string")
            end
            if not message then
                local MOONPHASE_DAY = getMoonPhase()
                local PHASE1 = MOONPHASE_DAY[data.phase][data.waxing] 
                local moon_new = data.day 
                local moon_add = (days - moon_new) % 20
                local days_left = moon_add < 10 and 10 - moon_add or 20 - moon_add
                local PHASE2 = moon_add < 10 and gMM("FULL") or gMM("NEW")
                message = subfmt(gMM(days_left == 1 and "MOON_STRING_DAY" or "MOON_STRING_DAYS"), {
                    DAYS_LEFT = days_left,
                    PHASE1 = PHASE1,
                    PHASE2 = PHASE2
                })
                message = save_data.explicit and not data.right and gMM("prefix") .. message or message
            end
        end
        return message
    end
end)

addCtrlsData("clock", function()
    local fn = save_data.total and fn_total[save_data.total] and fn_total[save_data.total].fn
    return fn and fn()
end)

addCtrlsData("seasonclock", function()
    local DAYS_LEFT = TheWorld.state.remainingdaysinseason
    local SEASON = STRINGS.UI.SERVERLISTINGSCREEN.SEASONS[TheWorld.state.season:upper()]
    local message = getMessage("season")
    return message and subfmt(message, {
        DAYS_LEFT = DAYS_LEFT,
        SEASON = SEASON
    })
end)

local num_temps = {0, 5, 15, TUNING.OVERHEAT_TEMP - 15, TUNING.OVERHEAT_TEMP - 5, TUNING.OVERHEAT_TEMP}
local str_temps = {"FREEZING", "COLD", "COOL", "GOOD", "WARM", "HOT", "BURNING"}
local function getTempStr(temp)
    if save_data.unit == "C" then
        return math.floor(temp / 2 + 0.5) .. "°C"
    elseif save_data.unit == "F" then
        return math.floor(0.9 * (temp) + 32.5) .. "°F"
    else
        return math.floor(temp + 0.5) .. "°"
    end
end
addHUDStringData(str_status .. "temperature", function()
    local temp = ThePlayer:GetTemperature()
    local threshold = str_temps[t_util:NumThreshold(temp, num_temps)]
    local str = getMessage("temperature." .. threshold)
    return save_data.explicit and string.format("(%s) %s", getTempStr(temp), str) or str
end)
addHUDStringData(str_status .. "worldtemp", function()
    local temp = TheWorld.state.temperature
    local threshold = str_temps[t_util:NumThreshold(temp, num_temps)]
    local saver = save_data.rain and m_util:GetSaver()
    local str = saver and saver:GetRainPredict() or getMessage("worldtemp." .. threshold)
    return save_data.explicit and string.format("(%s) %s", getTempStr(temp), str) or str
end)

registstatus("stomach", "hunger", function()
    return ThePlayer.player_classified.currenthunger:value(), ThePlayer.player_classified.maxhunger:value()
end)
registstatus("brain", "Sanity", function()
    return ThePlayer.player_classified.currentsanity:value(), ThePlayer.player_classified.maxsanity:value()
end)
registstatus("heart", "health", function()
    return ThePlayer.player_classified.currenthealth:value(), ThePlayer.player_classified.maxhealth:value()
end, {.15, .4, .8, .95})
registstatus("moisturemeter", "Wetness", function()
    return ThePlayer.player_classified.moisture:value(), ThePlayer.player_classified.maxmoisture:value()
end)
registstatus("boatmeter", "Boat", registstatus_ui_fn(200), {.0001, .35, .65, .85})
registstatus("wereness", "Wereness", function(w)
    return ThePlayer.player_classified.currentwereness:value(), 100 
end)
registstatus("pethealthbadge", "Abigail", function()
    return math.floor(
        ThePlayer.components.pethealthbar:GetMaxHealth() * ThePlayer.components.pethealthbar:GetPercent() + 0.5),
        ThePlayer.components.pethealthbar:GetMaxHealth()
end)
registstatus("inspirationbadge", "Inspiration", function()
    return ThePlayer.player_classified.currentinspiration:value(), TUNING.INSPIRATION_MAX or 100
end)
registstatus("mightybadge", "flex", function()
    return ThePlayer.player_classified.currentmightiness:value(), TUNING.MIGHTINESS_MAX or 100
end)
registstatus("pethungerbadge", "woby", function()
    local pet_hunger_max = ThePlayer.pet_hunger_classified:Max()
    return math.floor(ThePlayer.pet_hunger_classified:GetPercent()*pet_hunger_max + 0.5), pet_hunger_max
end, {.25, .75}, {"LOW", "MID", "FULL"})

registstatus("naughtiness", "naughty", function(w)
    local str = w.num and w.num:GetString() or ""
    return str:match("(%d+)/(%d+)")
end, {.2, .5, .8}, {"LOW", "MID", "HIGH", "FULL"})

registHUDstat("controls.secondary_status.upgrademodulesdisplay", "electric", function(w)
    return w.energy_level or 0,TUNING.WX78_MAXELECTRICCHARGE or 6
end, {.2, .5, .8, .99})


registstatus("fili_hud_thirst", "Thirst")

registstatus("spellpower", "Spellpower")

registstatus("stamina_sleep", "Stamina")

registstatus("elaina_magic", "Magic", function()
    return ThePlayer.replica.elaina_magic:GetMagic(), ThePlayer.replica.elaina_magic:GetMaxMagic()
end)

registstatus("ccs_magic", "Magic", function()
    return ThePlayer.replica.ccs_magic:GetMagic(), ThePlayer.replica.ccs_magic:GetMaxMagic()
end)
registstatus("mcwmagic", "Magic", registstatus_ui_fn(1000))

registstatus("sword_value", "sword")

local function pressCheck(control, down)
    return control == CONTROL_ACCEPT and down and press_data.a.fn() and (pressBtn() or pressBtn(true))
end
local PlayerHUD = require("screens/playerhud")
local _hud_OnControl = PlayerHUD.OnControl
PlayerHUD.OnControl = function(hud, control, down)
    if pressCheck(control, down) and onHudLeftAnnounce(hud) then
        return true
    end
    return _hud_OnControl(hud, control, down)
end
t_util:IPairs({"invslot", "equipslot"}, function(classname)
    local success, class = pcall(require, "widgets/" .. classname)
    if not success then
        return
    end
    local _OnControl = class.OnControl
    class.OnControl = function(slot, control, down)
        if pressCheck(control, down) and onSlotLeftAnnounce(slot) then
            return true
        end
        return _OnControl(slot, control, down)
    end
end)
local STBuilder = require "widgets/redux/skilltreebuilder"
local _ST_OnControl = STBuilder.OnControl
STBuilder.OnControl = function(st, control, down)
    if pressCheck(control, down) and onSTLeftAnnounce(st) then
        return true
    end
    return _ST_OnControl(st, control, down)
end
local PPopup = require "widgets/playeravatarpopup"
local _ppopup_OnControl = PPopup.OnControl
PPopup.OnControl = function(ppopup, control, down)
    if pressCheck(control, down) and onPPopupLeftAnnounce(ppopup) then
        return true
    end
    return _ppopup_OnControl(ppopup, control, down)
end
local TabScreen = require "screens/playerstatusscreen"
local _tab_OnControl = TabScreen.OnControl
TabScreen.OnControl = function(tab, control, down)
    if control == CONTROL_ACCEPT and down and press_data.a.fn() and onTabLeftAnnounce(tab) then
        return true
    end
    return _tab_OnControl(tab, control, down)
end


local _OpenContainer = PlayerHUD.OpenContainer
PlayerHUD.OpenContainer = function(self, ent, ...)
    local ret = _OpenContainer(self, ent, ...)
    local btn_pot = IsStewer(ent)
    if btn_pot and not StewerFn[ent.prefab] then
        local _fn = btn_pot.fn
        StewerFn[ent.prefab] = _fn
        btn_pot.fn = function(ent, ...)
            saveStewerData(ent)
            return _fn(ent, ...)
        end
    end
    return ret
end

local total_get = t_util:PairToIPair(fn_total, function(key, t)
    return {data = key, description = t.name}
end)
local function getAntTitle()
    local id_ant = save_data.file or "default"
    local ant = ANT[id_ant] or ANT.default
    return "关于语料："..(ant.NAME or ANT.default.NAME)
end
local function showAntTip(value, lines, data)
    local ant = save_data.file and ANT[save_data.file]
    local tip = ant and ant.TIP or "咦，作者没有留言"
    h_util:CreatePopupWithClose("关于此语料", tip)
end
local function setAntFile(value, lines, data)
    fn_save("file")(value)
    local line_tip = lines.tip
    line_tip.ui_text:SetText(getAntTitle())
end
local function getFileData()
    return t_util:PairToIPair(ANT, function(file, ant)
        return {
            data = file,
            description = ant.NAME
        }
    end)
end
local function getScreenData()
    local ss_data = {{
        id = "file",
        label = "语料包：",
        hover = "切换您的语料包\n更多有趣语料包请在工坊订阅",
        default = fn_get,
        fn = setAntFile,
        type = "radio",
        data = getFileData(),
    }, {
        id = "tip",
        label = getAntTitle(),
        hover = STRINGS.LMB .. "查看语料信息",
        type = "imgstr",
        prefab = img_ann,
        fn = showAntTip,
    }, {
        id = "key_pub",
        label = "公聊快捷键：",
        default = fn_get,
        fn = fn_save("key_pub"),
        type = "radio",
        hover = "公聊所有人都能看到,\n私聊只有附近的人能看到",
        data = key_press_get
    }, {
        id = "key_pri",
        label = "私聊快捷键：",
        default = fn_get,
        fn = fn_save("key_pri"),
        type = "radio",
        hover = "公聊所有人都能看到,\n私聊只有附近的人能看到",
        data = key_press_get
    }, {
        id = "unit",
        label = "温度单位：",
        hover = "用来宣告不同地域的温度",
        default = fn_get,
        fn = fn_save("unit"),
        type = "radio",
        data = {{
            data = "T",
            description = "游戏默认"
        }, {
            data = "C",
            description = "摄氏度"
        }, {
            data = "F",
            description = "华氏度"
        }}
    }, {
        id = "total",
        label = "世界天数：",
        hover = "宣告世界天数时触发的功能",
        default = fn_get,
        fn = fn_save("total"),
        type = "radio",
        data = total_get,
    }, {
        id = "mine",
        label = "玩家本身：",
        hover = "宣告玩家自己时触发的功能",
        default = fn_get,
        fn = fn_save("mine"),
        type = "radio",
        data = total_get,
    }, {
        id = "count",
        label = "同屏宣告：",
        hover = "要不要也计算玩家身上的物品？",
        default = fn_get,
        fn = fn_save("count"),
        type = "radio",
        data = {
            {data = "ground", description = "只统计地面"},
            {data = "all", description = "身上物品也统计"}
        },
    }, {
        id = "prefix",
        label = "宣告前缀：",
        hover = "宣告语句最前面的符号，用来区分左右键",
        default = fn_get,
        fn = fn_save("prefix"),
        type = "radio",
        data = t_util:BuildNumInsert(0, #Prefix, 1, function(i)
            return {
                data = i,
                description = i == 0 and "无前缀" or Prefix[i][1] .. "  " .. Prefix[i][2]
            }
        end)
    }, {
        id = "fuzzy",
        label = "模糊宣告：",
        hover = "在这里设定一个范围，鼠标下没有实体就会查询周围\n这样宣告蝴蝶等小型生物或物品就很方便",
        default = fn_get,
        fn = fn_save("fuzzy"),
        type = "radio",
        data = t_util:BuildNumInsert(0, 10, 1, function(i)
            return {
                data = i,
                description = i == 0 and "无模糊" or i.." 墙点"
            }
        end)
    }, {
        id = "newline",
        label = "多行转换",
        hover = "多行文本是否转为一行",
        default = fn_get,
        fn = fn_save("newline")
    }, {
        id = "merge",
        label = "配方整合",
        hover = "宣告材料时是否整合所有所需材料",
        default = fn_get,
        fn = fn_save("merge")
    }, {
        id = "equip",
        label = "装备宣告",
        hover = "特殊宣告装备栏的装备，\n而不是统计物品",
        default = fn_get,
        fn = fn_save("equip")
    }, {
        id = "emoji",
        label = "启用表情",
        hover = "珍宝柜解锁表情后，宣告就能自带表情了",
        default = fn_get,
        fn = fn_save("emoji")
    }, {
        id = "explicit",
        label = "启用数值",
        hover = "宣告语句的时候，是否显示精确数值\n比如血量值，温度等等",
        default = fn_get,
        fn = fn_save("explicit")
    }, {
        id = "printcode",
        label = "启用代码",
        hover = "宣告配方、物品、实体、皮肤时\n在日志中打印其代码(游戏内可按CTRL+L查看)",
        default = fn_get,
        fn = fn_save("printcode")
    }, 
    
    
    
    
    
    
    
    {
        id = "rain",
        label = "降雨预测",
        hover = "宣告世界温度时候，是否改为宣告天气预报",
        default = fn_get,
        fn = fn_save("rain")
    }, {
        id = "press_true",
        label = "防止卡键",
        hover = "如果发现你设置的宣告快捷键不生效，\n请关闭此选项",
        default = fn_get,
        fn = fn_save("press_true")
    }, }
    if m_util:IsHuxi() then
        
        table.insert(ss_data, {
            id = "_lock_system",
            label = "聊天之锁",
            hover = "启用此选项你将无法区分公聊还是私聊！\n不知道该功能原理的玩家请勿启用此功能！",
            default = fn_get,
            fn = fn_save("_lock_system")
        })
        table.insert(ss_data, {
            id = "_lock_announce",
            label = "宣告之锁",
            hover = "启用此选项你将无法区分公聊还是私聊！\n不知道该功能原理的玩家请勿启用此功能！",
            default = fn_get,
            fn = fn_save("_lock_announce")
        })
    end
    return ss_data
end
m_util:AddBindShowScreen(save_id, str_show, img_ann, STRINGS.LMB .. '高级设置',{
            title = str_show,
            id = "hx_" .. save_id,
            data = getScreenData,
            help = "如需自定义语料包，请在创意工坊搜索【语料模板】，\n修改语料模板后就能在这里切换啦！",
            
            icon = {{
                id = "thanks",
                prefab = "abigail_flower_handmedown",
                hover = "特别鸣谢",
                fn = function()
                    h_util:CreatePopupWithClose("󰀍 特别鸣谢 󰀍", "堆叠宣告由玩家'咬一口星星奶酪'定制。\n\n留言：赞美好吃的星星奶酪。", {{text = "󰀍"}})
                end
            }}
        }, modname)


Mod_ShroomMilk.Func.LoadAnnounce = loadAnnounce
Mod_ShroomMilk.Func.AnnounceTheEnt = function(ent)
    local prefab = ent and ent.prefab
    if type(prefab)=="string" then
        local name = getName(prefab, ent)
        local count = getPrefabCount(prefab)
        pcode(prefab)
        pent(ent)
        local message = t_util:IGetElement(ent_data, function(fn)
            return fn(ent, name, count)
        end) or toCountWorldEntity(ent, name, count)
        return toAnnounce(message)
    end
end




