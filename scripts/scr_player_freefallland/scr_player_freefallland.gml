function scr_player_freefallland()
{
    image_speed = 0.35;
    vsp = 0;
    hsp = 0;
    movespeed = 0;
    
    if (animation_end())
    {
		if character == chars.bacon_redem && pky_jump
		{
			var move = pky_right + pky_left
			vsp = -15
			jumpstop = false 
			sprite_index = spr_player2_buzzsaw
			image_index = 0
			image_index = 0 
			flash = true
			state = scr_player_dropdashstart
			if move != 0
				xscale = move
			movespeed = move * 13
			hsp = move * 13
			exit
		}
		else if (sprite_index == sprites.hitceiling)
        {
            state = scr_player_jump;
            sprite_index = sprites.spinout;
            vsp = 2;
			exit
        }
        else if (sprite_index == sprites.groundpoundland || sprite_index == sprites.divebombland || sprite_index == spr_skatenic_crusherend)
        {
            state = scr_player_normal;
            image_index = 0;
            sprite_index = sprites.land;
			exit
        }
        else if (sprite_index == sprites.piledriverend)
        {
            state = scr_player_jump;
            vsp = -8;
            image_index = 0;
            sprite_index = sprites.fall;
			exit
        }
    }
}
