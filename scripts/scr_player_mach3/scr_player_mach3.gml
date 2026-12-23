function scr_player_mach3()
{
    hsp = movespeed * xscale;
	
	if movespeed < 12
		movespeed += 0.6
    
    if (sprite_index == sprites.superjumpcancel)
        image_speed = lerp(image_speed, 0.5, 0.15);
    else
        image_speed = (sprite_index == sprites.crazyrun) ? 0.6 : 0.35;
    
	if (!instance_exists(chargeeffect))
	    chargeeffect = instance_create(x, y, obj_chargeeffect);
    
	if (!instance_exists(speedlineseffect))
	    speedlineseffect = instance_create(x, y, obj_speedlines);
	
    buffers.bigdashcloud--;
    
    if (buffers.bigdashcloud <= 0 && grounded)
    {
        buffers.bigdashcloud = 24;
        create_particleStatic(spr_superdashcloud, x, y, xscale, 1);
    }
    
    buffers.crazyothereffect--;
    
    if (buffers.crazyothereffect <= 0 && sprite_index == sprites.crazyrun)
    {
        buffers.crazyothereffect = 9;
        create_particleStatic(spr_crazyrunothereffect, x, y, xscale, 1).image_speed = 0.5;
    }
    
    var move = pky_right + pky_left, _accel
	if (character == chars.milton)
		_accel = movespeed >= 16 ? 0.075 : 0.0175
	else
		_accel = movespeed >= 16 ? 0.1 : 0.025
    
    if (move == xscale && grounded)
	{
		if movespeed < 20
			slope_momentum(0.1);
        movespeed = approach(movespeed, 20, _accel);
	}
    
    if (animation_end() && sprite_index == sprites.buzzsawCancel)
        image_index = image_number - 2;
    
    if (animation_end() && (sprite_index == spr_player1_grabspinnyland || sprite_index == sprites.mach3jump || sprite_index == sprites.mach3hit || sprite_index == sprites.rollgetup))
    {
        image_index = 0;
        sprite_index = sprites.mach3;
    }
    
    if (movespeed >= 16 && sprite_index != sprites.crazyrun && sprite_index != sprites.buzzsawCancel)
    {
        sprite_index = sprites.crazyrun;
		flash = true;
    }
    
    if (sprite_index == sprites.crazyrun)
    {
        buffers.afterimageBlur--
        if (buffers.afterimageBlur <= 0)
        {
            buffers.afterimageBlur = 3;
            create_blur_effect(sprite_index, image_index, x, y, xscale);
        }
        
        buffers.step--;
        if (buffers.step <= 0)
        {
            buffers.step = 5;
            create_particleStatic(spr_flamecloud, x, y, 1, 1);
        }
    }
    
    if sprite_index == spr_player3_longjump && animation_end()
    {
        image_index = 0;
		image_index = image_number - 1;
    }
	
    if (grounded && (sprite_index == spr_player3_longjump || sprite_index == sprites.superjumpcancel || sprite_index == sprites.buzzsawCancel))
    {
        flash = true;
        image_index = 0;
        sprite_index = sprites.mach3;
    }
    
    if (jumpstop == false && !pky_jump && vsp < grav)
    {
        jumpstop = true;
        vsp /= 20;
    }
    
    if (jumpBuffer && coyote_time && sprite_index != sprites.mach3turn)
    {
        grounded = false;
        jumpBuffer = false;
        create_particleStatic(spr_grabcloud, x, y, xscale, 1);
        image_index = 0;
        sprite_index = sprites.mach3jump;
        vsp = -12;
        jumpstop = false;
        plrsnds_play(sfx.jump, x, y);
    }
    
    buffers.afterimageMach--
    if (buffers.afterimageMach <= 0)
    {
        buffers.afterimageMach = 6;
        create_machEffect(sprite_index, image_index, x, y, xscale);
    }
    
    if (move != xscale && move != 0 && (character == chars.bacon_redem || grounded))
    {
        plrsnds_play(sfx.machturn, x, y);
        movespeed = 12;
        sprite_index = sprites.mach3turn;
        image_index = 0;
        state = scr_player_machturn;
        exit;
    }
    
    if ((((pky_up && global.dirGround) || (pky_superjump && !global.dirGround)) && grounded) && !place_meeting(x, y - 32, obj_solid))
    {
        movespeed = 12;
        image_index = 0;
        sprite_index = sprites.superjumpprepstart;
        state = scr_player_superjumpprep;
        exit;
    }
    
    if (!pky_run && grounded)
    {
        plrsnds_play(sfx.machend, x, y);
        state = scr_player_machslide;
        sprite_index = sprites.machslidestart;
        image_index = 0;
        exit;
    }
    
    if (place_meeting(x + sign(hsp), y, obj_solid) && !place_meeting(x, y + 1, obj_slope) && grounded && !place_meeting(x + sign(hsp), y, obj_metalblock))
    {
		repeat character == chars.baconfive ? 30 : 1
			plrsnds_play(sfx.slam, x, y)
        state = scr_player_hitwall
        shake_camera(character == chars.baconfive ? 100 : 15)
        sprite_index = sprites.mach3hitwall
        image_index = 0
        vsp = character == chars.baconfive ? -22 : -6
        movespeed = vsp
    }
    
    if (((place_meeting(x + sign(hsp), y, obj_solid) && !grounded) || (scr_slope(x, y + 4) && place_meeting(x + sign(hsp), y - 4, obj_solid))) && !place_meeting(x + hsp, y, obj_metalblock))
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
            exit;
        }
    }
    
    if (pky_down)
    {
        image_index = 0;
        sprite_index = sprites.rollstart;
        state = scr_player_tumble;
        create_particleStatic(spr_grabcloud, x, y, xscale, 1);
        exit;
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
		if jumpBuffer > 8 && !grounded && global.modded_machdoublejump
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
    
    doTaunt()
    doGrab()
}
