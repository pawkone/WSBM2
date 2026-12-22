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