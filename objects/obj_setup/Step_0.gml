with obj_player
{
	state = -4
	hsp = 0
	vsp = 0
	x = -200
	y = -200
}
shake = approach(shake, 0, 1)
x = 960*0.75 + (shake > 0 ? random_range(-shake,shake) : 0)
y = yy + (shake > 0 ? random_range(-shake,shake) : 0)
statetimer = max(statetimer-1, -1)
if statetimer == 0
{
	state++
	if state == 1
		scr_soundeffect(sfx_setupMillyAppear, 0.9)
	if state == 3
	{
		image_index = 1
		var _s = scr_soundeffect(sfx_setupMillyBlink, 1.1)
		audio_sound_set_track_position(_s, 0.08)
		statetimer = 5
	}
	else if state == 4
	{
		image_index = 0
		scr_soundeffect(sfx_setupMillyNext, 1.24)
		create_particleStatic(spr_setupMillyfuckyou,x,y,1,depth-1).image_speed = 0.66
		statetimer = 4
	}
	else if state == 5
	{
		image_speed = 0.82
		shake += 20
		create_particleStatic(spr_kungfueffect,x,y-72,1,depth-1)
		statetimer = 30
		image_yscale = 2
		image_xscale = 0.5
	}
	else if state == 6
	{
		shake += 16
		create_particleStatic(spr_groundpoundeffectTTWOB,x+12,y-26,1,depth-1)
		image_yscale = 0.5
		image_xscale = 2
		statetimer = 10
	}
	else if state == 7
	{
		audio_stop_all()
		room_goto(rm_menu_mainMenu)
	}
}
if image_index > 11
{
	image_speed = 1/60
	if animation_end()
		image_index = image_number-1
}
if state == 1
{
	vsp -= 0.7
	yy += vsp
	if yy <= 470
	{
		state++
		statetimer = 100
		vsp *= 0.75
	}
}
else if state == 2
{
	if vsp < 0
		vsp += 0.66
	vsp += 0.6
	yy += vsp
	if yy >= 470
	{
		yy = 470
		vsp *= -0.9
		if vsp < -2
			scr_soundeffect(sfx_setupMillyLand, random_range(0.9,1.1))
		else
			vsp = 0
	}
}
image_yscale = lerp(image_yscale, 1, 0.15)
image_xscale = lerp(image_xscale, 1, 0.15)