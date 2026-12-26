function scr_player_tumble()
{
    var move = pky_right + pky_left;
	
	if (character == chars.milton && !grounded)
	{
		if vsp < 13
			vsp = 13
		if movespeed < 6
			movespeed = 6
		if move != 0
		{
			xscale = move
			if xscale != sign(hsp)
				hsp = approach(hsp, movespeed * move, 2)
			else
				hsp = approach(hsp, movespeed * move, 1)
		}
	}
	else if skatenic_is_tornado()
	{
		image_speed = 0.5 * xscale
		vsp = 24
		movespeed = max(movespeed, 11)
		if move != 0
		{
			hsp = approach(hsp, movespeed * move, 0.75)
			if move != xscale
				movespeed = 11
		}
		else
			hsp = approach(hsp, 0, 0.2)
	}
	else
	{
		hsp = movespeed * xscale;
		if (movespeed < 6)
			movespeed = 6
	    if (sprite_index != sprites.dive && sprite_index != spr_milton_diveprep)
	        image_speed = movespeed / 18;
	    else
	        image_speed = 0.5;
	}
    
    buffers.dashcloud--;
    if (buffers.dashcloud <= 0 && grounded)
    {
        buffers.dashcloud = 12;
		if skatenic_is_tornado()
		{
			buffers.dashcloud = max(1, 12-abs(hsp)/3)
			if abs(hsp) > 3
				create_particleStatic(spr_dashcloud1, x, y, sign(hsp), 1);
		}
		else
			create_particleStatic(spr_dashcloud1, x, y, xscale, 1);
    }
    
	buffers.afterimageBlur--
    if (buffers.afterimageBlur <= 0)
    {
        buffers.afterimageBlur = 3;
        create_blur_effect(sprite_index, image_index, x, y, xscale);
    }
    
    slope_momentum();
    crouchslip--;
    
    if ((sprite_index == sprites.rolling || sprite_index == sprites.crouchslip || sprite_index == sprites.rollstart || sprite_index == spr_skatenic_diveground) && !grounded)
    {
        FMODevent_oneshot("event:/Sfx/Player/dive", x, y);
        sprite_index = sprites.dive;
        image_index = 0;
        vsp = 10;
    }
    
    if (sprite_index == sprites.dive || sprite_index == spr_milton_diveprep) && !skatenic_is_tornado()
    {
        if (jumpBuffer && !grounded)
        {
            vsp = -6;
            sprite_index = sprites.divebomb;
            image_index = 0;
            state = scr_player_groundpoundstart;
            squashX = 1.3;
            squashY = 0.8;
			if character == chars.milton
				sprite_index = sprites.groundpoundstart;
			if character == chars.bacon_twist
			{
				create_particleStatic(spr_player3groundpoundStartEffect,x,y,1)
				sprite_index = sprites.groundpoundstart;
			}
        }
    }
    
    if (character == chars.milton)
    {
        if (sprite_index == spr_milton_diveprep && animation_end())
            sprite_index = sprites.dive;
        
        if (jumpBuffer && !scr_solid(x, y - 16) && grounded)
        {
            state = scr_player_hammerwirl;
            flash = true;
            vsp = -16;
            squashX = 1.3;
            squashY = 0.8;
            movespeed = hsp;
            FMODevent_oneshot("event:/Sfx/Player/hammerbounce", x, y);
            image_index = 0;
            sprite_index = spr_milton_hammerwirl;
            exit;
        }
    }
    
    if (sprite_index == sprites.dive && grounded)
    {
		if character == chars.bacon_twist
		{
			if character == chars.bacon_twist
				scr_soundeffect(sfx_player_bt_ballbounce)
			sprite_index = spr_player3_bounceLand
			image_index = 0
			jumpstop = false
			vsp = -15
			state = scr_player_twistedBuzzsaw
			exit
		}
		if character == chars.skatenic
			sprite_index = spr_skatenic_diveground;
		else
		{
			sprite_index = sprites.rollstart;
		    image_index = 0;
		}
    }
    
    if (sprite_index == sprites.rollstart && animation_end())
    {
        sprite_index = sprites.rolling;
        image_index = 0;
    }
    if (character == chars.bacon_dream && grounded && jumpBuffer && !scr_solid(x, y - 16))
	{
		jumpstop = false;
	    sprite_index = spr_player1_grabspinny;
	    image_index = 0;
	    state = scr_player_dreambounce;
	    vsp = -15;
	}
	
	if (scr_solid(x, y - 16) || slapBuffer > 0) && skatenic_is_tornado()
    {
		if sign(move) != 0
			xscale = sign(move)
		else if sign(hsp) != 0
			xscale = sign(hsp)
		if slapBuffer > 0
		{
	        slapBuffer = false;
			create_particleStatic(spr_superdashcloud, x, y, xscale, 1);
		}
        sprite_index = sprites.rolling;
        image_index = 0;
    }
	
	if character == chars.milton && movespeed > 6
		movespeed -= 0.02
	if (character == chars.milton && !grounded) && (place_meeting(x + xscale + hsp, y-6, obj_solid) && !place_meeting(x, y-6, obj_solid))
    {
        FMODevent_oneshot("event:/Sfx/Player/hammerbounce", x, y);
        with create_particleStatic(spr_miltonEffect, x + (5 * xscale), y, 1, -2)
		{
			pal_spr = other.spr_palette
			pal_ind = other.palIndex
		}
        xscale *= -1;
		movespeed = min(20,max(movespeed, move != 0 ? 17 : 8))
		hsp = xscale * movespeed
        squashX = 1.3;
        squashY = 0.8;
    }
    else if !skatenic_is_tornado() && ((place_meeting(x + xscale, y, obj_solid) && !scr_slope(x + xscale,y+1)) || (place_meeting(x + xscale, y-6, obj_solid) && !place_meeting(x, y-6, obj_solid)))
    {
		if (character == chars.milton)
        {
            FMODevent_oneshot("event:/Sfx/Player/hammerbounce", x, y);
            with create_particleStatic(spr_miltonEffect, x + (5 * xscale), y, 1, -2)
			{
				pal_spr = other.spr_palette
				pal_ind = other.palIndex
			}
            xscale *= -1;
			movespeed = min(20,max(movespeed+1, 8))
			hsp = xscale * movespeed
            squashX = 1.3;
            squashY = 0.8;
        }
		else if (character == chars.bacon_dream && sprite_index == sprites.dive)
		{
			xscale *= -1;
			create_particleStatic(spr_player1bounceEffect, x, y, 1, -2);
			FMODevent_oneshot("event:/Sfx/Player/bump", x, y);
		}
		else
		{
            crouchslip = 0;
            FMODevent_oneshot("event:/Sfx/Player/bump", x, y);
            state = scr_player_hitwall;
            sprite_index = sprites.wallsplat;
            image_index = 0;
		}
    }
    
    if (!pky_down && !scr_solid(x, y - 16) && grounded && crouchslip <= 0)
    {
		if skatenic_is_tornado()
		{
			verticalMovespeed = -12
			movespeed = abs(hsp)
			grounded = false
			scale = 1.35
            state = scr_player_climbwall;
			plrsnds_play(sfx_skatenic_bounce,x,y)
            sprite_index = sprites.wallclimb;
		}
		else
		{
	        plrsnds_play(sfx.rollgetup, x, y);
	        image_index = 0;
	        sprite_index = sprites.rollgetup;
	        state = scr_player_mach2;
		}
    }
}
