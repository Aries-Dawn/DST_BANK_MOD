local Intor = require "widgets/huxi/huxi_indicator"
local list_wormhole = require("data/mapicons").wormhole_data
local list_item = require "data/itemlist_indicator"
local list_inbox = {"inspectaclesbox","inspectaclesbox2",}
local save_id, str_show, icon_show = "sw_indicator", "方向指示", "arrowsign_panel"
local PM = require "data/pinyin_char_map"
local TEMPLATES = require "widgets/redux/templates"
local rgb_default = "#9681ff"
local PC = require "screens/huxi/popupcolor"
local default_data = {
    sw = true,
    min_scale = 0.5,
    max_scale = 1,
    clickable = true,
    list = list_item,
}
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)
local Intors = {}


local function KillIndicator(inst)
    if t_util:GetRecur(Intors[inst], "Kill") then
        Intors[inst]:Kill()
    end
    Intors[inst] = nil
end



local dist_click = 60
local function fn_walk(inst)
    return function()
        local data = p_util:GetMouseActionClick(inst)
        if not data then return end
        local act_str = data.act:GetActionString() or ""
        local name = e_util:GetPrefabName(data.target.prefab, data.target) or ""
        u_util:Say(act_str .. " " .. name, nil, "head", nil, true)
        d_util:RemoteClick(data)
    end
end


local function AddIndicator(inst)
    KillIndicator(inst)
    if save_data.sw then
        local root = ThePlayer and ThePlayer.HUD and ThePlayer.HUD.under_root
        if not root then return end
        local xml, tex, name = h_util:GetPrefabAsset(inst.prefab)
        local fn_left = save_data.clickable and fn_walk(inst)
        local prefab = inst.prefab
        local line = t_util:IGetElement(save_data.list, function(line)
            return line.prefab == prefab and line
        end)
        if not line then return end
        local meta = {min_scale = save_data.min_scale, max_scale = save_data.max_scale, rgb = line.rgb}

        if prefab == "dirtpile" then
            local func = Mod_ShroomMilk.Func.ACTIVATE_ANIMAL_TRACK
            if func and fn_left then
                fn_left = func
            end
        elseif prefab == "underwater_salvageable" then
            xml, tex, name = h_util:GetPrefabAsset("sunkenchest")
        elseif table.contains(list_inbox, prefab) then
            xml, tex, name = h_util:GetPrefabAsset("inspectacleshat")
            name = e_util:GetPrefabName(prefab)
        elseif table.contains(list_wormhole, prefab) then
            local func = Mod_ShroomMilk.Func.GetWormholeData
            if func then
                local data = func(inst)
                if data then
                    meta.rgb = c_util:ColorToHex(h_util:GetRGB(data.rgb))
                    xml, tex = h_util:GetPrefabAsset(data.icon)
                    name = inst.name.." "..data.num
                    meta.icon_scale = .8
                else
                    local skin_bd = inst.AnimState and inst.AnimState:GetSkinBuild()
                    if skin_bd and skin_bd ~= "" then
                        xml, tex = h_util:GetPrefabAsset(skin_bd)
                    end
                end
            else
                local skin_bd = inst.AnimState and inst.AnimState:GetSkinBuild()
                if skin_bd and skin_bd ~= "" then
                    xml, tex = h_util:GetPrefabAsset(skin_bd)
                end
            end
        elseif prefab == "mandrake_planted" then
            xml, tex, name = h_util:GetPrefabAsset("mandrake")
        end
        Intors[inst] = root:AddChild(Intor(inst, xml, tex, name, {fn_left = fn_left}, meta))
    else
        Intors[inst] = true
    end
end


local function AddModIndicator(inst, xml, tex, name, funcs, meta)
    if save_data.sw then
        local root = ThePlayer and ThePlayer.HUD and ThePlayer.HUD.under_root
        if not root then return end
        local meta_fill = {min_scale = save_data.min_scale, max_scale = save_data.max_scale}
        local funcs_fill = {fn_left = save_data.clickable and fn_walk(inst)}
        root:AddChild(Intor(inst, xml, tex, name, t_util:MergeMap(funcs_fill, funcs or {}), t_util:MergeMap(meta_fill, meta or {})))
    end
end


local function AddIconIndicator(icon, pos, funcs, meta)
    local xml, tex, name = h_util:GetPrefabAsset(icon)
    if xml then
        local funcs_fill = {fn_left = function(ui, target) ui:Kill() end}
        local inst = e_util:SpawnNull()
        inst.entity:AddTransform()
        inst:AddTag("FX")
        inst.Transform:SetPosition(pos.x, 0, pos.z)
        AddModIndicator(inst, xml, tex, name, t_util:MergeMap(funcs_fill, funcs or {}), meta)
    end
