if place_meeting(x, y, obj_player)
{
	FMODsetPauseAll(true)
	audio_pause_all()
	instance_deactivate_all(true)
	collected = true
	alarm[0] = 120
}
image_index = totem
