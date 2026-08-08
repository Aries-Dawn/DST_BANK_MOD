if m_util:IsServer() or m_util:IsMilker() then
    return
end
local save_id, string_thank = "thanks", "特别鸣谢"
local default_data = {
    mine = false,           
    fix = "闪电附身",
    move = "雪花",
}
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)
local UserTable = {
    ["76561198426806125"] = {
        fix = "闪电附身",
        move = "雪花",
        label = "呼吸",
        desc = "群鸟绘卷的作者",
        hover = "是作者！",
    },
    ["76561198993383229"] = {
        fix = "月神降世",
        move = "雪花",
        label = "呼啦啦",
        desc = "早上好，以防我见不着你，所以下午好，晚上好，晚安！",
        hover = "发现好多bug，为绘卷添砖加瓦！",
    },
    ["76561199134213846"] = {
        fix = "闪电附身",
        move = "雪花",
        label = "初心桑麻",
        desc = "蕾姆真是太可爱了,我永远喜欢蕾姆",
        hover = "发现好多bug，为绘卷添砖加瓦！",
    },
    ['76561199211743561'] = {
        fix = "漩涡",
        move = "冰",
        label = "咬一口星星奶酪",
        desc = "星星奶酪，好吃的星星奶酪，哎嘿",
        hover = "完善T键控制台",
    },
    ['76561198309975624'] = {
        fix = "月神降世",
        move = "冰",
        label = "超级Joker",
        desc = "相信自己有能力，那么你就真的会有。",
        hover = "T键控制台完善贴图",
    },
    ['76561199182167353'] = {
        fix = "闪电附身",
        move = "痕迹",
        label = "八雪",
        desc = "诶, 发现野生的肉丸。",
        hover = "T键控制台完善贴图",
    },
    ['76561198297714368'] = {
        fix = "雨云",
        move = "雪花",
        label = "青雨",
        desc = "天青色等烟雨",
        hover = "T键控制台完善贴图",
    },
    ['76561199118545368'] = {
        fix = "闪电附身",
        move = "裂隙",
        label = "糖炒栗子星人",
        desc = "不是故事的结局不够好，而是我们对故事的要求过多",
        hover = "T键控制台完善贴图",
    },
    ["76561198163711010"] = {
        fix = "闪电附身",
        move = "雪花",
        label = "晓佳乐",
        desc = " 群鸟绘卷代言人晓佳乐在线为你服务",
        hover = "BUG测试员",
    },
    ["76561199088296896"] = {
        fix = "月神降世",
        move = "音符",
        label = "抹茶麻薯糯米糍",
        desc = " 每日学术进度5%，饥荒进度100%",
        hover = "T键控制台完善贴图",
    },
    ["76561198306201750"] = {
        fix = "闪电附身",
        move = "裂隙",
        label = "❀Luka❀",
        desc = "烟花易逝，人情长存。",
        hover = "T键控制台完善贴图",
    },
    ["76561198443435603"] = {
        fix = "雨云",
        move = "雪花",
        label = "sudatime",
        desc = "来和饥佬玩耍吧󰀍~",
        hover = "发现好多bug，为绘卷添砖加瓦！",
    },
    ["76561198373125486"] = {
        fix = "闪电附身",
        move = "花瓣",
        label = "󰀍Ou椰子咕o󰀍",
        desc = "像椰子一样坚决不咕的饥佬！",
        hover = "完善功能【怪物预警】",
    },
    ['76561198205451564'] = {
        fix = "月神降世",
        move = "雪花",
        label = "JKstring",
        desc = "这个需求没问题,但是我需要16岁美少女来测试功能",
        hover = "修复绘卷的疑难杂症",
    },
    ["76561199471728571"] = {
        fix = "月神降世",
        move = "雪花",
        label = "月夜睦雨声",
        desc = "很认真的在发呆和无所事事就已经很努力了",
        hover = "T键控制台物品分类",
    },
    ["76561199080863191"] = {
        fix = "火焰附身",
        move = "雪花",
        label = "小谢",
        desc = "莫愁前路无知己，天下谁人不识君。",
        hover = "快捷宣告完善多个角色台词",
    },
    ["76561199510051627"] = {
        fix = "闪电附身",
        move = "裂隙",
        label = "CyB-T",
        desc = "想要吗，别来问我󰀉",
        hover = "为绘卷制作视频教程",
    },
    KU_osFM6k2H = {
        fix = "漩涡",
        move = "雪花",
        label = "󰀒violet",
        desc = "这永恒大陆十分的有趣，有你在的游戏万分的好玩",
        hover = "为绘卷制作视频教程",
    },
    KU_CjFIZiTh = {
        fix = "火焰附身",
        move = "花瓣",
        label = "莹贝贝",
        desc = "呼，幸好有你在，感觉心头暖暖的。",
        hover = "为绘卷制作视频教程",
    },
    KU_jXab3Ejm = {
        fix = "雨云",
        move = "冰",
        label = "小宇",
        desc = "纯净档，小开不算开",
        hover = "为绘卷制作视频教程",
    },
    ["76561199751930023"] = {
        fix = "闪电附身",
        move = "雪花",
        label = "Ningishu",
        desc = "Ciallo~",
        hover = "为绘卷制作视频教程",
    },
    KU_1lRu_BZr = {
        fix = "火焰附身",
        move = "雪花",
        label = "景典",
        desc = "景典宇宙无敌世界第一帅",
        hover = "为绘卷制作视频教程",
    },
    ["76561199796927299"] = {
        fix = "闪电附身",
        move = "雪花",
        label = "αlpha",
        desc = "祝大家天天开心",
        hover = "为绘卷制作视频教程",
    },
    KU_3RvV906o = {
        fix = "月神降世",
        move = "雪花",
        label = "ai_杨易心",
        desc = "易心最可爱，来陪易心玩一辈子饥荒可以嘛",
        hover = "为绘卷制作视频教程",
    },
    KU_mjA2x0Tc = {
        fix = "火焰附身",
        move = "冰",
        label = "EMT",
        desc = "我现在什么都不缺了！",
        hover = "为绘卷制作视频教程",
    },
    KU_p843wCVK = {
        fix = "火焰附身",
        move = "裂隙",
        label = "着火了不是我干的",
        desc = "肯定不是我干的别在t我了",
        hover = "为绘卷制作视频教程",
    },
    KU_qRBOnWzi = {
        fix = "闪电附身",
        move = "雪花",
        label = "󰀐阿刊󰀐",
        desc = "我是显眼包",
        hover = "为绘卷制作视频教程",
    },
    KU_jntKH_5p = {
        fix = "闪电附身",
        move = "雪花",
        label = "Chenchenxu",
        desc = "你是好人，我跟着你",
        hover = "为绘卷制作视频教程",
    },
    KU_9Gv_xeWk = {
        fix = "火焰附身",
        move = "音符",
        label = "小平安",
        desc = "特效泰裤辣！",
        hover = "为绘卷制作视频教程",
    },
    ["76561199378096907"]= {
        fix = "火焰附身",
        move = "雪花",
        label = "鲨鲨",
        desc = "纯绿玩",
        hover = "为绘卷制作视频教程",
    },
    KU_TCDTv6KY = {
        fix = "闪电附身",
        move = "雪花",
        label = "没名字有木有",
        desc = "我到底叫啥呢",
        hover = "为绘卷制作视频教程",
    },
}
t_util:Pairs(UserTable, function(id, data)
    data.id = id
end)

