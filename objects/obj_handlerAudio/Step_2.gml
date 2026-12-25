fmod_studio_system_set_parameter_by_name("SfxVolume", global.SfxVolume, true)
if instance_exists(obj_monolith) && !(!instance_exists(obj_handlerPause) || obj_handlerPause.active)
	fmod_studio_system_set_parameter_by_name("MusicVolume", global.MusicVolume - obj_handlerMusic.pillar, true)
else
	fmod_studio_system_set_parameter_by_name("MusicVolume", global.MusicVolume, true)
fmod_studio_system_set_parameter_by_name("MasterVolume", global.MasterVolume, true)
unfoxusvol = approach(unfoxusvol, !window_has_focus() && global.unfocus_mute, 0.05)
fmod_studio_system_set_parameter_by_name("unfocusMute", unfoxusvol, true)

audio_master_gain((1-(unfoxusvol*unfoxusvol)) * ((global.MasterVolume+global.MasterVolume+sin(global.MasterVolume*pi/2))/3) * 0.9)
audio_group_set_gain(ag_sound, ((global.SfxVolume+global.SfxVolume+sin(global.SfxVolume*pi/2))/3) * 1.05, 0)
audio_group_set_gain(ag_music, ((global.MusicVolume+global.MusicVolume+sin(global.MusicVolume*pi/2))/3), 0)

fadee = approach(fadee, 1-fmod_studio_system_get_parameter_by_name("musicfade").final_value, 1/60)

global.musicFade = approach(global.musicFade, 1, 1/90)
if audio_is_playing(global.music)
	audio_sound_gain(global.music, fadee * 1.5 * global.musicMult * global.musicFade, 0)
if audio_is_playing(global.musicOld)
{
	audio_sound_gain(global.musicOld, fadee * 1.5 * global.musicMultOld * (1-global.musicFade), 0)
	if global.musicFade >= 1
		audio_stop_sound(global.musicOld)
}

if instance_exists(obj_player)
	fmod_studio_system_set_parameter_by_name("character", real(obj_player.character == chars.milton), true)
