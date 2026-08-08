local Screen = require "widgets/screen"
local Text = require "widgets/text"
local Image = require "widgets/image"
local TEMPLATES = require "widgets/redux/templates"
local e_util = require "util/entutil" 
local c_util = require "util/calcutil"
local h_util = require "util/hudutil"
local t_util = require "util/tableutil"
local r_util = require "util/roleutil"
local s_mana = require "util/settingmanager"
local default_data = {
    hex = "#9681ff"
}
local save_data, fn_get, fn_save = s_mana:InitLoad("popupcolor", default_data)

local function fn_ps()
    TheFrontEnd:PopScreen()
end


local PC = Class(Screen, function(self, fn_ok, hex_default, meta)
	Screen._ctor(self, "PopupColorScreen")
    self.black = self:AddChild(TEMPLATES.BackgroundTint())
    self.proot = self:AddChild(TEMPLATES.ScreenRoot())
    self.hex = save_data.hex

    self.dialog = self.proot:AddChild(TEMPLATES.CurlyWindow(750, 450, "颜色选择器", {
        {text = "取消",cb = fn_ps},
        {text = "键入颜色", cb = function()
            h_util:CreateWriteWithClose("示例1：#245779   示例2：30,225,134", {
            text = h_util.yes,
            cb = function(str)
                local cleaned = str:gsub("%s+", "")
                local ns = {}
                for n in cleaned:gmatch("([^,，、;；]+)") do
                    local num = tonumber(n)
                    if num and num <= 255 then
                        table.insert(ns, num)
                    end
                end 
                if #ns==3 then
                    self:SelColor(RGB(ns[1], ns[2], ns[3]))
                else
                    local hex = string.gsub(cleaned, "#", "") 
                    local r = tonumber(string.sub(hex, 1, 2), 16)
                    local g = tonumber(string.sub(hex, 3, 4), 16)
                    local b = tonumber(string.sub(hex, 5, 6), 16)
                    if r and g and b then
                        self:SelColor(RGB(r, g, b))
                    else
                        i_util:DoTaskInTime(.1, function()
                            h_util:CreatePopupWithClose("不行的", "你输入的格式不对哦。\n示例1：#245779\n示例2：30, 225, 134")
                        end)
                    end
                end
            end
    })
        end},
        {text = "确认颜色",cb = function()
            save_data.hex = self.hex
            if type(fn_ok) == "function" then
                
                
                fn_ok(self.hex)
            else
                fn_save()
            end
            fn_ps()
        end},
    }))

    self.px, self.py = 0, 50

    self:BuildPreview()
    self:BuildWheel()
    self:BuildLeftUp()
    if hex_default then
        self:SelColor(h_util:GetColor(hex_default))
    end
    
end)

function PC:BuildWheel()
    local px, py = self.px, self.py
    
    
    
    self.CW = self.proot:AddChild(Image("images/color_wheel.xml", "color_wheel.tex"))
    self.CW:SetPosition(px, py)

    self.CW._core = self.CW:AddChild(Image("images/hx_icons1.xml", "black_wheel.tex"))
    self.CW._core:SetScale(.3, .3)
    self.CW._core:SetClickable(false)

    local _OnMouseButton = self.CW.OnMouseButton
    self.CW.OnMouseButton = function(UI, btn, down, x, y, ...)
        if down and UI._core and btn==MOUSEBUTTON_LEFT then
            local pos = h_util:GetUIPosition(UI, x, y)
            if pos then
                local color = self:PosToColor(pos)
                self:SelColor(color)
                
                UI._core:SetPosition(pos)
            end
        end
        return _OnMouseButton(UI, btn, down, x, y, ...)
    end

    local function fn_move(x, y)
        local pos = h_util:GetUIPosition(self.CW, x, y)
        if pos then
            local color = self:PosToColor(pos)
            self.IMG1:SetTint(unpack(color))
        end
    end
    r_util:ActivateUIMouseMove(self.CW, fn_move)

    self.CW_text = self.proot:AddChild(Text(TALKINGFONT, 30, "点击色相盘选择颜色"))
    self.CW_text:SetPosition(px, py - 180)
end