i_util:AddLeftClickFunc(function(pc, player, down, act_left, ent_mouse)
    if not ent_mouse or not ent_mouse:HasTag("player") then return end
    if player == ent_mouse then return end
    if (act_left and act_left.action and act_left.action.id == "LOOKAT") then
        local id_klei = ent_mouse.userid
        local data = id_klei and TheNet:GetClientTableForUser(id_klei)
        local id_net = data and data.netid
        if not id_net then return end
        local data_fx = UserTable[id_klei] or UserTable[id_net]
        if not data_fx then return end
        if data_fx.desc then
            u_util:Say("󰀍特别鸣谢󰀍", data_fx.desc, "self", "红色")
        end
        if save_data[data_fx.id] then return end
        e_util:AddMoonFx(ent_mouse)
    end
end)
local FixTable = {
    ["闪电附身"] = function()
        local inst = e_util:SpawnNull()
        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.AnimState:SetBank("lavaarena_hammer_attack_fx")
        inst.AnimState:SetBuild("lavaarena_hammer_attack_fx")
        inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
        inst.AnimState:SetFinalOffset(1)
        inst.AnimState:SetScale(1.5, 1.5)
        inst.AnimState:PlayAnimation("crackle_loop", true)
        return inst
    end,
    ["火焰附身"] = function()
        local inst = e_util:SpawnNull()
        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.AnimState:SetBank("bernie_fire_fx")
        inst.AnimState:SetBuild("bernie_fire_fx")
        inst.AnimState:PlayAnimation("bernie_fire_reg", true)
        inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
        inst.AnimState:SetScale(0.8, 0.7)
        inst.AnimState:SetMultColour(1,0.7,0,0.3)
        return inst
    end,
    ['月神降世'] = function()
        local inst = e_util:SpawnNull()
        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.AnimState:SetBank("fx_book_moon")
        inst.AnimState:SetBuild("fx_book_moon")
        inst.AnimState:PushAnimation("play_fx")
        inst.AnimState:SetScale(4, 4)
        inst.AnimState:SetDeltaTimeMultiplier(0.5)
        inst.Transform:SetPosition(0, -6, 0)
        return inst
    end,
    ['雨云'] = function()
        local inst = e_util:SpawnNull()
        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.AnimState:SetBank("fx_book_rain")
        inst.AnimState:SetBuild("fx_book_rain")
        inst.AnimState:PushAnimation("play_fx")
        inst.AnimState:SetScale(2, 2)
        inst.Transform:SetPosition(-2, 0, -2)
        return inst
    end,
    ['漩涡'] = function()
        local inst = e_util:SpawnNull()
        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.AnimState:SetBank("atrium_gate_overload_fx")
        inst.AnimState:SetBuild("atrium_gate_overload_fx")
        inst.AnimState:PlayAnimation("idle_loop", true)
        inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
        inst.AnimState:SetFinalOffset(1)
        inst.AnimState:SetOrientation(ANIM_ORIENTATION.OnGround) 
        inst.AnimState:SetLayer(LAYER_BACKGROUND) 
        inst.AnimState:SetScale(2.3, 2.3)
        inst.Transform:SetPosition(0, 0, 7.2)
        inst.AnimState:SetAddColour(unpack(h_util:GetWRGB("呼吸紫")))
        return inst
    end
}
local MoveTable = {
    ["花瓣"] = "attackfx_handpillow_petals",
    ["天体"] = "alterguardian_laserscorch",
    ['痕迹'] = "deerclops_laserscorch",
    ['音符'] = "battlesong_attach",
    ['水渍'] = "bile_puddle_land",
    ['放屁'] = "cavein_dust_low",
    ['泡泡'] = "crab_king_bubble1",
    ['雪花'] = "crab_king_icefx",
    ['冰'] = "deer_ice_flakes",
    ['孢子'] = "farm_plant_unhappy",
    ['裂隙'] = "fossilspike2_base",
}
local id_thread = "fix_move_threand"
local function AddFix(player, name)
    if player._fix_fx then
        player._fix_fx:Remove()
        player._fix_fx = nil
    end
    local fx_func = name and FixTable[name]
    if not fx_func then return end
    player._fix_fx = fx_func()
    player._fix_fx.entity:SetParent(player.entity)
