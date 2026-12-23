if !global.escapeActive
{
	event_user(0)
	if !panicStart
	{
	    panicStart = true
	    if global.musicAsset == mu_defaultlap3
			stop_music(true, true)
	    if FMODevent_isplaying(escapeInst)
	        fmod_studio_event_instance_stop(escapeInst, FMOD_STUDIO_STOP_MODE.IMMEDIATE)
	}
}
else
{
	if panicStart
	{
	    panicStart = false
		stop_music(true, true)
	    if !FMODevent_isplaying(escapeInst)
	        fmod_studio_event_instance_start(escapeInst)
	}
	
	if global.escapeLap == 3
    {
		if FMODevent_isplaying(escapeInst)
		{
			stop_music(true, true)
			fmod_studio_event_instance_stop(escapeInst, FMOD_STUDIO_STOP_MODE.IMMEDIATE);
		}
		var _arr =
		[
			[chars.baconfive, mu_baconfivelap3],
		]
		var _not = true
		if instance_exists(obj_player)
		{
			for (var i = 0; i < array_length(_arr); i++)
			{
				if obj_player.character == _arr[i][0]
				{
					_not = false
				    if global.musicAsset != _arr[i][1]
						scr_music(_arr[i][1], false)
				}
			}
		}
		if _not
		{
	        if global.musicAsset != mu_defaultlap3
				scr_music(mu_defaultlap3, true)
		}
    }
	else
	{
	    if global.musicAsset == mu_defaultlap3
			stop_music(true, true)
	    if (global.escapeLap == 2)
	    {
			var _arr = [
				[chars.milton, mu_miltonlap2],
				
				[chars.bacon_crash, mu_baconcrashlap2],
				[chars.bacon_dream, mu_bacondreamlap2],
				[chars.bacon_redem, mu_baconredemlap2],
				[chars.bacon_twist, mu_bacontwistlap2],
				
				[chars.skatenic, mu_skateniclap2],
				[chars.baconfive, mu_baconfivelap2],
			]
			var _not = true
			if instance_exists(obj_player)
			{
				for (var i = 0; i < array_length(_arr); i++)
				{
					if obj_player.character == _arr[i][0]
					{
						_not = false
						if FMODevent_isplaying(escapeInst)
						{
							stop_music(true, true)
							fmod_studio_event_instance_stop(escapeInst, FMOD_STUDIO_STOP_MODE.IMMEDIATE)
						}
				        if global.musicAsset != _arr[i][1]
							scr_music(_arr[i][1], false)
					}
				}
			}
			if _not
			{
				fmod_studio_event_instance_set_parameter_by_name(escapeInst, "state", 2);
				fmod_studio_event_instance_set_callback(escapeInst, FMOD_STUDIO_EVENT_CALLBACK.TIMELINE_BEAT);
			}
		}
		else
		{
			var _arr = [
				[chars.bacon_crash, mu_baconcrashlap1],
				[chars.bacon_dream, mu_bacondreamlap1],
				[chars.bacon_redem, mu_baconredemlap1],
				[chars.bacon_twist, mu_bacontwistlap1],
				
				[chars.skatenic, mu_skateniclap1],
				[chars.baconfive, mu_baconfivelap1],
			]
			if instance_exists(obj_player)
			{
				for (var i = 0; i < array_length(_arr); i++)
				{
					if obj_player.character == _arr[i][0]
					{
						if FMODevent_isplaying(escapeInst)
						{
							stop_music(true, true)
							fmod_studio_event_instance_stop(escapeInst, FMOD_STUDIO_STOP_MODE.IMMEDIATE)
						}
				        if global.musicAsset != _arr[i][1]
							scr_music(_arr[i][1], false)
					}
				}
			}
			fmod_studio_event_instance_set_parameter_by_name(escapeInst, "state", 0);
		}
	}
}

if instance_exists(obj_monolith)
{
    if !FMODevent_isplaying(monolith) && !FMODevent_isstarting(monolith)
        fmod_studio_event_instance_start(monolith)
    fmod_studio_event_instance_set_paused(monolith, false)
    var _cam = 0
    with (obj_monolith) _cam = in_camera()
    pillar = approach(pillar, _cam, 1/60)
}
else
{
    if FMODevent_isplaying(monolith)
        fmod_studio_event_instance_stop(monolith, FMOD_STUDIO_STOP_MODE.ALLOWFADEOUT)
    pillar = 0
}

fmod_studio_event_instance_set_parameter_by_name(monolith, "flitzani", pillar, true)
fmod_studio_system_set_parameter_by_name("singer", voices, true)
if isSecret != isSecretStart
{
    isSecret = isSecretStart
    if isSecret
    {
		if audio_exists(global.music) audio_pause_sound(global.music)
		if audio_exists(global.musicOld) audio_pause_sound(global.musicOld)
        fmod_studio_event_instance_set_timeline_position(secretInst, (fmod_studio_event_instance_get_timeline_position(musicInst) / FMODget_eventLength(music.regular)) * FMODget_eventLength(music.secret));
    }
	else
	{
		if audio_exists(global.music) audio_resume_sound(global.music)
		if audio_exists(global.musicOld) audio_resume_sound(global.musicOld)	
	}
}

if global.level != "tutorial" && global.escapeActive && !isSecret
{
	global.escapeTimer = approach(global.escapeTimer, 0, 1) //fuck you, fuck this, fuck everything
	if global.escapeTimer <= 0 && !instance_exists(obj_hipnatuese)
		instance_create(obj_player.x+obj_player.xscale*-100, obj_player.y, obj_hipnatuese)
}

fmod_studio_event_instance_set_paused(escapeInst, isSecret)
if musicInst >= 0 fmod_studio_event_instance_set_paused(musicInst, isSecret || FMODevent_isplaying(escapeInst) || pauseMusic)
if secretInst >= 0 fmod_studio_event_instance_set_paused(secretInst, !isSecret || pauseMusic)