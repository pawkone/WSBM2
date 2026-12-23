image_speed = 0
image_alpha = 1
image_xscale = 0
image_yscale = 0
timer = 0
part = 0
locatorAlpha = 0
redAlpha = 0
baconfivesnd = -1
alarm[0] = 5

if obj_player.character != chars.baconfive
	FMODevent_oneshot("event:/Sfx/General/Level/Hipnatuese/spawn", x, y)

moveSnd = FMODcreate_event("event:/Sfx/General/Level/Hipnatuese/move")
fmod_studio_event_instance_start(moveSnd)
