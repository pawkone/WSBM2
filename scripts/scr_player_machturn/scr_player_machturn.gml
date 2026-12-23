function scr_player_machturn()
{
    image_speed = 0.35;
    hsp = movespeed * xscale;
    var move = pky_right + pky_left;
	movespeed = approach(movespeed, 0, 0.4);
    buffers.dashcloud--;
    if (buffers.dashcloud <= 0 && grounded)
    {
        buffers.dashcloud = 12;
        create_particleStatic(spr_dashcloud1, x, y, xscale, 1);
    }
    
	buffers.afterimageBlur--
    if (buffers.afterimageBlur <= 0)
    {
        buffers.afterimageBlur = 3;
        create_blur_effect(sprite_index, image_index, x, y, xscale);
    }
    if character == chars.bacon_redem || character == chars.bacon_twist
	{
		var _m2 = sprite_index == sprites.mach2turn
		var _m3 = sprite_index == sprites.mach3turn
	    if grounded && (animation_end() || (_m2 && abs(hsp) < 1.5) || (_m3 && abs(hsp) < 4))
	    {
		    if _m2 || _m3
		    {
				if _m3 && character == chars.bacon_redem
				{
					flash = true
					create_particleStatic(spr_player3shineEffect, x, y, 1, -2)
				}
		        xscale *= -1
		        movespeed = _m3 ? 12 : 8
		        state = _m3 ? scr_player_mach3 : scr_player_mach2
		        sprite_index = _m3 ? sprites.mach3 : sprites.mach2
		        image_index = 0
		    }
	    }
		if animation_end(sprites.mach2turn) || animation_end(sprites.mach3turn)
			image_index = image_number - 1
	}
	else
	{
		var _m2 = animation_end(sprites.mach2turn) || sprite_index == sprites.mach2turnfall
		var _m3 = animation_end(sprites.mach3turn) || sprite_index == sprites.mach3turnfall
	    if grounded
	    {
		    if _m2 || _m3
		    {
		        xscale *= -1
		        movespeed = _m3 ? 12 : 8
		        state = _m3 ? scr_player_mach3 : scr_player_mach2
		        sprite_index = _m3 ? sprites.mach3 : sprites.mach2
		        image_index = 0
		    }
	    }
		else if (character == chars.baconfive || _m2 || _m3) && sprite_index != sprites.mach2turnfall && sprite_index != sprites.mach3turnfall
		{
			sprite_index = sprite_index == sprites.mach3turn ? sprites.mach3turnfall : sprites.mach2turnfall
			squashX = 1.3
			squashY = 0.8
			plrsnds_play(sfx.voice_gasp, x, y)
		}
	}
}
