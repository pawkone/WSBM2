if !instance_exists(obj_player)
	exit

//run on the wat ta
var _check = false
with obj_player
{
	if mask_index != spr_player_crouchmask && round(vsp) == 0 && abs(hsp) > 0 && bbox_bottom == other.bbox_top
	{
		with other.solidid
			y = -1000
		if place_meeting(x,y+1,other) && !scr_solid(x,y+1)
			_check = true
		with other.solidid
			y = ystart
	}
}

if _check
{
	if solidid < 0
	{
		solidid = instance_create(x,bbox_top,obj_solid)
		solidid.image_xscale = image_xscale*2
	}
	waterrunbuf--
	if waterrunbuf mod 4 == 0 //smart i hope (fuck off me)
		create_particleStatic(spr_dashcloud1, obj_player.x, obj_player.y, obj_player.xscale, obj_player.depth+1)
	if waterrunbuf <= 0
	{
		waterrunbuf = 16
		create_particleStatic(spr_superdashcloud, obj_player.x+obj_player.xscale*-24, obj_player.y, obj_player.xscale, obj_player.depth+1)
	}
}
else if solidid >= 0
{
	if instance_exists(solidid)
		instance_destroy(solidid)
	solidid = -4
}

with instance_place(x,y,obj_player)
{
	var _states = [scr_player_water, scr_player_noclip]
	if !array_contains(_states, state) && !is_transfo_all()
	{
		create_particleStatic(spr_kungfueffect, x, y, 1, depth+1)
		create_particleStatic(spr_parryeffect, x, y, 1, depth+1)
		movespeed = hsp
		state = scr_player_water
	}
}