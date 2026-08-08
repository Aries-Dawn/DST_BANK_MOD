local save_id, str_auto_read = "sw_elixir", "快捷灵药"
local default_data = {
    sw = true,
    ctrl = true,
    head = true,
    t1 = 0,
    t2 = 0,
}
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)
local prefab_hat = "ghostflowerhat"


m_util:AddRightMouseData(save_id, str_auto_read, "是否启用"..str_auto_read, function()
    return save_data.sw
end, fn_save("sw"), {
    screen_data = {
        {
            id = "ctrl",
            label = "需要按CTRL",
            hover = "是否需要按住ctrl才能饮用药剂",
            default = fn_get,
            fn = fn_save("ctrl"),
        },{
            id = "head",
            fn = fn_save("head"),
            hover = "是否佩戴幽魂花冠\n替换模式为mod的搭配，不要随便使用！",
            default = fn_get,
            type = "dashimg",
            prefab = prefab_hat,
            data = {
                [true] = {label = "需要佩戴幽魂花冠", color = "蓝色"},
                [false] = {label = "替换头盔模式", color = "红色"},
            },
        },{
            id = "t1",
            label = "花冠等待1：",
            hover = "替换头盔模式\n装备花冠后等待多久饮用药剂",
            default = fn_get,
            fn = fn_save("t1"),
            type = "radio",
            data = t_util:BuildNumInsert(0, 30, function(i)
                return {data = i, description = i.."帧"}
            end),
        },{
            id = "t2",
            label = "花冠等待2：",
            hover = "替换头盔模式使用\n饮用药剂多久后装备头盔",
            default = fn_get,
            fn = fn_save("t2"),
            type = "radio",
            data = t_util:BuildNumInsert(0, 30, function(i)
                return {data = i, description = i.."帧"}
            end),
        },
    },
    priority = 99,
})

local function IsElixir(item_inv)
    if save_data.sw and e_util:IsValid(item_inv) and item_inv:HasTag("ghostlyelixir") then
        if (save_data.ctrl and TheInput:IsControlPressed(CONTROL_FORCE_STACK)) or not save_data.ctrl then
            local hat
            if save_data.head then
                hat = p_util:IsEquipped(prefab_hat)
            else
                hat = p_util:GetItemFromAll(prefab_hat, nil, nil, {"equip", "body", "container", "backpack"})
            end
            return hat and {useitem = item_inv, equip = hat}
        end
    end
end


i_util:AddHoverOverFunc(function(str, player, item_inv, item_world)
    if IsElixir(item_inv) then
        if type(str) == "string" and save_data.sw then
            local str_in = t_util:IGetElement({
                t_util:GetRecur(STRINGS, "ACTIONS.LOOKAT.GENERIC") or "检查",
                STRINGS.ACTIONS.USEITEM or "使用",
            }, function(str_in)
                return str:find(str_in) and str_in
            end)
            if type(str_in)=="string" then
                local str_drink = t_util:GetRecur(STRINGS, "ACTIONS.GIVE.DRINK") or "喝{item}"
                if type(str_drink) == "string" then
                    return str:gsub(str_in, str_drink:gsub("{item}", ""))
                end
            end
        end
    end
end)


AddClassPostConstruct("widgets/invslot", function(self)
    local _OnControl = self.OnControl
    self.OnControl = function(self, control, down, ...)
        local item = down and control == CONTROL_SECONDARY and IsElixir(self.tile and self.tile.item)
        if item and ThePlayer then
            if save_data.head or p_util:IsEquipped(prefab_hat) then
                local act = p_util:GetAction("useitem", "APPLYELIXIR", true, item.useitem, item.equip)
                if act then
                    return p_util:DoAction(act, RPC.ControllerUseItemOnItemFromInvTile, act.action.code, item.equip, item.useitem)
                end
            else
                local head = p_util:GetEquip("head")
                p_util:Equip(item.equip)
                ThePlayer:DoTaskInTime(save_data.t1 * FRAMES, function()
                    if m_util:IsHost() then
                        local act = p_util:GetAction("useitem", "APPLYELIXIR", true, item.useitem, item.equip)
                        if act then
                            return p_util:DoAction(act, RPC.ControllerUseItemOnItemFromInvTile, act.action.code, item.equip, item.useitem)
                        end
                    elseif ACTIONS.APPLYELIXIR then
                        
                        SendRPCToServer(RPC.ControllerUseItemOnItemFromInvTile, ACTIONS.APPLYELIXIR.code, item.equip, item.useitem)
                    end
                    ThePlayer:DoTaskInTime(save_data.t2 * FRAMES, function()
                        if e_util:IsValid(head) then
                            p_util:Equip(head)
                        end
                    end)
                end)
            end
        end
        return _OnControl(self, control, down, ...)
    end
end)