if obj_player.character == chars.baconfive
{
	event_user(0)
	exit
}

timer--
if timer <= 0
{
	with create_coloraddAfterimage(sprite_index, image_index, x, y, image_xscale, 1, make_colour_hsv(current_time/33 mod 255, 255, 200))
		image_yscale = other.image_yscale
	timer = 5
}

var _sin = ((sin(current_time/200)/1.5)+1.33)*1.33
gpu_set_blendmode(bm_add)
for (var i = 0; i < 24; i++)
    draw_sprite_ext(sprite_index, image_index, x + random_range(-_sin,_sin) + sin((current_time * 0.005) + (1.33 * i)) * _sin * i, y + random_range(-_sin,_sin) + cos((current_time * 0.005) + (1.1 * i)) * _sin * i, image_xscale, image_yscale, image_angle, make_colour_hsv(current_time/33 mod 255, 255, 200), image_alpha * abs(sin((current_time * 0.005) + (5 * i))) * _sin * 0.15)
gpu_set_blendmode(bm_normal)
draw_sprite_ext(sprite_index, image_index, x + random_range(-_sin,_sin), y + random_range(-_sin,_sin), image_xscale, image_yscale, image_angle, image_blend, image_alpha)