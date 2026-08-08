if m_util:IsServer() then
    return
end
local save_id, string_aq = "littledro", "排队论加强"
local default_data = {
    sw = true,
    cane_dist = 5,
    dirtpile = m_util:IsHuxi(),
}
local mod_data = {
    QAAQ_from = GetModConfigData("QAAQ_from"),
    QAAQ_cane = GetModConfigData("QAAQ_cane"),
    QAAQ_dig = GetModConfigData("QAAQ_dig")
}
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)
local function mod_get(conf)
    return mod_data[conf]
end

local tool_from
local actions_accept = {"CHOP", "MINE", "SCYTHE", "NET", "DIG", "HAMMER", "REMOVELUNARBUILDUP", "FILL"}
local canes_accept = {"cane", "orangestaff", "walking_stick"}

local function LoadConfig()
    if mod_data.QAAQ_from == "body" then
        tool_from = {"body"}
    elseif mod_data.QAAQ_from == "cont" then
        tool_from = {"container", "backpack"}
    else
        tool_from = {"container", "backpack", "body"}
    end
end
local function mod_save(conf)
    return function(value)
        mod_data[conf] = m_util:SaveModOneConfig(conf, value, modname)
        LoadConfig()
    end
end
local function IsFarming()
    local hand = p_util:GetEquip("hands")
    if hand then
        return 
        hand:HasActionComponent("wateryprotection") or 
        hand:HasActionComponent("terraformer") or 
        hand:HasTag("scythe_tool") 
        or e_util:IsLightSourceEquip(hand) 
        or hand:HasOneOfTags({"umbrella"})
    end
end
local function FnNotCane()
    local hand = p_util:GetEquip("hands")
    if hand then
        return e_util:IsLightSourceEquip(hand) or table.contains({"lureplant_rod"}, hand.prefab) or hand:HasOneOfTags({"umbrella"})
    end
end


