if !instance_exists(obj_handlerSecret)
{
	if global.musicAsset == mu_dreambottom || global.musicAsset == mu_dreambottomShop
	{
		if room == dreambottom_shop1 || room == dreambottom_shop2 || room == dreambottom_shop3 || room == dreambottom_shop4 || room == dreambottom_shop5
		{
			if global.musicAsset == mu_dreambottom
				scr_music(mu_dreambottomShop, true, true)
		}
		else if global.musicAsset == mu_dreambottomShop
			scr_music(mu_dreambottom, true, true)
	}
	if global.musicAsset == mu_shellcityA || global.musicAsset == mu_shellcityB
	{
		if is_transfo_all(obj_player.state)
		{
			if global.musicAsset == mu_shellcityA
				scr_music(mu_shellcityB, true, true)
		}
		else if global.musicAsset == mu_shellcityB
			scr_music(mu_shellcityA, true, true)
		if !global.escapeActive && !global.prophuntmode.active
		{
			var _pitch = 1
			if room == shell_5 || room == shell_6 || room == shell_7 || room == shell_10
				_pitch = 0.97
			if room == shell_11 || room == shell_12 || room == shell_13
				_pitch = 1.03
		
			pitchLrp = lerp(pitchLrp, _pitch, 0.05)
			if audio_exists(global.music)
				audio_sound_pitch(global.music, pitchLrp)
			if audio_exists(global.musicOld)
				audio_sound_pitch(global.musicOld, pitchLrp)
		}
	}
}