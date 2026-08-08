


local f_util = require "util/fn_hxcb"
local ss = {
    {   id = "delete", 
        hover = "清理搜索",
        fn = function(self)
            self:SearchGrid("")
        end
    }, 
    {
        id = "search",
        hover = "立即搜索",
        fn = function(self)
            self:SearchGrid()
        end
    },
    {
        id = "silver",
        hover = "银手指模式",
        fn = function()
            f_util:FingerSilverStart()
        end
    },
    {
        id = "close",
        hover = "关闭面板",
        fn = function(self)
            if self.CB then
                self.CB:Hide()
            end
        end
    },
    
    
    
    
    
    
    
    
}


return table.reverse(ss)