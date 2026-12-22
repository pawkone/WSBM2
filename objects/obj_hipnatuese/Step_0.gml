redAlpha = lerp(redAlpha, 1-min(distance_to_object(obj_player)/600, 1), 0.1)
if sprite_index == spr_hipnatuese_intro
{
	x = lerp(x, obj_player.x + (sign(obj_player.x-x)*-192), 0.035)
	y = lerp(y, obj_player.y - 72, 0.035)
	image_xscale = lerp(image_xscale, 1+sin((image_index / (image_number - 1))*pi)/2, max(image_index/2,0.5))
	image_yscale = image_xscale
	image_speed = 0.125
	if animation_end()
	{
		sprite_index = spr_hipnatuese
		image_speed = 0.35
		hspeed = x - xprevious
		vspeed = y - yprevious
		image_xscale = 1
		image_yscale = 1
		timer = 0
	}
	exit
}

FMODSet3dPos(moveSnd, x, y)

timer--
if timer <= 0
{
	with create_coloraddAfterimage(sprite_index, image_index, x, y, image_xscale, 1, make_colour_hsv(current_time/33 mod 255, 255, 200))
		image_yscale = other.image_yscale
	timer = 5
}

if image_alpha >= 1 && !(obj_player.state == scr_player_enterdoor || obj_player.state == scr_player_walkfront || instance_exists(obj_fadeout) || obj_player.state == -4)
{
	var _dir = point_direction(x,y,obj_player.x,obj_player.y)
	hspeed = lerp(hspeed, lengthdir_x(11.5, _dir), 0.075)
	vspeed = lerp(vspeed, lengthdir_y(11.5, _dir), 0.075)
	//nerfed for noobs hahahaha noobies
    if place_meeting(x, y, obj_player)
        room_goto(timesup_room)
}
else
{
    image_alpha = approach(image_alpha, 1, 0.01)
    hspeed = lerp(hspeed, 0, 0.1)
    vspeed = lerp(vspeed, 0, 0.1)
}