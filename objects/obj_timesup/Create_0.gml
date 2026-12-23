with obj_handlerMusic
	stop_music(true, true)
x = 960 / 2;
y = -200;
snd = -1
with obj_handlerCamera
	cameraShakeArray = []
if obj_player.character != chars.baconfive
{
	snd = FMODcreate_event("event:/Music/General/timesup");
	fmod_studio_event_instance_start(snd)
}
alarm[0] = 174;
alarm[1] = 360;
vsp = 0;
falling = false;
depth = 15;

global.escapeActive = 0
global.escapeTimer = 0
instance_destroy(obj_transfotip)
instance_destroy(obj_goodmourning)
instance_destroy(obj_lap2visual)
instance_destroy(obj_comboTitle)
instance_destroy(obj_hipnatuese)
instance_destroy(obj_hipnatueseDead)
instance_destroy(obj_whiteflash)

with (obj_player)
{
	state = -4
	xscale = 1
	x = 960 / 2;
	y = 540 / 2;
	sprite_index = sprites.gateslam;
	image_index = 0;
	image_speed = 0.35;
	visible = true
	hitstun.is = false
	xscaleMulti = 1
	yscaleMulti = 1
	squashY = 1
	squashX = 1
    hsp = 0;
    vsp = 0;
}
