scr_collision();
sprite_index = grounded ? spr_butterGround : spr_butterAir;

if (grounded)
{
    slippery = true;
    hsp = approach(hsp, 0, 0.5);
}

with instance_place(x,y,obj_player)
{
	if character == chars.baconfive
	{
		scr_soundeffect(sfx_baconfiveouch)
		with obj_screensizer
			ouch = 1
		shake_camera(48)
		instance_destroy(other, false)
	}
	else
	{
	    instance_destroy(other)
	    if !is_transfo_all()
	    {
			grounded = false
	        state = scr_player_slip;
	        movespeed = 12;
	        vsp = -15;
	        sprite_index = sprites.slipsyrup;
	        image_index = 0;
	        FMODevent_oneshot("event:/Sfx/Player/slip", x, y);
	    }
	}
}