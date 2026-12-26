with (instance_place(x, y - 1, obj_player))
{
	var _m = -pky_up + pky_down
	if _m == 0 exit
    if ((_m == -1 && place_meeting(x, y, obj_ladder)) || ((_m == 1 && grounded && !place_meeting(x, y + 1, obj_solid)) && (state == scr_player_normal || state == scr_player_jump || state == scr_player_freefallland || state == scr_player_crouch || state == scr_player_tumble)))
    {
        state = scr_player_ladder;
        hsp = 0;
        movespeed = 0;
        
        if _m == 1 && grounded
		{
			var _i = 0
			while !place_meeting(x, y, obj_ladder) && _i < 32
			{
				y++
				_i++
			}
		}
    }
}
