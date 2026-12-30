var _rmn = room_get_name(room)
isSecretStart = string_count("secret", _rmn) != 0 || room == hotel_soundtest || room = hotel_soundtestentrance;
if !global.escapeActive || isSecretStart
{
	var _arr = [
		[mu_secret, isSecretStart],

		[mu_hub, room == hotel_start, room == hotel_start],

		[mu_tutorial, string_starts_with(_rmn, "tutorial")],
		[mu_yard, string_starts_with(_rmn, "yard")],
		[mu_syrup, string_starts_with(_rmn, "shell")],
		[mu_beach, string_starts_with(_rmn, "beach")],
	]
	for (var i = 0; i < array_length(_arr); i++)
	{
		var _q = _arr[i]
		if _q[1]
		{
			if !audio_is_playing(_q[0])
			{
				var _save = !global.escapeActive && (_q[0] == mu_secret || global.musicAsset == mu_secret)
				stop_music(false)
				scr_music(_q[0], _save, _save)
			}
			break
		}
	}
}
fmod_studio_event_instance_set_paused(escapeInst, isSecretStart)