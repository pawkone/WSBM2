if cutscene
{
    visible = true
    if animation_end()
        instance_destroy()
    if obj_player.state == -4
    {
		with (obj_player)
		{
	        xscaleMulti = 0
	        yscaleMulti = 0
            x = other.xstart
            y = other.ystart
        }
        if floor(image_index) == 7
        {
			if global.escapeLap >= 2
			{
				if obj_player.character == chars.baconfive
					scr_transfotip("[shake]why       why  why          why     why  why        why       why  why       why#    why  why       why          why    why       why  why         why    why      why#why          why     why  why       why        why  why     why         why     why#       why   why         why    why      why  why       why          why    why      why#why  why        why      why         why   why       why    why         why    why")
				else
					scr_transfotip(string_dict("tip_lap3"))
				global.escapeLap = 3
				global.escapeTimer = 0
				ds_list_clear(global.lap3checkpoint.saveroom)
				ds_list_copy(global.lap3checkpoint.saveroom, global.saveroom)
				ds_list_clear(global.lap3checkpoint.escaperoom)
				ds_list_copy(global.lap3checkpoint.escaperoom, global.escaperoom)
				global.lap3checkpoint.collect = global.collect
				global.lap3checkpoint.combo_amt = global.combo.amt
				global.lap3checkpoint.combo_dropped = global.combo.dropped
				global.lap3checkpoint.secret = global.secretCount
				global.lap3checkpoint.roomsaved = room
				global.lap3checkpoint.doorsaved = obj_player.door
				global.lap3checkpoint.toppins = global.toppins
			}
			else
			{
				FMODevent_oneshot("event:/Sfx/General/lap")
				instance_create(x, y, obj_lap2visual)
				global.escapeLap = 2
			}
            with obj_player
            {
                jumpstop = true
                vsp = 5
                sprite_index = sprites.fall
                state = scr_player_jump
                xscaleMulti = 1
                yscaleMulti = 1
            }
        }
    }
}
