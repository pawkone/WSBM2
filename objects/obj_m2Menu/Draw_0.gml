if instance_exists(obj_backtohub)
	instance_destroy(obj_backtohub)
with obj_player
{
	state = -4
	hsp = 0
	vsp = 0
	x = -200
	y = -200
}

if instance_exists(obj_option) exit

if light_timer-- < 0
{
	light_final = lerp(light_final, random_range(-0.01,0.01)+0.225, 0.5)
	light_timer = 1
}

mouse_xspd = lerp(mouse_xspd, mky_right + mky_left, 0.2)
mouse_yspd = lerp(mouse_yspd, mky_down - mky_up, 0.2)
mouse_xfake += mouse_xspd*12
mouse_yfake += mouse_yspd*12
mouse_xfake = clamp(mouse_xfake, 0, 960)
mouse_yfake = clamp(mouse_yfake, 0, 540)

if window_mouse_get_delta_x() > 0 || window_mouse_get_delta_y() > 0
	mousemoved = true
	
hand_y = clamp(hand_y, 0, 540)

if state == "files"
{
	for (var i = 0; i < array_length(items); i++)
	{
		var _q = items[i]
		draw_sprite_ext(spr_m2Menu, _q.index, _q.x + _q.xdraw, _q.y + _q.ydraw, 1, 1, _q.type == "drawer" ? (_q.x/4) : 0, c_white, 1)
	}
	draw_sprite(spr_m2Menu, 2, 0, 0)
}
if state == "draw"
{
	draw_sprite(spr_m2Menu, 10, 0, 0)
	draw_sprite_stretched(spr_m2Menu_yeah, 0, 480-270, 0, 540, 540)
}

hand_x_old = hand_x
hand_y_old = hand_y