function PC:BuildPreview()
    local px, py = self.px+333, self.py+100
    self.IMG0 = self.proot:AddChild(Image("images/hx_icons2.xml", "white64.tex"))
    self.IMG0:SetTint(unpack(h_util:GetColor(save_data.hex)))
    self.IMG0:SetPosition(px, py)
    self.IMG0_text = self.proot:AddChild(Text(TALKINGFONT, 30, "回忆颜色："))
    self.IMG0_text:SetPosition(px-80, py)
    local _OnMouseButton = self.IMG0.OnMouseButton
    self.IMG0.OnMouseButton = function(UI, btn, down, ...)
        if down and btn==MOUSEBUTTON_LEFT then
            self:SelColor(h_util:GetColor(save_data.hex))
        end
        return _OnMouseButton(UI, btn, down, ...)
    end

    self.IMG1 = self.proot:AddChild(Image("images/hx_icons2.xml", "white64.tex"))
    self.IMG1:SetTint(1, 1, 1, 1)
    self.IMG1:SetPosition(px, py - 100)
    self.IMG1_text = self.proot:AddChild(Text(TALKINGFONT, 30, "预览颜色："))
    self.IMG1_text:SetPosition(px-80, py - 100)

    
    self.IMG2 = self.proot:AddChild(Image("images/hx_icons2.xml", "white64.tex"))
    self.IMG2:SetTint(1, 1, 1, 1)
    self.IMG2:SetPosition(px, py - 200)
    self.IMG2_text = self.proot:AddChild(Text(TALKINGFONT, 30, "确认颜色："))
    self.IMG2_text:SetPosition(px-80, py - 200)
end


function PC:BuildLeftUp()
    local px, py = self.px - 330, self.py+110
    local colors = {
        {'红色',RGB(255, 0, 0),},
        {'橙色',RGB(255, 125, 0),},
        {'黄色',RGB(255, 255, 0),},
        {'绿色',RGB(0, 255, 0),},
        {'青色',RGB(0, 255, 255),},
        {'蓝色',RGB(0, 0, 255),},
        {'紫色',RGB(255, 0, 255),},
        {'灰色',RGB(74, 75, 75),},
        {"珊瑚", RGB(255, 127, 80),},
        {'淡粉', RGB(255, 192, 203),},
        {'暗红', RGB(139, 0, 0),},
        {'米汤', RGB(255, 228, 196),},
        {'秘鲁', RGB(205, 133, 63),},
        {'淡蓝', RGB(135, 206, 250),},
        {'中紫', RGB(147, 112, 219),},
        {'标棕', RGB(127, 76, 51),},
    }
    for i, color in ipairs(colors) do
        local img = self.proot:AddChild(Image("images/hx_icons2.xml", "white64.tex"))
        img:SetSize(28, 28)
        img:SetTint(unpack(color[2]))
        local sx = i%2 == 1 and 0 or 100
        local sy = math.floor((i-1)/2)*-32
        img:SetPosition(px+sx, py+sy)
        local txt = self.proot:AddChild(Text(TALKINGFONT, 25, color[1]))
        txt:SetPosition(px+sx+40, py+sy)

        h_util:BindMouseClick(img, {
            [MOUSEBUTTON_LEFT] = function()
                self:SelColor(color[2])
            end
        }, {sound = "mute"})
        end
end


function PC:PosToColor(pos)
    local radius = 150
    local r=math.min(math.sqrt(pos.x*pos.x+pos.y*pos.y),radius)
    local h=((math.atan2(pos.y,pos.x)-PI*5/12)%(2*PI))*3/PI
    local f=r/radius
    local s,v=math.min(f*2,1),math.min((1-f)*2,1)
    local c,x,m=v*s,v*s*(1-math.abs(h%2-1)),v-v*s
    local t={
        {c,x,0},{x,c,0},{0,c,x},
        {0,x,c},{x,0,c},{c,0,x}
    }
    local rgb=t[math.floor(h)+1]
    return {rgb[1]+m,rgb[2]+m,rgb[3]+m,1}
end


function PC:ColorToPos(color)
    local PI = math.pi
    local radius = 150
    local eps = 1e-6

    local r, g, b = color[1], color[2], color[3]
    local max_val = math.max(r, g, b)
    local min_val = math.min(r, g, b)
    local v = max_val
    local c = max_val - min_val
    local s = (v > eps) and (c / v) or 0

    
    local h
    if c < eps then
        h = 0  
    elseif v == r then
        h = ((g - b) / c) % 6
    elseif v == g then
        h = ((b - r) / c) + 2
    else
        h = ((r - g) / c) + 4
    end
    if h < 0 then h = h + 6 end

    
    local f
    if v < eps then
        
        f = 1
        h = 0
    elseif s < eps then
        
        f = 0
        h = 0
    else
        if v > 1 - eps and s <= v then
            f = s / 2
        else
            f = 1 - v / 2
        end
        
        if f < 0 then f = 0 elseif f > 1 then f = 1 end
    end

    local rho = f * radius
    local theta = (h * PI / 3 + PI * 5 / 12) % (2 * PI)
    local x = rho * math.cos(theta)
    local y = rho * math.sin(theta)
    return Vector3(x, y)
end



function PC:SelColor(color)
    self.IMG2:SetTint(unpack(color))
    local pos = self:ColorToPos(color)
    self.CW._core:SetPosition(pos)
    h_util:PlaySound("gem")
    self.hex = c_util:ColorToHex(color)
end

return PC