end
local function AddMove(player, name)
    local function stop()
        if player._move_fx then
            KillThreadsWithID(id_thread)
            player._move_fx:SetList(nil)
            player._move_fx = nil
        end
    end
    stop()
    local move_func = name and MoveTable[name]
    if not move_func then return end
    player._move_fx = StartThread(function()
        local anim = e_util:GetAnim(player)
        while player._move_fx do
            if anim=="run_loop" then
                local move_fx
                if type(move_func) == "string" then
                    move_fx = SpawnPrefab(move_func)
                else
                    move_fx = move_func()
                end
                local pos = player:GetPosition()
                move_fx.Transform:SetPosition(pos.x, 0, pos.z)
                move_fx.persists = false
                move_fx:DoTaskInTime(2, function(fx)
                    fx:Remove()
                end)
            end
            d_util:Wait(0.5)
            anim = e_util:GetAnim(player)
        end
        stop()
    end, id_thread)
end

local function SetMyFx(player, show)
    if not e_util:IsValid(player) then
        return
    end
    AddFix(player, show and save_data.fix)
    AddMove(player, show and save_data.move)
end

AddPlayerPostInit(function(player)
    player:DoTaskInTime(0, function()
        if player == ThePlayer and m_util:IsHuxi() then
            if save_data.mine then
                SetMyFx(player, true)
            end
        else
            local id_klei = player.userid
            local data = id_klei and TheNet:GetClientTableForUser(id_klei)
            local id_net = data and data.netid
            if not id_net then return end
            local data_fx = UserTable[id_klei] or UserTable[id_net]
            if data_fx then
                if not save_data[data_fx.id] then
                    AddFix(player, data_fx.fix)
                    AddMove(player, data_fx.move)
                end
            end
        end
    end)
end)


