

local v_util = {
    array_two = {},
    spacing = 0,
    spicals = {},
    stucks = {},
    normals = {}
}
local e_util = require "util/entutil"
local t_util = require "util/tableutil"
local c_util = require "util/calcutil"
local prefab_fire, prefab_torch = "vault_torch_flame", "vault_torch"













function v_util:GetTorch(x, z)
    return e_util:FindEnt({x = x, z = z}, prefab_torch, 2)
end

function v_util:IsSpecialEnt(ent)
    local anim = e_util:GetAnim(ent)
    return anim and anim:find("broken_")
end


function v_util:IsSpecial(x, z)
    local torch = self:GetTorch(x, z)
    return self:IsSpecialEnt(torch)
end

function v_util:IsStuck(x, z)
    local torch = self:GetTorch(x, z)
    local anim = e_util:GetAnim(torch)
    return anim and anim:find("stuck_")
end



function v_util:IsFire(x, z)
    local fire = e_util:FindEnt({x = x, z = z}, "vault_torch_flame", 2, nil, {})
    if fire and fire.entity then
        local parent = fire.entity:GetParent()
        return parent and parent.prefab == prefab_torch
    end
    return false
end

function v_util:SpawnMatrix(ents)
    self.spacing = c_util:SpawnMatrix(ents, self.array_two)
    if not c_util:CheckMatrix(self.array_two, 3, 3) then
        return
    end
    for i = 1, 3 do
        for j = 1, 3 do
            local pos = self.array_two[i][j]
            if self:IsSpecial(pos.x, pos.z) then
                table.insert(self.spicals, pos)
            elseif self:IsStuck(pos.x, pos.z) then
                table.insert(self.stucks, pos)
            else
                table.insert(self.normals, pos)
            end
        end
    end
end



function v_util:Debug()
    local path = v_util:FindPath()
    local ret = path and path[1]
    h_util.SetAddColor(ret, "蓝色")
    return ret
end




function v_util:FindPath()
    if not c_util:CheckMatrix(self.array_two, 3, 3) then
        return
    end
    
    local function contains(tbl, elem)
        for _, v in ipairs(tbl) do
            if v == elem then return true end
        end
        return false
    end

    local normals = self.normals or {}
    local stucks = self.stucks or {}
    local spicals = self.spicals or {}
    local array = self.array_two

    
    local state = {}        
    local types = {}        
    local coords = {}       
    local specialIndex = {} 

    for i = 1, 3 do
        state[i] = {}
        types[i] = {}
        coords[i] = {}
        for j = 1, 3 do
            local coord = array[i][j]
            coords[i][j] = coord
            state[i][j] = self:IsFire(coord.x, coord.z) and true or false

            if contains(stucks, coord) then
                types[i][j] = "stuck"
            elseif contains(spicals, coord) then
                types[i][j] = "special"
                specialIndex[#specialIndex + 1] = {i = i, j = j}
            else
                types[i][j] = "normal"
            end
        end
    end

    local function allLit(s)
        for i = 1, 3 do
            for j = 1, 3 do
                if not s[i][j] then return false end
            end
        end
        return true
    end

    if allLit(state) then
        return {}  
    end

    
    local dirs = {{-1, 0}, {1, 0}, {0, -1}, {0, 1}}
    local normalEffect = {}
    for i = 1, 3 do
        normalEffect[i] = {}
        for j = 1, 3 do
            local list = {{i = i, j = j}}
            for _, d in ipairs(dirs) do
                local ni, nj = i + d[1], j + d[2]
                if ni >= 1 and ni <= 3 and nj >= 1 and nj <= 3 then
                    local t = types[ni][nj]
                    if t == "normal" or t == "special" then
                        list[#list + 1] = {i = ni, j = nj}
                    end
                end
            end
            normalEffect[i][j] = list
        end
    end

    local numSpecials = #specialIndex

    
    local function encode(s, used)
        local val = 0
        for i = 1, 3 do
            for j = 1, 3 do
                val = val * 2
                if s[i][j] then val = val + 1 end
            end
        end
        for k = 1, numSpecials do
            val = val * 2
            if used[k] then val = val + 1 end
        end
        return val
    end

    
    local function buildPath(visited, goalKey)
        local path = {}
        local node = visited[goalKey]
        while node.parent do
            local act = node.action
            local coord = coords[act.i][act.j]
            table.insert(path, 1, {x = coord.x, z = coord.z, target = act.target})
            node = visited[node.parent]
        end
        return path
    end

    
    local function bfs(allowSpecial)
        local visited = {}
        local queue = {}
        local initialUsed = {}
        for k = 1, numSpecials do initialUsed[k] = false end

        local startKey = encode(state, initialUsed)
        visited[startKey] = {
            state = state,
            used = initialUsed,
            parent = nil,
            action = nil
        }
        queue[1] = {state = state, used = initialUsed, key = startKey}
        local head = 1

        while head <= #queue do
            local cur = queue[head]
            head = head + 1
            local s = cur.state
            local used = cur.used

            for i = 1, 3 do
                for j = 1, 3 do
                    local t = types[i][j]

                    if t == "normal" then
                        
                        local newS = {}
                        for ii = 1, 3 do
                            newS[ii] = {}
                            for jj = 1, 3 do
                                newS[ii][jj] = s[ii][jj]
                            end
                        end
                        for _, pos in ipairs(normalEffect[i][j]) do
                            newS[pos.i][pos.j] = not newS[pos.i][pos.j]
                        end

                        local newUsed = {}
                        for k = 1, numSpecials do newUsed[k] = used[k] end
                        local newKey = encode(newS, newUsed)

                        if not visited[newKey] then
                            local action = {i = i, j = j, target = newS[i][j]}
                            visited[newKey] = {
                                state = newS,
                                used = newUsed,
                                parent = cur.key,
                                action = action
                            }
                            queue[#queue + 1] = {state = newS, used = newUsed, key = newKey}
                            if allLit(newS) then
                                return buildPath(visited, newKey)
                            end
                        end

                    elseif t == "special" and allowSpecial then
                        
                        local idx = nil
                        for k = 1, numSpecials do
                            local sp = specialIndex[k]
                            if sp.i == i and sp.j == j then
                                idx = k
                                break
                            end
                        end
                        
                        if s[i][j] and not used[idx] then
                            local newS = {}
                            for ii = 1, 3 do
                                newS[ii] = {}
                                for jj = 1, 3 do
                                    newS[ii][jj] = s[ii][jj]
                                end
                            end
                            newS[i][j] = false
                            local newUsed = {}
                            for k = 1, numSpecials do newUsed[k] = used[k] end
                            newUsed[idx] = true
                            local newKey = encode(newS, newUsed)

                            if not visited[newKey] then
                                local action = {i = i, j = j, target = false}
                                visited[newKey] = {
                                    state = newS,
                                    used = newUsed,
                                    parent = cur.key,
                                    action = action
                                }
                                queue[#queue + 1] = {state = newS, used = newUsed, key = newKey}
                                if allLit(newS) then
                                    return buildPath(visited, newKey)
                                end
                            end
                        end
                    end
                end
            end
        end
        return nil
    end

    
    local path = bfs(false)
    if path then return path end

    
    path = bfs(true)
    return path or nil
end

return v_util