function scr_player_taunt()
{
    hsp = 0;
    vsp = 0;
    if (sprite_index == sprites.taunt)
    {
        image_speed = 0;
        tauntTimer--;
        if global.modded_spammabletaunt && pky_taunt2 && !(canSupertaunt && pky_up2)
		{
			tauntTimer = 15;
			image_index = irandom_range(0, image_number);
			instance_destroy(obj_taunteffect)
			instance_create(x, y, obj_taunteffect);
			if global.modded_phototaunt && sfx.taunt == "event:/Sfx/Player/taunt"
				plrsnds_play(sfx_tauntold, x, y)
			else
				plrsnds_play(sfx.taunt, x, y);
		}
		else if (tauntTimer <= 0)
        {
            state = tauntVars.state;
            sprite_index = tauntVars.sprite_index;
            image_index = tauntVars.image_index;
            vsp = tauntVars.vsp;
            hsp = tauntVars.hsp;
            movespeed = tauntVars.movespeed;
            image_speed = tauntVars.image_speed;
			exit
        }
		else if canSupertaunt && pky_up2
		{
	        image_speed = 0.35;
	        sprite_index = choose(spr_player_supertaunt1, spr_player_supertaunt2, spr_player_supertaunt3);
	        image_index = 0;
	        FMODevent_oneshot("event:/Sfx/Player/supertaunt", x, y);
	        supertaunt = 0;
	        canSupertaunt = false;
            
	        with (obj_baddie)
	        {
	            if (in_camera())
	            {
	                supertauntKill = true;
	                instance_destroy();
	            }
	        }
		}
    }
    else
    {
        image_speed = 0.35;
        if (animation_end())
        {
            state = tauntVars.state;
            sprite_index = tauntVars.sprite_index;
            image_index = tauntVars.image_index;
            vsp = tauntVars.vsp;
            hsp = tauntVars.hsp;
            movespeed = tauntVars.movespeed;
            image_speed = tauntVars.image_speed;
        }
    }
}
