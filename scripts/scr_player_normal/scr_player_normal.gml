function scr_player_normal()
{
	var _spridle = sprites.idle, _sprmove = sprites.move
	if global.escapeActive
	{
		if sprites.idleEscape >= 0
			_spridle = sprites.idleEscape
		if sprites.moveEscape >= 0
			_sprmove = sprites.moveEscape
	}
	else if global.level == "milkshake"
		_spridle = spr_player_idlemilkshake
	
	if sprite_index != _sprmove && sprite_index == sprites.move
		sprite_index = _sprmove
	if sprite_index != _spridle && sprite_index == sprites.idle
		sprite_index = _spridle
	
    hsp = movespeed * xscale;
    var move = pky_right + pky_left;
	
    if (sprite_index == _sprmove)
    {
        if ((floor(image_index) == 3 || floor(image_index) == 8) && buffers.step <= 0)
        {
            buffers.step = 12;
            plrsnds_play(sfx.step, x, y);
            create_particleStatic(spr_cloudeffect, x, y + 42, 1, 1);
        }
        
        buffers.step--;
    }
	
	if character == chars.skatenic
	{
		if jumpBuffer > 0 && ((((pky_up && global.dirGround) || (pky_superjump && !global.dirGround)) && grounded) && !place_meeting(x, y - 32, obj_solid))
	    {
			jumpBuffer = 0
	        movespeed = 0;
	        image_index = 0;
	        sprite_index = sprites.superjumpprepstart;
	        state = scr_player_superjumpprep;
	        exit;
	    }
	}
    
    if (move != 0)
    {
        if (sprite_index != _sprmove && sprite_index != sprites.land2 && sprite_index != sprites.machslideend && sprite_index != sprites.breakdance)
        {
            image_index = 0;
            sprite_index = _sprmove;
        }
        
        if (sprite_index != sprites.breakdance)
            image_speed = movespeed / 17;
        
        xscale = move;
        
        if (!place_meeting(x + xscale, y, obj_solid))
        {
			if movespeed > 7
				movespeed = approach(movespeed, 7, 0.25)
			if movespeed == 7
				movespeed = 5
			if movespeed <= 7
				movespeed += 0.5
        }
        else
        {
            movespeed = approach(movespeed, 0, 0.65);
            
            if (sprite_index != sprites.breakdance)
                image_speed = 0.1;
        }
        
        if (animation_end() && sprite_index == sprites.land2)
        {
            image_index = 0;
            sprite_index = _sprmove;
        }
        
        if (animation_end() && sprite_index == sprites.machslideend)
        {
            image_index = 0;
            sprite_index = _sprmove;
        }
    }
    else
    {
	    if (sprite_index != _spridle && sprite_index != sprites.idleanim1 && sprite_index != sprites.idleanim2 && sprite_index != sprites.idleanim3 && sprite_index != sprites.idleanim4 && sprite_index != sprites.idleanim5 && sprite_index != sprites.land && sprite_index != sprites.machslideend && sprite_index != sprites.breakdance)
	    {
	        image_speed = movespeed / 15;
            
	        if (movespeed == 0)
	        {
	            image_index = 0;
	            sprite_index = _spridle;
	            image_speed = 0.35;
	            buffers.idle = 150;
	        }
	    }
		else
			image_speed = 0.35;
        
	    movespeed = approach(movespeed, 0, 0.65);
        
	    if (sprite_index == _spridle)
	        buffers.idle--;
        
	    if (buffers.idle <= 0 && sprite_index != sprites.breakdance)
	    {
	        buffers.idle = 150;
			var _ava = []
			for (var i = 0; i < 5; i++)
			{
				var _sp = struct_get(sprites, $"idleanim{i}")
				if _sp >= 0
					array_push(_ava, _sp)
			}
			if array_length(_ava) > 0
			{
		        image_index = 0;
		        sprite_index = _ava[irandom(array_length(_ava)-1)]
		        image_speed = 0.35;
		        if (irandom(100) <= 50)
		            plrsnds_play(sfx.voice_ok,x,y);
			}
	    }
        
	    if (animation_end() && (sprite_index == sprites.land || sprite_index == sprites.machslideend || sprite_index == sprites.idleanim1 || sprite_index == sprites.idleanim2 || sprite_index == sprites.idleanim3 || sprite_index == sprites.idleanim4 || sprite_index == sprites.idleanim5))
	    {
	        image_index = 0;
	        sprite_index = _spridle;
	    }
    }
    
    if (pky_taunt)
    {
        buffers.breakdanceheld++;
    }
    else
    {
        buffers.breakdanceheld = 0;
        buffers.notes = 10;
        breakdancespeed = 0.25;
        
        if (sprite_index == sprites.breakdance)
            sprite_index = _spridle;
    }
    
    if (buffers.breakdanceheld > 10)
    {
        breakdancespeed = approach(breakdancespeed, 0.5, 0.005);
        
        if (sprite_index != sprites.breakdance)
            sprite_index = sprites.breakdance;
        
        image_speed = breakdancespeed;
    }
    
    if (breakdancespeed >= 0.5)
    {
        if (breakdanceID == -4)
        {
			image_index = 0
            with (instance_create(x, y, obj_beatbox))
            {
                other.breakdanceID = id;
                target = other.id;
            }
        }
        
        if (!instance_exists(breakdanceID))
            breakdanceID = -4;
        
        if (buffers.notes <= 0)
        {
            buffers.notes = 10;
            instance_create(x + irandom_range(-70, 70), y + irandom_range(-70, 70), obj_notes);
        }
    }
    
    buffers.notes = approach(buffers.notes, 0, 1);
    
    if (!coyote_time)
    {
        freefalling = 0;
		if sprite_index != sprites.breakdance
		{
	        image_index = 0;
	        sprite_index = sprites.fall;
		}
        state = scr_player_jump;
    }
    
    if (jumpBuffer && coyote_time)
    {
        jumpBuffer = false;
        create_particleStatic(spr_jumpeffect, x, y, 1, 1);
		if sprite_index != sprites.breakdance
		{
	        image_index = 0;
	        sprite_index = sprites.jump;
		}
        state = scr_player_jump;
        vsp = -12;
        jumpstop = false;
        plrsnds_play(sfx.jump, x, y);
    }
    
    if (pky_down && grounded)
    {
        image_speed = 0.35;
        image_index = 0;
        sprite_index = sprites.crouchstart;
        state = scr_player_crouch;
    }
    
    if (pky_run && !place_meeting(x + xscale, y, obj_solid))
    {
		create_particleStatic(spr_grabcloud, x, y, xscale, 1);
        if (movespeed < 6)
            movespeed = 6;
        sprite_index = sprites.mach1;
        image_index = 0;
        state = scr_player_mach2;
    }
    
    doTaunt();
    doGrab();
}
