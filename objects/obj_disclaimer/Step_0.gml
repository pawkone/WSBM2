with obj_player
{
	state = -4
	hsp = 0
	vsp = 0
	x = -200
	y = -200
}

if mky_jump2 || pky_jump2
{
	if file_exists(game_save_id+$"setupdone_v{global.setupversion}.txt")
	{
		with obj_player
			targetRoom = rm_menu_mainMenu
		if scr_fadeout()
			instance_destroy()
	}
	else
	{
		instance_create(0,0,obj_setup)
		instance_destroy()
	}
}