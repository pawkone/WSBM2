with obj_handlerMusic
{
	if (musicInst != -4)
	{
	    fmod_studio_event_instance_stop(musicInst, FMOD_STUDIO_STOP_MODE.IMMEDIATE);
	    fmod_studio_event_instance_release(musicInst);
	}
	if (secretInst != -4)
	{
	    fmod_studio_event_instance_stop(secretInst, FMOD_STUDIO_STOP_MODE.IMMEDIATE);
	    fmod_studio_event_instance_release(secretInst);
	}
	musicInst = -4;
	secretInst = -4;
	music = 
	{
	    regular: "",
	    secret: ""
	};
	isSecret = false;
}
obj_handlerPause.buffer = 1000
global.collect = 0
global.combo.timer = 1000
global.escapeActive = 0
global.key = true

if global.prophuntmode.waitphase
{
	if global.prophuntmode.select == -4
	{
		with obj_player
		{
			if state != scr_player_beakerintro
			{
				state = -4
				if sprite_index != sprites.gateslam
				{
					image_index = 0
					image_speed = 0.3
					sprite_index = sprites.gateslam
				}
				if animation_end()
					image_speed = -0.6
				if image_index < 1 && image_speed < 0
					image_speed = 0.3
			}
		}
	}
	if global.musicAsset != mu_prophunt_waiting
		scr_music(mu_prophunt_waiting,true)
}
else
{
	if global.prophuntmode.select == -4
	{
		audio_sound_pitch(mu_bacontwistlap1, 1)
		with obj_player
		{
			if state == -4
				state = scr_player_normal
		}
	}
	else
	{
		if instance_exists(obj_player)
		{
			var hunterpitching = 1
			with obj_onlinePlayer
			{
				if hunter && room == currentRoom
				{
					var _new = 1 + clamp(((960-distance_to_object(obj_player))/960), 0, 1)/2
					if hunterpitching < _new
						hunterpitching = _new
				}
			}
			audio_sound_pitch(mu_bacontwistlap1, hunterpitching)
			with obj_onlinePlayer
			{
				if distance_to_object(obj_player) < 25 && hunter && room == currentRoom
				{
					var _name = name
					obj_player.image_alpha = 1
					global.prophuntmode.select = -4
					with obj_onlineHandler
					{
						lastestMessageNum = wrap(lastestMessageNum+1, 123, 233)
						lastestMessage = string_dict("online_prophunt_caught") + _name
					}
					break
				}
			}
		}
	}
	if global.musicAsset != mu_bacontwistlap1
		scr_music(mu_bacontwistlap1,true)
}


if instance_exists(obj_player)
{
	if global.prophuntmode.select >= 0
	{
		instance_destroy(obj_stupidcabbit, false)
		sprite_index = obj_player.movespeed > 1 ? global.prophuntmode.sprites[global.prophuntmode.select][1] : global.prophuntmode.sprites[global.prophuntmode.select][0]
		image_speed = 0.35
	}
}