local screendata = t_util:PairToIPair(UserTable, function(id, data)
    return {
        id = id,
        label = data.label,
        fn = function(value)
            local players = e_util:FindEnts(ThePlayer, nil, nil, "player", {})
            t_util:IGetElement(players, function(player)
                local id_klei = player.userid
                local data = id_klei and TheNet:GetClientTableForUser(id_klei)
                local id_net = data and data.netid
                if not id_net then return end
                if (id_net == id or id_klei == id) then
                    local data_fx = UserTable[id]
                    if not data_fx then return end
                    if value then
                        AddFix(player)
                        AddMove(player)
                    else
                        AddFix(player, data_fx.fix)
                        AddMove(player, data_fx.move)
                    end
                    return true
                end
            end)
            fn_save(id)(value)
        end,
        hover = "贡献："..data.hover.."\n勾选此选项则关闭该玩家的拉风特效",
        default = fn_get,
    }
end)

if m_util:IsHuxi() then
    local screendata_start = {
        {
            id = "mine",
            label = "个人特效",
            fn = function(value)
                fn_save("mine")(value)
                SetMyFx(ThePlayer, value)
            end,
            hover = "是否展示个人特效",
            default = fn_get,
        },
        {
            id = "fix",
            label = "天降神通：",
            fn = function(value)
                fn_save("fix")(value)
                if ThePlayer then
                    AddFix(ThePlayer, value)
                end
            end,
            hover = "绑定玩家的神通",
            default = fn_get,
            type = "radio",
            data = t_util:PairToIPair(FixTable, function(name)
                return {data = name, description = name}
            end)
        },
        {
            id = "move",
            label = "步步生莲：",
            fn = function(value)
                fn_save("move")(value)
                if ThePlayer then
                    AddMove(ThePlayer, value)
                end
            end,
            hover = "玩家脚下不断生成的特效",
            default = fn_get,
            type = "radio",
            data = t_util:PairToIPair(MoveTable, function(name)
                return {data = name, description = name}
            end)
        }
    }
    screendata = t_util:MergeList(screendata_start, screendata)
end

local function Fn()
    m_util:AddBindShowScreen({
        title = "󰀍 特别鸣谢 󰀍",
        id = "thanks",
        data = screendata,
    })()
    h_util:CreatePopupWithClose("󰀍 特别鸣谢 󰀍",  "󰀍感谢这些玩家在本模组开发时给予的帮助󰀍", {{text="󰀍", cb = function()end}})
end
m_util:AddBindIcon(string_thank, "icon_health", "󰀍感谢这些玩家或者作者对本模组的帮助󰀍", true, Fn, nil, -9999)