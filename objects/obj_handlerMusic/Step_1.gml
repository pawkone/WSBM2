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
	    if global.musicAsset != mu_defaultlap3
			scr_music(mu_defaultlap3, true)
    }
	else
	{
	    if (global.escapeLap == 2)
	    {
			var _arr = [
				[chars.milton, mu_miltonlap2],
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
				fmod_studio_event_instance_set_parameter_by_name(escapeInst, "state", 2)
		}
		else
		{
			var _arr = []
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

if instance_exists(obj_monolithpillar)
{
    if !FMODevent_isplaying(monolith) && !FMODevent_isstarting(monolith)
        fmod_studio_event_instance_start(monolith)
    fmod_studio_event_instance_set_paused(monolith, false)
    var _cam = 0
    with (obj_monolithpillar) _cam = in_camera()
    pillar = approach(pillar, _cam, 1/60)
}
else
{
    if FMODevent_isplaying(monolith)
        fmod_studio_event_instance_stop(monolith, FMOD_STUDIO_STOP_MODE.ALLOWFADEOUT)
    pillar = 0
}

fmod_studio_event_instance_set_parameter_by_name(monolith, "flitzani", pillar, true)


if global.level != "tutorial" && global.escapeActive && !isSecretStart
{
	global.escapeTimer = approach(global.escapeTimer, 0, 1) //fuck you, fuck this, fuck everything
	if global.escapeTimer <= 0 && !instance_exists(obj_hipnatuese)
		instance_create(obj_player.x+obj_player.xscale*-100, obj_player.y, obj_hipnatuese)
}

fmod_studio_event_instance_set_paused(escapeInst, isSecretStart)