end

Mod_ShroomMilk.Func.AddModIndicator = AddModIndicator
Mod_ShroomMilk.Func.AddIconIndicator = AddIconIndicator

local function fn_set(id)
    return function(val)
        fn_save(id)(val)
        t_util:Pairs(Intors, AddIndicator)
    end
end


t_util:IPairs(save_data.list, function(line)
    AddPrefabPostInit(line.prefab, function(inst)
        inst:DoTaskInTime(0, function(inst)
            local pusher = m_util:GetPusher()
            if not pusher then return end
            pusher:RegNearStart(inst, function()
                AddIndicator(inst)
            end, function()
                KillIndicator(inst)
            end)
        end)
    end)
end)

local function fn_left()
    save_data.sw = not save_data.sw
    u_util:Say(str_show, save_data.sw)
    t_util:Pairs(Intors, AddIndicator)
    fn_set("sw")(save_data.sw)
end


local context_grid = {}
local function fresh_gridprefab()
    t_util:Pairs(Intors, AddIndicator)
    fn_save()
    local one = save_data.list[1]
    if one then
        context_grid.prefab = one.prefab
    end
end
local function fn_popall()
    local function fn_setprefab(prefab, ui, grid, context)
        if not (h_util:IsValid(ui) and ui.detail) then return end
        context.prefab = context.prefab ~= prefab and prefab
        if h_util:IsValid(grid) then grid:RefreshView()end
        local line = t_util:IGetElement(save_data.list, function(line)
            return line.prefab == context.prefab and line
        end)
        if context.prefab and line then
            
            local name = e_util:GetPrefabName(prefab)
            name = name == e_util.NullName and "模组生物" or name
            local str = name.."/"..prefab
            ui.detail.text_show:SetString(str)
            ui.detail.SetColor(line.rgb, rgb_default)
            ui.detail.btn_ann:SetOnClick(function()
                TheFrontEnd:PushScreen(PC(function(rgb) 
                    line.rgb = rgb
                    t_util:Pairs(Intors, AddIndicator)
                    fn_save()
                end, line.rgb))
            end)
            ui.detail.btn_remove:SetOnClick(function()
                h_util:CreatePopupWithClose("警告", "你真的要移除对 "..str.." 的方向指示吗？", {
                    {text = h_util.no},
                    {text = h_util.yes, cb = function()
                        t_util:Sub(save_data.list, line)
                        fresh_gridprefab()
                    end}
            })
            end)
            ui.detail.btn_ann:Enable()
            ui.detail.btn_remove:Enable()
        else
            ui.detail.text_show:SetString("尚未选择")
            ui.detail.btn_ann:Disable()
            ui.detail.btn_remove:Disable()
            ui.detail.SetColor("#ffffff")
        end
    end
    local function GetPrefabsData()
        return t_util:IPairToIPair(save_data.list, function(line)
            local str = e_util:GetPrefabName(line.prefab)
            str = str == e_util.NullName and line.prefab or str
            return {
                name = str,
                prefab = line.prefab,
                hover = str,
            }
        end)
    end
    local function fn_loadui(ui)
        ui.editline:SetPosition(-201, 112)
        ui.detail:SetPosition(233, 60)
        ui.detail:SetScale(.9)
        ui.detail.btn_ann.image:SetTint(.4, 1, .4, 1)
        ui.detail.btn_ann:SetPosition(0, -280)
        ui.detail.btn_remove.image:SetTint(1, .4, .4, 1)
        ui.detail.btn_remove:SetPosition(0, -210)
        ui.grid:SetItemsData(GetPrefabsData())
        fn_setprefab(t_util:GetPrefab() or context_grid.prefab, ui, ui.grid, {})
    end
    local function fn_edited()
        local ui = h_util:GetLines()
        local textedit = t_util:GetRecur(ui, "editline.textedit.textbox")
        if not textedit then return end
        local text = c_util:TrimString(textedit:GetString())
        local p_data = GetPrefabsData()
        if text == "" then
            ui.grid:SetItemsData(p_data)
        else
            ui.grid:SetItemsData(t_util:IPairFilter(p_data, function(data)
                if data.prefab:rfind_plain(text) or PM:Find(data.name, text) then
                    return data
                end
            end))
        end
    end
    local function fn_clear()
        local ui = h_util:GetLines()
        local textedit = t_util:GetRecur(ui, "editline.textedit.textbox")
        if textedit then
            textedit:SetString("")
            ui.grid:SetItemsData(GetPrefabsData())
        end
    end
    m_util:AddBindShowScreen{
        title = str_show.."颜色预览",
        id = save_id,
        data = {},
        type = "player",
        dontpop = true,
        fn_active = true,
        help = "指示器新增生物或者物品后，需要重启游戏才能生效。",
        icon = {{
                id = "add",
                prefab = "mods",
                hover = "点击添加新的方向指示器",
                fn = function()
                    m_util:PushPrefabScreen{
                    text_title = "选择要方向指示的物品或生物",
                    text_btnok = "设置指示器",
                    hover_btnok = "添加该生物/物品到" .. str_show .. "列表",
                    fn_btnok = function(prefab)
                        if t_util:IGetElement(save_data.list, function(line)
                            return line.prefab == prefab
                        end) then
                            h_util:CreatePopupWithClose("重复添加", "该装生物/物品已经在" .. str_show ..
                                "列表中,\n还请添加别的实体。")
                        else
                            table.insert(save_data.list, 1, {prefab=prefab, rgb=rgb_default})
                            fresh_gridprefab()
                        end
                    end
                }
                end
            },{
        id = "reset",
        prefab = "revert2",
        hover = "点击重置指示器",
        fn = function()
            h_util:CreatePopupWithClose("警告", "你真的要重置方向指示的所有名单吗？\n该操作不可逆！", {
                {text = h_util.no},
                {text = h_util.yes, cb = function()
                    t_util:Clear(save_data.list)
                    save_data.list = t_util:MergeList(default_data.list)
                    h_util:PlaySound("learn_map")
                    t_util:Pairs(Intors, AddIndicator)
                    fn_save()
                end}
            })
        end
        }
        },
        data_create = {
            {
                id = "grid",
                fn = function()
                    return h_util:BuildGrid_PrefabButton{
                        context = context_grid,
                        fn_sel = fn_setprefab,
                    }
                end
            },{
                id = "editline",
            },{
                id = "textedit",
                pid = "editline",
                fn = function()
                    return h_util:CreateTextEdit{width = 320, height = 60, hover = "输入 物品的名称 或 代码 或 拼音", fn = fn_edited}
                end
            },{
                id = "btn_clear",
                pid = "editline",
                fn = function()
                    return h_util:CreateImageButton{prefab = "delete", hover = "清理结果", hover_meta = {offset_y = 50}, pos = {190}, size = 60, fn = fn_clear}
                end,
            },{
                id = "btn_filter", 
                pid = "editline",
                fn = function()
                    return h_util:CreateImageButton{xml = HUD_ATLAS, tex = "magnifying_glass_off.tex", hover = "点击搜索", hover_meta = {offset_y = 50}, pos = {250}, size = 60, fn = fn_edited}
                end,
            },{
                id = "detail",
                fn = function()
                    return h_util:BuildGrid_PrefabColor()
                end
            },{
                id = "btn_ann",
                pid = "detail",
                fn = function()
                    return TEMPLATES.StandardButton(nil, "修改颜色", {240, 80})
                end
            },{
                id = "btn_remove",
                pid = "detail",
                fn = function()
                    return TEMPLATES.StandardButton(nil, "删除指示器", {240, 80})
                end
            },
        },
        fn_line = fn_loadui,
    }()
