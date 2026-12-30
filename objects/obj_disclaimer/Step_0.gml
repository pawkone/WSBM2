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
	instance_create(0,0,obj_setup)
	instance_destroy()
}