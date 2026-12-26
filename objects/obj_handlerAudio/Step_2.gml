var _att = global.Fmod3dDefaults
_att.position = {x: camera_get_view_x(view_camera[0]) + (camera_get_view_width(view_camera[0]) / 2), y: camera_get_view_y(view_camera[0]) + (camera_get_view_height(view_camera[0]) / 2), z: 0}
fmod_studio_system_set_listener_attributes(0, _att)


unfoxusvol = global.unfocus_mute ? approach(unfoxusvol, !window_has_focus(), 0.05) : 0
fadee = 1-(fmod_studio_system_get_parameter_by_name("musicfade").final_value * 0.875)

fmod_studio_system_set_parameter_by_name("SfxVolume", global.SfxVolume, true)
fmod_studio_system_set_parameter_by_name("MusicVolume", global.MusicVolume - ((instance_exists(obj_monolithpillar) && !(!instance_exists(obj_handlerPause) || obj_handlerPause.active)) ? obj_handlerMusic.pillar : 0), true)
fmod_studio_system_set_parameter_by_name("MasterVolume", global.MasterVolume, true)
fmod_studio_system_set_parameter_by_name("unfocusMute", unfoxusvol, true)
audio_master_gain((1-unfoxusvol) * power(global.MasterVolume, 1.5) * 0.9)
audio_group_set_gain(ag_sound, power(global.SfxVolume, 1.5) * 1.05, 0)
audio_group_set_gain(ag_music, power(global.MusicVolume, 1.5), 0)

if audio_exists(global.music)
	audio_sound_gain(global.music, fadee * 1.5 * global.musicMult * global.musicFade, 0)
if audio_exists(global.musicOld)
{
	audio_sound_gain(global.musicOld, fadee * 1.5 * global.musicMultOld * (1-global.musicFade), 0)
	if global.musicFade >= 1
	{
		audio_stop_sound(global.musicOld)
		global.musicOld = -4
	}
}
global.musicFade = approach(global.musicFade, 1, 1/90)

if instance_exists(obj_player)
	fmod_studio_system_set_parameter_by_name("character", obj_player.character == chars.milton, true)


fmod_studio_system_update_multiplatform()