function scr_player_mach2()
{
    hsp = movespeed * xscale;
    var move = pky_right + pky_left;
    var _accel = 0.1;
    if (character == chars.milton)
        _accel = 0.08;
    
	if (movespeed < 6)
		movespeed = 6
	
    if (grounded)
        movespeed += _accel;
	else if (sprite_index == spr_milton_longjump || sprite_index == spr_milton_longjumpend)
	{
		if movespeed < 14
		    movespeed += 0.5
		else if movespeed < 17
			movespeed += 0.01
		else if movespeed < 24
			movespeed += 0.005
	}
		
    if pky_grab && grounded && (sprite_index == spr_milton_longjump || sprite_index == spr_milton_longjumpend)
    {
		if (move != 0)
	        xscale = move;
	    state = scr_player_hammerattack;
	    image_index = 4;
	    sprite_index = spr_milton_hammerspinprep;
		exit
    }
    
    buffers.afterimageMach--
    if (buffers.afterimageMach <= 0)
    {
        buffers.afterimageMach = 6;
        create_machEffect(sprite_index, image_index, x, y, xscale, movespeed / 12);
    }
    
    buffers.dashcloud--;
    if (buffers.dashcloud <= 0 && grounded)
    {
        buffers.dashcloud = 12;
        create_particleStatic(spr_dashcloud1, x, y, xscale, 1);
    }
    
    slope_momentum();
    
    if (animation_end() && sprite_index == sprites.mach1)
    {
        image_index = 0;
        sprite_index = sprites.mach2;
    }
    
    if (animation_end() && sprite_index == sprites.rollgetup)
    {
        image_index = 0;
        sprite_index = sprites.mach2;
    }
    
    if (animation_end() && sprite_index == sprites.mach2jump)
    {
        image_index = 0;
        sprite_index = sprites.mach2jumpend;
    }
    
    if (animation_end() && sprite_index == sprites.longjump)
    {
        image_index = 0;
        sprite_index = sprites.longjumpend;
    }
    
    if (animation_end() && sprite_index == sprites.walljumpstart)
    {
        image_index = 0;
        sprite_index = sprites.walljump;
    }
    
    if (!grounded && (sprite_index == sprites.mach2 || sprite_index == sprites.mach1))
    {
        image_index = 0;
        sprite_index = sprites.mach2jump;
    }
    
    if (grounded && (sprite_index == sprites.mach2jump || sprite_index == sprites.mach2jumpend || sprite_index == sprites.walljump || sprite_index == sprites.walljumpstart || sprite_index == sprites.longjump || sprite_index == sprites.longjumpend))
    {
        image_index = 3;
        sprite_index = sprites.mach2;
    }
    
    if (grounded && sprite_index == sprites.groundpoundcancel)
    {
        image_index = 0;
        sprite_index = sprites.rollgetup;
    }
    
    if (sprite_index == sprites.mach2)
        image_speed = movespeed / 18;
    else
        image_speed = 0.45;
    
    if (jumpstop == false && !pky_jump && vsp < grav)
    {
        jumpstop = true;
        vsp /= 20;
    }
    
    if movespeed >= 12 && grounded
    {
        movespeed = max(movespeed, 12);
        flash = true;
        state = scr_player_mach3;
        if (sprite_index != sprites.rollgetup)
        {
            image_index = 0;
            sprite_index = sprites.mach3;
        }
        exit;
    }
    
    if (jumpBuffer && coyote_time)
    {
        grounded = false;
        jumpBuffer = false;
        image_index = 0;
        sprite_index = sprites.mach2jump;
        vsp = -12;
        jumpstop = false;
        plrsnds_play(sfx.jump, x, y);
    }
    
    if (!pky_run && grounded)
    {
        if (sprite_index == sprites.mach1)
        {
            state = scr_player_normal;
            sprite_index = sprites.idle;
            image_index = 0;
            image_speed = 0.35;
            movespeed = 0;
        }
        else
        {
            plrsnds_play(sfx.machend, x, y);
            state = scr_player_machslide;
            sprite_index = sprites.machslidestart;
            image_index = 0;
        }
        exit;
    }
    
    if (move != xscale && move != 0 && grounded)
    {
        if (sprite_index == sprites.mach1)
        {
            xscale *= -1;
        }
        else
        {
            plrsnds_play(sfx.machturn, x, y);
            sprite_index = sprites.mach2turn;
            image_index = 0;
            state = scr_player_machturn;
            exit;
        }
    }
    
    if place_meeting(x + sign(hsp), y, obj_solid) && !scr_slope(x,y+1) && grounded
    {
        image_index = 0;
        sprite_index = sprites.wallsplat;
        state = scr_player_hitwall;
        FMODevent_oneshot("event:/Sfx/Player/bump", x, y);
        exit;
    }
    
    if (pky_down)
    {
        image_index = 0;
        sprite_index = sprites.rollstart;
        state = scr_player_tumble;
        create_particleStatic(spr_grabcloud, x, y, xscale, 1);
        exit;
    }
    
    if ((place_meeting(x + sign(hsp), y, obj_solid) && !grounded) || (scr_slope(x, y + 4) && place_meeting(x + sign(hsp), y - 4, obj_solid) && !place_meeting(x + hsp, y, obj_metalblock)))
    {
        if doBump(40, abs(hsp) + 1)
        {
			if character == chars.skatenic
			{
				verticalMovespeed = -18
				grounded = false
				squashX = 1.5
				squashY = 0.5
				plrsnds_play(sfx_skatenic_bounce,x,y)
			}
			else
				verticalMovespeed = movespeed+(character == chars.milton*3);
            state = scr_player_climbwall;
            sprite_index = sprites.wallclimb;
            image_index = 0;
            exit;
        }
    }
	
	if character == chars.bacon_crash
	{
		if jumpBuffer > 8 && !grounded
	    {
	        vsp = 20
	        sprite_index = spr_player0_goingdown
	        state = scr_player_crashoutbounce
			plrsnds_play(sfx_player_bc_bouncefall, x, y)
			exit
	    }
	}
    else if (isMildred || character == chars.milton)
    {
		if jumpBuffer > 8 && !grounded
		{
			jumpBuffer = false
			image_index = 0
			if character == chars.milton
			{
				vsp = -14
				movespeed *= xscale
				state = scr_player_hammerwirl
				sprite_index = spr_milton_hammerwirl
				plrsnds_play(sfx.jump, x, y)
				exit
			}
	        image_index = 0
	        FMODevent_oneshot("event:/Sfx/Player/airspin", x, y)
	        vsp = -11
	        state = scr_player_buzzsaw
	        sprite_index = sprites.buzzsawBump
			exit
		}
    }
	
    doTaunt();
    doGrab();
}
