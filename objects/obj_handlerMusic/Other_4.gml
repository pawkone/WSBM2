var _rmn = room_get_name(room)
isSecretStart = string_count("secret", _rmn) != 0 || room == hotel_soundtest || room = hotel_soundtestentrance;

var _char = instance_exists(obj_player) ? obj_player.character : -4
var _arr = [
	[mu_hub_extra, -4, room == hotel_extra],
	[mu_hub_dev, -4, room == hotel_2763],
	
	[mu_crashoutcity, mu_crashoutcitySecret, string_starts_with(_rmn, "crashoutcity")],
	[mu_dreambottom, mu_dreambottomSecret, string_starts_with(_rmn, "dreambottom")],
	[mu_twistedbackyard, mu_twistedbackyardSecret, string_starts_with(_rmn, "twistedbackyard")],
	
	[mu_frontyard, -4, string_starts_with(_rmn, "frontyard")],
	
	[mu_yardMilton, mu_yardMiltonSecret, _char == chars.milton && string_starts_with(_rmn, "yard")],
	[mu_yardSkatenic, -4, _char == chars.skatenic && string_starts_with(_rmn, "yard")],
	[mu_crashoutcity, mu_crashoutcitySecret, _char == chars.bacon_crash && string_starts_with(_rmn, "yard")],
	[mu_dreambottom, mu_dreambottomSecret, _char == chars.bacon_dream && string_starts_with(_rmn, "yard")],
	[mu_redemyardwork, -4, _char == chars.bacon_redem && string_starts_with(_rmn, "yard")],
	[mu_twistedbackyard, mu_twistedbackyardSecret, _char == chars.bacon_twist && string_starts_with(_rmn, "yard")],
	[mu_yardBaconFive, -4, _char == chars.baconfive && string_starts_with(_rmn, "yard")],
	[mu_yard, mu_yardSecret, string_starts_with(_rmn, "yard")],
	
	[[mu_shellcityA, mu_shellcityB], mu_shellcitySecret, string_starts_with(_rmn, "shell")],
	
	[mu_bossbacon, -4, room == boss_bacon]
]

var _noplay = !global.escapeActive || global.prophuntmode.active
if _noplay
{
	for (var i = 0; i < array_length(_arr); i++)
	{
		var _q = _arr[i]
		if _q[2]
		{
			var _s = isSecretStart ? _q[1] : _q[0]
			var _s2 = isSecretStart ? _q[0] : _q[1]
			if is_array(_s) ? !array_contains(_s, global.musicAsset) : (global.musicAsset != _s)
			{
				var _sp = is_array(_s2) ? array_contains(_s2, global.musicAsset) : (global.musicAsset == _s2)
				stop_music(false)
				scr_music(is_array(_s) ? _s[0] : _s, false, _sp)
			}
			break
		}
	}
}
if (ds_map_exists(musicDetails, room))
{
    var _map = ds_map_find_value(musicDetails, room)
    if (music.regular != _map.music && _noplay)
    {
		scr_music(-4, true)
        if (musicInst != -4)
        {
            fmod_studio_event_instance_stop(musicInst, FMOD_STUDIO_STOP_MODE.ALLOWFADEOUT);
            fmod_studio_event_instance_release(musicInst);
            musicInst = -4;
        }
        
        if (_map.music != -4)
        {
            music.regular = _map.music;
            musicInst = FMODcreate_event(_map.music);
            fmod_studio_event_instance_start(musicInst);
        }
    }
    
    if (music.secret != _map.secret)
    {
        if (secretInst != -4)
        {
            fmod_studio_event_instance_stop(secretInst, FMOD_STUDIO_STOP_MODE.ALLOWFADEOUT);
            fmod_studio_event_instance_release(secretInst);
            secretInst = -4;
        }
        
        if (_map.secret != -4)
        {
            music.secret = _map.secret;
            secretInst = FMODcreate_event(_map.secret);
            fmod_studio_event_instance_start(secretInst);
        }
    }
    
    func = _map.func;
}

fmod_studio_event_instance_set_paused(escapeInst, isSecret);

if (musicInst != -4)
    fmod_studio_event_instance_set_paused(musicInst, isSecret || FMODevent_isplaying(escapeInst));

if (secretInst != -4)
    fmod_studio_event_instance_set_paused(secretInst, !isSecret);
