with obj_player
{
	state = -4
	hsp = 0
	vsp = 0
	x = -200
	y = -200
}

vspeed = lerp(vspeed, (mky_up - mky_down) * 12, 0.2)
y = lerp(y, clamp(y, (array_length(info)-1)*-200, 200), 0.3)

if mky_slap2 || pky_grab2
	instance_destroy()