if !instance_exists(target)
{
	instance_destroy()
	exit
}

scr_collision()

if room != hotel_soundtest
{
	if notset
	{
		notset = 0
		if target.sprite_index == spr_preoutman_breakdance
		{
			muisFmod = false
			mu = audio_play_sound(sndmu_player_pom_breakdance,10,true)
		}
		else
		{
			muisFmod = true
			mu = FMODcreate_event("event:/Music/breakdance");
			fmod_studio_event_instance_start(mu);
			fmod_studio_system_set_parameter_by_name("musicfade", 1, false);
		}
		fmod_studio_system_set_parameter_by_name("musicfade", 1, false)
	}
	if muisFmod
		FMODSet3dPos(mu, x, y)
	else
		audio_sound_gain(mu, 0.15+clamp(1.2-(point_distance(x,y,obj_handlerCamera.camera.x,obj_handlerCamera.camera.y)/960), 0, 1), 0)
}

if ((target.object_index == obj_onlinePlayer && !target.breakdance) || (target.object_index == obj_player && target.sprite_index != target.sprites.breakdance))
{
    create_particleStatic(spr_genericpoofeffect, x, y, 1, -10)
    instance_destroy()
	if !notset
		fmod_studio_system_set_parameter_by_name("musicfade", 0, false)
    exit
}
