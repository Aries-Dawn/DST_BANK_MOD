local previews = {}
local turf_size = 4
local turf_grid_radius = 10
local tiles_id = {GROUND.OCEAN_START, GROUND.OCEAN_COASTAL, GROUND.OCEAN_COASTAL_SHORE}
local save_id, str_show = "sw_showhkit", "浅海地皮显示"
local default_data = {
    sw = true,
}
local save_data, fn_get, fn_save = s_mana:InitLoad(save_id, default_data)

local function fn_clear()
    t_util:IPairs(previews, function(preview)
        preview:Remove()
    end)
    previews = {}
end
local function fn_preview()
    fn_clear()
    local cx, _, cz = TheWorld.Map:GetTileCenterPoint(ThePlayer.Transform:GetWorldPosition())
    local radius = turf_grid_radius * turf_size
    for x = cx - radius, cx + radius + turf_size, turf_size do
        for z = cz - radius, cz + radius + turf_size, turf_size do
            if table.contains(tiles_id, TheWorld.Map:GetTileAtPoint(x, 0, z)) then
                local hkit = SpawnPrefab("hfloorkit")
                hkit.Transform:SetPosition(x, 0, z)
                table.insert(previews, hkit)
            end
        end
    end
end




i_util:AddPlayerActivatedFunc(function(player, world, pusher, saver)
    player:ListenForEvent("refreshinventory", function()
        if not save_data.sw then return end
        local item = p_util:GetActiveItem()
        if item and item.prefab == "dock_kit" then
            fn_preview()
            e_util:SetBindEvent(item, "stacksizedirty", fn_preview)
        else
            fn_clear()
        end
    end)
end)

m_util:AddGameData("sw_a_tiny", str_show, {
    id = "sw",
    label = str_show,
    fn = fn_save("sw"),
    hover = "拿起码头地皮时，将显示周围的浅海区域",
    default = fn_get,
    type = "dashimg",
    prefab = "dock_kit",
    data = {
        [true] = {label = "显示浅海区域", color = "蓝色"},
        [false] = {label = "不作任何修改"}
    },
})