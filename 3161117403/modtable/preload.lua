local assets = {
	"modicon",
	
	"images/myseeds",
	
	"images/bottom_text_grid",
	"images/hx_or",
	"images/hx_icons1",
	"images/hx_icons2",
	"images/hx_square",
	"images/hx_ui",
	"images/hx_long",
	"images/hx_long2",
	"images/keyup",
	"images/keydown",
	"images/spaceup",
	"images/spacedown",
	"images/cb_under_construction",
	"images/color_wheel",
}

Assets = {
	
	Asset("ANIM", "anim/hx_trans.zip"), 
	
	Asset("ANIM", "anim/firefighter_placement.zip"),
	
	Asset("SOUNDPACKAGE", "sound/hx_shutup.fev"),
	Asset("SOUND", "sound/hx_slient.fsb"),
	
	Asset("SHADER", "shaders/hxshader.ksh"),
}

t_util:IPairs(assets, function(asset)
	table.insert(Assets, Asset("ATLAS", asset..".xml"))
	table.insert(Assets, Asset("IMAGE", asset..".tex"))
end)

PrefabFiles = {
	
	"hrange",
	"harrow",
	
	"hminisign",
	
	"hgrid",
	"hfloorkit",
}