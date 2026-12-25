audio_stop_all()
scr_music(-4, false)
FMODstopAll()

event = mu_baconfivelap1
state = 0

if is_string(event)
{
	inst = FMODcreate_event(event)
	fmod_studio_event_instance_start(inst)
}
else
	inst = audio_play_sound(event, 10, true)
pause = 1
time = 0

if is_string(event)
	fmod_studio_event_instance_set_parameter_by_name(inst, "state", state)

captions = {}
captions.str = []
captions.timing = []
captions.toggle = 1
captions.vsp = 0
captions.y2 = 0
captions.yy = 0
captions.old = -1