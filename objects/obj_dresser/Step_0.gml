if place_meeting(x, y, obj_player)
{
	alpha = approach(alpha, 1, 0.1)
	if pky_up2
	{
		scr_soundeffect(sfx_baconfive_scream,2,false)
		if obj_player.character == chars.mildred
			obj_player.character = chars.milton
		else if obj_player.character == chars.milton
			obj_player.character = chars.preoutman
		else // if obj_player.character == chars.preoutman
			obj_player.character = chars.mildred
	}
}
else
	alpha = approach(alpha, 0, 0.1)