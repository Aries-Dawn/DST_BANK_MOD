local default_data = {
    pa = nil,
    pb = nil,
}
local save_id, str_show = "sw_atob", "按键交互"
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)

local function fn_set_prefab(pid, title, prefix)
    local prefab = save_data[pid] or default_data[pid]
    local name = e_util:GetPrefabName(prefab)
    name = name == e_util.NullName and prefab or name
    local data = {
        id = prefab, 
        fn = function()
            m_util:PushPrefabScreen{
                text_title = title,
                text_btnok = "确认选择",
                hover_btnok = "确认自动吃掉",
                fn_btnok = function(prefab)
                    fn_save(pid)(prefab)
                end
            }
        end
    }
    local str = c_util:TruncateChineseString(prefix..name, 10)
    if h_util:GetPrefabAsset(prefab) then
        data.type = "imgstr"
        data.label = str
        data.hover = prefix .. name .. "\n点击修改食物！"
        data.prefab = prefab
    else
        data.type = "textbtn"
        data.default = str
        data.label = prefix
        data.hover = "该食物为模组物品，无法显示图标".."\n点击修改食物！"
    end
    return data
end

local function fn_screen()
local ui_data = {

}

table.insert(ui_data, 1, fn_set_prefab("pa", "拿起的物品", "拿起："))
table.insert(ui_data, 1, fn_set_prefab("pb", "右键点击的物品", "交互："))
return ui_data
end





m_util:AddBindShowScreen(save_id, str_show, "butter", "按下按键时用一类物品交互另一类物品", {
    title = str_show,
    id = save_id,
    data = fn_screen,
    help = "相当于拿起了A物品去交互B物品",
    fn_active = true,
})