end


local scale_data = t_util:BuildNumInsert(0.1, 4, 0.1, function(i)
    return {data = i, description = i}
end)
local screen_data = {
    {
        id = "sw",
        label = "总开关",
        hover = "是否显示指示器",
        default = fn_get,
        fn = fn_set("sw")
    },
    {
        id = "clickable",
        label = "支持点击",
        hover = "点击指示器自动到达",
        default = fn_get,
        fn = fn_set("clickable")
    },
    {
        id = "min_scale",
        label = "最小缩放：",
        hover = "方向标记的最小大小，默认 " .. default_data.min_scale,
        default = fn_get,
        type = "radio",
        data = scale_data,
        fn = fn_set("min_scale")
    },
    {
        id = "max_scale",
        label = "最大缩放：",
        hover = "方向标记的最大大小，默认 " .. default_data.max_scale,
        default = fn_get,
        type = "radio",
        data = scale_data,
        fn = fn_set("max_scale")
    },{
        prefab = icon_show,
        label = "自定义指示器",
        hover = "点击自己增删改查指示器",
        fn = fn_popall,
        type = "imgstr",
        id = "justdoit"
    },
}
local fn_right = m_util:AddBindShowScreen{
    title = str_show,
    id = "hx_" .. save_id,
    data = screen_data,
}
m_util:AddBindConf(save_id, fn_left, nil, {str_show, icon_show,
                                           STRINGS.LMB .. '快捷开关' .. STRINGS.RMB .. '高级设置', true, fn_left,
                                           fn_right})



Mod_ShroomMilk.Func.PopSettingsIndicator = fn_popall
