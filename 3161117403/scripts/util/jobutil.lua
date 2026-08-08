local e_util = require "util/entutil" 
local h_util = require "util/hudutil"
local m_util = require "util/modutil"
local c_util = require "util/calcutil"
local t_util = require "util/tableutil"
local p_util = require "util/playerutil"
local u_util = require "util/userutil"

local j_util = {}


local SHOWTURFGRID
local TurfGrids = {}
function j_util:TurfGrid(radius, hex)
    if not m_util:InGame() then return end
    if not radius then return end
    SHOWTURFGRID = not SHOWTURFGRID
    t_util:IPairs(TurfGrids, function(grid)
        grid:Remove()
    end)
    TurfGrids = {}
    if SHOWTURFGRID then
        local cx, _, cz = TheWorld.Map:GetTileCenterPoint(ThePlayer.Transform:GetWorldPosition())
        if not cx then
            return u_util:Say("网格列阵", "该地形不可用", nil, "红色", true)
        end
        for i = -radius, radius do
            for j = -radius, radius do
                local x, z = 4*i+cx, 4*j+cz
                local tg = SpawnPrefab("gridplacer")
                if tg then
                    local color = h_util:GetColor(hex)
                    tg.AnimState:SetMultColour(unpack(color))
                    tg.Transform:SetPosition(x, 0, z)
                    table.insert(TurfGrids, tg)
                end
            end
        end
    end
    u_util:Say("网格列阵", SHOWTURFGRID, nil, hex, true)
end


function j_util:GetRecipeNeedIngPrefab(recipe)
    local builder = recipe and ThePlayer and ThePlayer.replica.builder
    local inventory = builder and ThePlayer.replica.inventory
    if inventory then
        return t_util:IGetElement(recipe.ingredients, function(v)
            local ing_prefab = v.type
            local has, num_found = inventory:Has(ing_prefab, math.max(1, RoundBiasedUp(v.amount * builder:IngredientMod())), true)
            return not has and ing_prefab
        end)
    end
end


function j_util:GetLastRecipeNeedIngPrefab(recipe, max, loc)
    
    local prefab_need = self:GetRecipeNeedIngPrefab(recipe)
    loc = loc or 0
    max = max or 6
    if prefab_need and p_util:CanBuild(prefab_need) then
        return prefab_need
    elseif loc <= max then
        local _recipe = GetValidRecipe(prefab_need)
        return _recipe and self:GetLastRecipeNeedIngPrefab(_recipe, max, loc+1)
    end
end


function j_util:MakeRecipe(name_recipe)
    if not name_recipe then return end
    local recipe = AllRecipes[name_recipe]
    local product = recipe and recipe.product
    local builder =  product and t_util:GetRecur(ThePlayer, "replica.builder")
    if not builder then
        return
    end
    local buffered = builder:IsBuildBuffered(name_recipe)
    local knows = buffered or builder:KnowsRecipe(recipe)
    local has_ingredients = buffered or builder:HasIngredients(recipe)
    if not has_ingredients and TheWorld.ismastersim then
        ThePlayer:PushEvent("cantbuild", { owner = ThePlayer, recipe = recipe })
        has_ingredients = builder:HasIngredients(recipe)
    end
    local skin = Profile:GetLastUsedSkinForItem(product)
    local pc = t_util:GetRecur(ThePlayer, "components.playercontroller")
    if buffered then
        if recipe.placer == nil then
            builder:MakeRecipeFromMenu(recipe, skin)
            return true
        elseif pc then
            pc:StartBuildPlacementMode(recipe, skin)
            return true
        end
    elseif knows then
        if has_ingredients then
            if recipe.placer == nil then
                builder:MakeRecipeFromMenu(recipe, skin)
                return true
            elseif pc then
                builder:BufferBuild(name_recipe)
                if not builder:IsBuildBuffered(name_recipe) then
                    return
                end
                pc:StartBuildPlacementMode(recipe, skin)
                return true
            end
        else
            
            local prefab_can = self:GetLastRecipeNeedIngPrefab(recipe, 6, 0)
            if prefab_can then
                builder:MakeRecipeFromMenu(GetValidRecipe(prefab_can), Profile:GetLastUsedSkinForItem(prefab_can))
                return true, prefab_can
            end
        end
    else
        local tech_level = builder:GetTechTrees()
        if CanPrototypeRecipe(recipe.level, tech_level) then
            if has_ingredients then
                if recipe.placer == nil then
                    builder:MakeRecipeFromMenu(recipe, skin)
                    return true
                elseif pc then
                    builder:BufferBuild(recipe.name)
                    if not builder:IsBuildBuffered(recipe.name) then
                        return true
                    end
                    pc:StartBuildPlacementMode(recipe, skin)
                    local bh = t_util:GetRecur(ThePlayer, "components.builder")
                    if bh then
                        bh:ActivateCurrentResearchMachine(recipe)
                        bh:UnlockRecipe(recipe.name)
                    end
                    return true
                end
            else
                local prefab_can = self:GetLastRecipeNeedIngPrefab(recipe, 6, 0)
                if prefab_can then
                    builder:MakeRecipeFromMenu(GetValidRecipe(prefab_can), Profile:GetLastUsedSkinForItem(prefab_can))
                    return true, prefab_can
                end
            end
        end
    end
end

return j_util