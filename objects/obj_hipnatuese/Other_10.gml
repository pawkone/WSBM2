if !variable_instance_exists(id, "baconfivewhy")
{
	fmod_studio_event_instance_stop(moveSnd, FMOD_STUDIO_STOP_MODE.IMMEDIATE)
	fmod_studio_event_instance_release(moveSnd)
	movesnd = -4
	
	baconfivewhy = 1
	
	
	image_index2 = 0
	baconfivesnd = scr_soundeffect(sfx_baconfiveFace, 1, true)

	sizetar = 0
	sizespd = 0
	size2spd = 0
	pulsebuf = 0
	image_xscale2 = image_xscale
	image_yscale2 = image_yscale
	image_xscale3 = image_xscale
	image_yscale3 = image_yscale

	eye1_size = random_range(0.25, 0.66)
	eye2_size = random_range(0.25, 0.66)

	eye1_x = -random_range(10, 40)
	eye2_x = random_range(10, 40)

	eye1_y = -random_range(-20, 20)
	eye2_y = random_range(-20, 20)
}

if irandom(10) == 10
	instance_create_depth(x+random_range(-35,35),y+random(35),depth+1,obj_baconfiveFaceDrop)

image_index2 += 1/240
if image_index2 > 7
	image_index2 = image_index2 mod 7


if irandom(20) == 10
	eye1_size = random_range(0.25, 0.66)
if irandom(20) == 10
	eye2_size = random_range(0.25, 0.66)


if irandom(20) == 10
	eye1_x = -random_range(10, 40)
if irandom(20) == 10
	eye2_x = random_range(10, 40)
if irandom(20) == 10
	eye1_y = -random_range(-20, 20)
if irandom(20) == 10
	eye2_y = random_range(-20, 20)


var _c = clamp((500 - distance_to_object(obj_player)) / 218, 0, 2)

if !audio_exists(baconfivesnd)
	baconfivesnd = scr_soundeffect(sfx_baconfiveFace, 1, true)
audio_sound_pitch(baconfivesnd, lerp(audio_sound_get_pitch(baconfivesnd), random_range(0.7,1.3)+((_c/2)*(_c/2))*2, 0.005))

sizetar = lerp(sizetar, 1.1, 0.033 * (1+_c))
pulsebuf -= _c + 0.5
if pulsebuf < 0
{
	pulsebuf = 45
	sizetar += random_range(0.4,0.6)
	instance_create_depth(x,y,depth+1,obj_baconfiveFacePulse)
	repeat irandom(5) //can be zero
	{
		with instance_create_depth(x+random_range(-35,35),y+random_range(-35,35),depth+1,obj_baconfiveFaceDrop)
		{
			vsp = -random_range(2,8)
			hspeed = choose(-1,1)*random_range(2, 7)
		}
	}
}

size2spd = lerp(size2spd, (image_xscale2 - image_yscale2) * 0.99, 0.3)
image_yscale2 += size2spd
sizespd = lerp(sizespd, (sizetar - image_xscale2) * 0.99, 0.3)
image_xscale2 += sizespd

if irandom(2) == 2
	image_xscale3 = image_xscale2
if irandom(2) == 2
	image_yscale3 = image_yscale2
	
with create_blur_effect(spr_baconfiveFace_base, image_index2, x, y, image_xscale3)
	image_yscale = other.image_yscale3

var _e1 = point_direction(x + eye1_x * image_xscale3, y + eye1_y * image_yscale3, obj_player.x, obj_player.y)
var _e2 = point_direction(x + eye2_x * image_xscale3, y + eye2_y * image_yscale3, obj_player.x, obj_player.y)
_e1 = floor((90 - _e1 + 360) mod 360 / 45)
_e2 = floor((90 - _e2 + 360) mod 360 / 45)
draw_sprite_ext(spr_baconfiveFace_base, image_index2+random_range(-0.01,0.01), x+random_range(-1,1), y+random_range(-1,1), image_xscale3+random_range(-0.001,0.001), image_yscale3+random_range(-0.001,0.001), random_range(-1,1), c_white, 1)
draw_sprite_ext(spr_baconfiveFace_eye, _e1, x+random_range(-1,1) + eye1_x * image_xscale3, y+random_range(-1,1) + eye1_y * image_yscale3, eye1_size+random_range(-0.001,0.001), eye1_size+random_range(-0.001,0.001), random_range(-1,1), c_white, 1)
draw_sprite_ext(spr_baconfiveFace_eye, _e2, x+random_range(-1,1) + eye2_x * image_yscale3, y+random_range(-1,1) + eye2_y * image_xscale3, eye1_size+random_range(-0.001,0.001), eye1_size+random_range(-0.001,0.001), random_range(-1,1), c_white, 1)