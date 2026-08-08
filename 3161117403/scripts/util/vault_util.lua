local v_util = {
    array_two = {},
    spacing = 0
}
local e_util = require "util/entutil"
local t_util = require "util/tableutil"
local c_util = require "util/calcutil"
local prefab_lagj, prefab_vuzi, prefab_iszi = "abysspillar_trial", "abysspillar", "abysspillar_minion"
local tags_vuzi = {"abysspillar"}
local id_dir = "_hx_dir_start"

function v_util:fn_pillar(x, z)
    return e_util:FindEnt({
        x = x,
        z = z
    }, prefab_vuzi, .5, tags_vuzi, {})
end


function v_util:SpawnMatrix()
    
    local pillars = e_util:FindEnts(nil, prefab_vuzi, nil, tags_vuzi, {})
    if #pillars == 0 then return end
    self.spacing = c_util:SpawnMatrix(pillars, self.array_two)
end


function v_util:find_back_and_opposite_all(px, pz)
    
    local array_two = self.array_two
    local minx, maxx, minz, maxz = 1e9, -1e9, 1e9, -1e9
    for _, row in ipairs(array_two) do
        for _, c in ipairs(row) do
            minx = math.min(minx, c.x);
            maxx = math.max(maxx, c.x)
            minz = math.min(minz, c.z);
            maxz = math.max(maxz, c.z)
        end
    end

    
    local back_pt, edge
    for _, row in ipairs(array_two) do
        for _, c in ipairs(row) do
            if not back_pt then
                if (c.x == minx and px < minx) or (c.x == maxx and px > maxx) or (c.z == minz and pz < minz) or
                    (c.z == maxz and pz > maxz) then
                    if v_util:fn_pillar(c.x, c.z) then
                        back_pt = c
                        if c.x == minx then
                            edge = "left"
                        elseif c.x == maxx then
                            edge = "right"
                        elseif c.z == minz then
                            edge = "bottom"
                        elseif c.z == maxz then
                            edge = "top"
                        end
                    end
                end
            end
        end
        if back_pt then
            break
        end
    end

    if not back_pt then
        return nil, {}
    end

    
    local opp_x = (edge == "left" and maxx) or (edge == "right" and minx) or nil
    local opp_z = (edge == "bottom" and maxz) or (edge == "top" and minz) or nil

    
    local opp_pts = {}
    for _, row in ipairs(array_two) do
        for _, c in ipairs(row) do
            if (opp_x and c.x == opp_x) or (opp_z and c.z == opp_z) then
                if v_util:fn_pillar(c.x, c.z) then
                    table.insert(opp_pts, {
                        x = c.x,
                        z = c.z
                    })
                end
            end
        end
    end

    return back_pt, opp_pts
end

function v_util:fn_facing(inst)
    local facing = inst.AnimState:GetCurrentFacing()
    if not facing then
        return print("无法获取朝向")
    end
    local dh_fx = {2, 0, 6, 4, 1, 7, 3, 5}
    facing = dh_fx[facing + 1]
    local heading = TheCamera.headingtarget / 45 % 8
    facing = (facing - heading + 8) % 8
    local fc_dir = {
        [0] = {-1, 0},
        [4] = {1, 0},
        [2] = {0, 1},
        [6] = {0, -1}
    }
    
    inst[id_dir] = fc_dir[facing]
end


function v_util:GetFacing(inst)
    return inst and inst[id_dir]
end


function v_util:fn_dir(dir, pos)
    
    local iszi = e_util:FindEnt(pos, prefab_iszi, .2)
    local dir_start = self:GetFacing(iszi)
    
    return dir_start and self:fn_rotate(dir_start, dir)
end


function v_util:fn_goto(dir, pos)
  if not dir then
    return
  elseif not pos then
    return
  end
  return Vector3(pos.x, 0, pos.z) + Vector3(dir[1], 0, dir[2]) * self.spacing
end
function v_util:fn_samepos(x1, z1, x2, z2)
    return math.abs(x1-x2)<.2 and math.abs(z1-z2)<.2
end













function v_util:get_next_step(player_pos, m1_pos, m2_pos, targets)
  local dirs = {{0,1},{1,0},{0,-1},{-1,0}}


  local function fn_arrive(pos_tar)
      return t_util:IGetElement(targets, function(pos)
        return self:fn_samepos(pos.x, pos.z, pos_tar.x, pos_tar.z)
      end)
  end
  
  
  local function fn_occupy(pos_tar, poses_not)
    return t_util:IGetElement(poses_not, function(pos)
      return self:fn_samepos(pos.x, pos.z, pos_tar.x, pos_tar.z)
    end)
  end
  
  local function BFS(path_can, poses_dont, pos_loc, pos_m1_start, pos_m2_start)
    
    if fn_arrive(pos_loc) then
      return path_can
    end

    local pos_m1, pos_m2 = t_util:MergeMap(pos_m1_start), t_util:MergeMap(pos_m2_start)
    for _, dir in ipairs(dirs)do
    
      local pos_playertarget = self:fn_goto(dir, pos_loc)
      local poses_not = t_util:MergeList(poses_dont)
      local path_ok = t_util:MergeList(path_can)
          
      if pos_playertarget and self:fn_pillar(pos_playertarget.x, pos_playertarget.z) and not fn_occupy(pos_playertarget, poses_not) then
        
        table.insert(poses_not, pos_playertarget)


        
        local dir_iszi_1 = self:fn_dir(dir, m1_pos)
        local pos_iszi_1 = self:fn_goto(dir_iszi_1, pos_m1_start)
        
        if not pos_iszi_1 then
          return
        end
        if self:fn_pillar(pos_iszi_1.x, pos_iszi_1.z) and not fn_occupy(pos_iszi_1, poses_not) then
           pos_m1 = pos_iszi_1
           table.insert(poses_not, pos_m1)
        end


        local dir_iszi_2 = self:fn_dir(dir, m2_pos)
        local pos_iszi_2 = self:fn_goto(dir_iszi_2, pos_m2_start)
        if not pos_iszi_2 then
          return
        end
        if self:fn_pillar(pos_iszi_2.x, pos_iszi_2.z) and not fn_occupy(pos_iszi_2, poses_not) then
           pos_m2 = pos_iszi_2
           table.insert(poses_not, pos_m2)
        end


        
        table.insert(path_ok, pos_playertarget)
        
        local ret = BFS(t_util:MergeList(path_ok) , t_util:MergeList(poses_not), pos_playertarget, pos_m1, pos_m2)
        if ret and #ret>0 then
          return ret
        end
      end
    end
  end

  return BFS({}, {player_pos, m1_pos, m2_pos}, player_pos, m1_pos, m2_pos)
end

local D = {{0, 1}, {1, 0}, {0, -1}, {-1, 0}}

local function idx(d)
    for i, v in ipairs(D) do
        if v[1] == d[1] and v[2] == d[2] then
            return i
        end
    end
end

function v_util:fn_rotate(m, p)
    if m and p then
        m = {c_util:NormalizeNum(m[1]), c_util:NormalizeNum(m[2])}
        p = {c_util:NormalizeNum(p[1]), c_util:NormalizeNum(p[2])}
        local s = (idx(p)+idx(m)-2) % 4 + 1 
        return D[s]
    else
      return print("方向参数错误", m, p)
    end
end










function v_util:fn_normal(x)
    return x <= -0.5 and -1 or x >= 0.5 and 1 or 0
end

































































  



































           





































return v_util