LoadConfig()
AddComponentPostInit("actionqueuer", function(self, player)
    
    
if RemoveActionQueuerActionList then
        RemoveActionQueuerActionList("allclick", "CHOP", "MINE", "NET", "EAT")
        AddActionQueuerActionList("leftclick", "CHOP", "MINE", "NET", "EAT")
        AddActionQueuerActionList("rightclick", "FILL")
        AddActionQueuerActionList("allclick", "FILL")
    end

local _GetAction = self.GetAction
    self.GetAction = function(self, target, rightclick, pos)
        local act, ret = _GetAction(self, target, rightclick, pos)

        if act and act.action and act.action.id == "FILL" and act.invobject then
            if e_util:GetPercent(act.invobject) >= 100 then
                act = nil 
            end
        end

        if act then
            return act, ret
        end
        
        if save_data.sw and not p_util:GetActiveItem() then

            local prefabs_inv = {"wateringcan", "premiumwateringcan"}
            local can_tool = p_util:GetItemFromAll(prefabs_inv, nil, function(item)
                return e_util:GetPercent(item) < 100
            end, tool_from)
            if can_tool then
                local fill_act = p_util:GetAction("equip", "FILL", rightclick, can_tool, target)
                if fill_act then
                    return fill_act, rightclick or false
                end
            end

            if not IsFarming() then
                local tools = p_util:GetItemsFromAll(nil, nil, function(tool)
                    return e_util:GetItemEquipSlot(tool) == "hands"
                end, tool_from)
                act = t_util:IGetElement(tools or {}, function(tool)
                    if rightclick then
                        return not p_util:GetAction("equip", actions_accept, nil, tool, target) and
                                   p_util:GetAction("equip", actions_accept, true, tool, target)
                    else
                        return p_util:GetAction("equip", actions_accept, nil, tool, target)
                    end
                end)
                if act then
                    return act, rightclick or false
                end
            end
        end
    end

    local _SendActionAndWait = self.SendActionAndWait
    self.SendActionAndWait = function(self, act, rightclick, target)
        
        if save_data.sw and not p_util:GetActiveItem() and not FnNotCane() then
            while e_util:IsValid(target) and self:IsSelectedEntity(target) do
                local flag
                local dist = e_util:GetDist(target)
                local act_dist = act and type(act.distance) == "number" and act.distance or save_data.cane_dist
                if dist and dist > act_dist then
                    if mod_data.QAAQ_cane then
                        local func_walk = Mod_ShroomMilk.Func.EquipWalk
                        if not (func_walk and func_walk()) then
                            p_util:EquipPrefab(canes_accept)
                        end
                    end
                    p_util:WalkTo(target:GetPosition())
                    flag = true
                end
                if not flag and not p_util:IsBusying() then
                    break
                end
                d_util:Wait()
            end

            if act and act.invobject then
            if p_util:GetEquip("hands") ~= act.invobject then
                p_util:Equip(act.invobject)
            end
          end
        end
        return _SendActionAndWait(self, act, rightclick, target)
    end

    local function ClickEnt(ent, actid)
        if not (ent and actid) then return end
        local lact = self:GetAction(ent)
        local ract = self:GetAction(ent, true)
        local _act, _click
        if ract and ract.action and ract.action.id == actid then
            _act, _click = ract, true
        elseif lact and lact.action and lact.action.id == actid then
            _act, _click = lact, false
        end
        if _act then
            self:SelectEntity(ent, _click)
            if self.action_thread then
                if coroutine.running() then
                    self:SendActionAndWait(_act, _click, ent)
                end
            else
                self:ApplyToSelection()
            end
        end
    end

    local _DeselectEntity = self.DeselectEntity
    self.DeselectEntity = function(self, ent)
        _DeselectEntity(self, ent)
        if save_data.sw then
            if mod_data.QAAQ_dig and e_util:IsValid(ent) and ent:HasTag("stump") and (self.IsWalkButtonDown and not self:IsWalkButtonDown()) then
                local dist = e_util:GetDist(ent)
                if dist and dist < 4 then
                    ClickEnt(ent, "DIG")
                end
            
            
            
            
            
            
            
             end
        end
    end
   
    local _CantSelectEntity = self.CantSelectEntity
    self.CantSelectEntity = function(self, target, rightclick, pos, act)
        if target and target.prefab == "compostingbin" and act and act.action.id == "ADDCOMPOSTABLE" then
            local prefab = act.invobject and act.invobject.prefab
            if prefab then
                local count = 0
                local items = p_util:GetItemsFromAll(prefab, nil, nil, {"body", "equip", "mouse", "backpack", "container"})
                if items then
                    for _, item in ipairs(items) do
                        count = count + e_util:GetStackSize(item)
                    end
                end

                self.cb_tracker = self.cb_tracker or {}
                if self.cb_tracker.target ~= target then
                    self.cb_tracker.target = target
                    self.cb_tracker.count = count
                    self.cb_tracker.attempts = 0
                else
                    if count < self.cb_tracker.count then
                        self.cb_tracker.count = count
                        self.cb_tracker.attempts = 0
                    elseif count > self.cb_tracker.count then
                        self.cb_tracker.count = count
                    else
                        self.cb_tracker.attempts = self.cb_tracker.attempts + 1
                        if self.cb_tracker.attempts >= 8 then
                            self.full_bins = self.full_bins or {}
                            self.full_bins[target] = true
                        end
                    end
                end
            end

            if self.full_bins and self.full_bins[target] then
                return true
            end
        end
        if _CantSelectEntity then
            return _CantSelectEntity(self, target, rightclick, pos, act)
        end
    end

    local _ClearActionThread = self.ClearActionThread
    self.ClearActionThread = function(self)
        self.full_bins = nil
        self.cb_tracker = nil 
        if _ClearActionThread then
            return _ClearActionThread(self)
        end
    end

    local _WaterAtPoint = self.WaterAtPoint
    self.WaterAtPoint = function(self, pos, item)
        if not item or not item:IsValid() or e_util:GetPercent(item) <= 0 then
            local new_can = p_util:GetItemFromAll({"wateringcan", "premiumwateringcan"}, nil, function(it)
                return e_util:GetPercent(it) > 0
            end, {"equip", "body", "backpack", "container"})
            
            if new_can then
                if p_util:GetEquip("hands") ~= new_can then
                    p_util:Equip(new_can)
                    Sleep(FRAMES * 5)
                end
                item = new_can 
            else
                if self.inst.components.talker then
                    self.inst.components.talker:Say("所有水壶都没水了！")
                end
                return false 
            end
        end
        return _WaterAtPoint(self, pos, item)
    end

    local _GetClosestTarget = self.GetClosestTarget
    self.GetClosestTarget = function(self, list)
        if list == self.water_tiles and type(list) == "table" then
            local mindistsq, target, best_has_crop
            local player_pos = self.inst:GetPosition()
            local px, pz = player_pos.x, player_pos.z
            
            for id, pos in pairs(list) do
                local curdistsq = (px - pos.x)^2 + (pz - pos.z)^2
                local has_crop = #TheSim:FindEntities(pos.x, 0, pos.z, 2, {"farm_plant"}) > 0
                
                if not target then
                    mindistsq = curdistsq
                    target = pos
                    best_has_crop = has_crop
                else
                    if has_crop and not best_has_crop then
                        mindistsq = curdistsq
                        target = pos
                        best_has_crop = true
                    elseif has_crop == best_has_crop and curdistsq < mindistsq then
                        mindistsq = curdistsq
                        target = pos
                    end
                end
            end
            return target
        end
        return _GetClosestTarget(self, list)
    end


end)

local screen_data = {{
    id = "sw",
    label = "总开关",
    fn = fn_save("sw"),
    hover = "排队论加强的总开关\n【推荐去外面模组设置里禁用】",
    default = fn_get
}, {
    id = "QAAQ_from",
    label = "工具位置：",
    fn = mod_save("QAAQ_from"),
    hover = "自动切哪里的工具",
    default = mod_get,
    type = "radio",
    data = {{
        description = "任何位置",
        data = "all"
    }, {
        description = "仅物品栏",
        data = "body"
    }, {
        description = "仅背包",
        data = "cont"
    }}
}, {
    id = "QAAQ_cane",
    label = "手杖过渡",
    fn = mod_save("QAAQ_cane"),
    hover = "选中目标过远时是否切手杖赶路",
    default = mod_get
}, {
    id = "cane_dist",
    label = "过渡距离：",
    fn = fn_save("cane_dist"),
    hover = "大于此距离时自动切手杖",
    default = fn_get,
    type = "radio",
    data = t_util:BuildNumInsert(1, 20, 1, function(i)
        return {
            data = i,
            description = i
        }
    end)
}, {
    id = "QAAQ_dig",
    label = "铲除树根",
    fn = mod_save("QAAQ_dig"),
    hover = "排队论砍树后是否允许自动铲树根",
    default = mod_get
}, 








{
    id = "url",
    label = "订阅原模组",
    fn = function()
        VisitURL("https://steamcommunity.com/sharedfiles/filedetails/?id=2753482847")
    end,
    hover = "点击订阅原mod\n 原mod还有【提灯工作】等功能",
    default = true
}}
m_util:AddBindShowScreen(save_id, string_aq, "alterguardianhatshard_green", "排队论将会自动切工具！", {
    title = "排队论加强【原作者littledro】",
    id = save_id,
    data = screen_data
}, modname)
