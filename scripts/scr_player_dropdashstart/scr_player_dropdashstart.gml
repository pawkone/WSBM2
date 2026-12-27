function scr_player_dropdashstart()
{
	buffers.afterimageBlur--
    if (buffers.afterimageBlur <= 0)
    {
        buffers.afterimageBlur = 3;
		var q = create_afterimage(sprite_index, image_index, x, y, xscale, 0.75);
		q.image_blend = c_white;
		q.type = afterimagetype.redemPound;
    }
	
	hsp = movespeed
	
	static dir = xscale
	xscale = 1
	
	var move = pky_right + pky_left
    movespeed = approach(movespeed, move * 15, move != 0 ? 1 : 0.1)
    if move != 0
		dir = move
	
	if place_meeting(x+sign(movespeed),y,obj_solid)
	{
		create_particleStatic(spr_hurteffect, x, y, 1)
		plrsnds_play(sfx_player_br_airbump,x,y)
		movespeed *= -1
	}
	
    if grounded
    {
		xscale = dir
		flash = true
		create_particleStatic(spr_dashcloud1, x, y, xscale)
		create_particleStatic(spr_landeffect, x, y, 1)
		if pky_run
		{
			create_particleStatic(spr_superdashcloud, x, y, xscale)
			movespeed = 15
			state = scr_player_mach3
			sprite_index = sprites.rollgetup
			image_index = 0
		}
		else
		{
			state = scr_player_normal
			sprite_index = move != 0 ? sprites.land2 : sprites.land
			image_index = 0
		}
		exit
    }
    if slapBuffer > 0
	{
        slapBuffer = false
		jumpstop = true
        xscale = dir
		vsp = 0
		verticalMovespeed = 0
		state = scr_player_superjump
		flash = true
        movespeed = 15
        sprite_index = sprites.superjumpcancelstart
        image_index = 0
        FMODevent_oneshot("event:/Sfx/Player/superjumpcancel", x, y)
		create_particleStatic(spr_jumpeffect, x, y, -1, xscale)
        exit
	}
    if pky_down && vsp < 16
	{
		if vsp < 0
			vsp++
        vsp += 1.5
	}
	image_speed = lerp(image_speed, (0.2 + max(abs(hsp), abs(vsp))/48) * ((sign(hsp) != 0) ? sign(hsp) : dir), 0.35)
}