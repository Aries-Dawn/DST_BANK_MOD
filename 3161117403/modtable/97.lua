local save_id, str_auto_read = "right_fire", "空手点燃"
local default_data = {
    open = true,
    tip = true,
}
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)


m_util:AddRightMouseData(save_id, str_auto_read, "是否启用空手点燃", function()
    return save_data.open
end, fn_save("open"), {
    screen_data = {{
        id = "readme",
        label = "使用指南",
        fn = function()
            h_util:CreatePopupWithClose(str_auto_read .. " · 使用指南",
                "身上有用于点燃的道具且开洞穴时，\n按住ALT右键可点燃物品,\n且不消耗道具耐久。")
        end,
        hover = "点击查看教程",
        default = true
    }, {
        id = "tip",
        label = "文字提示",
        fn = fn_save("tip"),
        hover = "是否启用文字提示",
        default = fn_get,
    }, },
    priority = 100
})

local function CanLight(target)
    if save_data.open and TheInput:IsControlPressed(CONTROL_FORCE_INSPECT) and e_util:IsValid(target) then
        return p_util:GetItemFromAll(nil, nil, function(item)
            return p_util:GetAction("useitem", "LIGHT", true, item, target, target:GetPosition())
        end, {"mouse", "equip", "container", "backpack", "body"})
    end
end


i_util:AddHoverOverFunc(function(str, player, item_inv, item_world)
    if save_data.open and CanLight(item_world) then
        local act_str = t_util:GetRecur(STRINGS, "ACTIONS.LOOKAT.GENERIC")
        if act_str and str:rfind_plain(act_str) then
            return str:gsub(act_str, h_util:GetStringKeyBoardMouse(MOUSEBUTTON_RIGHT) .. str_auto_read)
        end
    end
end)


i_util:AddRightClickFunc(function(pc, player, down, act_right, target)
    if not down then return end
    local pusher = m_util:GetPusher()
    local item = pusher and CanLight(target)
    if not item then return end
    if save_data.tip then
        u_util:Say(str_auto_read, target.name, nil, nil, true)
    end
    pusher:RegNowTask(function()
        if d_util:SpaceUseitem(item, target, "LIGHT", function(target)
            return not target:HasTag("fire")
        end) then
            return true
        end
        d_util:Wait()
    end)
end)
