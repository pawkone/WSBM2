if instance_exists(obj_option) exit

if state == "tv" || state == "select"
	draw_surface(surf,0,0)
else
{
	shader_set(shd_m2Menu)
	shader_set_uniform_i(shd1, shdl)
	shader_set_uniform_f_array(shd2, shda)
	draw_surface(surf,0,0)
	shader_reset()
}


draw_set_font(global.creditsfont);
draw_set_halign(0);
draw_set_valign(0);
if state == "files"
{
	draw_sprite(spr_minilogo, 0, 866+sin(current_time/777)*4, 483+cos(current_time/777)*4)
	
	draw_textEX(25, 525-32-32-32, string_dict("menunew_files_controltip1"))
	draw_textEX(25, 525-32-32, string_dict("menunew_files_controltip2"))
	draw_textEX(25, 525-32, string_dict("menunew_files_controltip3"))
}
else if state == "draw"
{
	draw_textEX(25, 525-32-32-32, string_dict("menunew_draw_controltip1"))
	draw_textEX(25, 525-32-32, string_dict("menunew_draw_controltip2"))
	draw_textEX(25, 525-32, string_dict("menunew_draw_controltip3"))
}
else if state == "tv" || state == "select"
	draw_textEX(25, 525-32, string_dict("menunew_tv_controltip1"))

if state == "files"
	event_user(0)
else if state == "draw"
	event_user(1)
else if state == "tv"
	event_user(2)
else if state == "select"
	event_user(3)
	
if fadestage >= 0 && fadestage < 2
{
	fadestage += 1/16
	if fadestage == 1
	{
		if state == "tv"
			video_close()
		if state == "draw" && surface_exists(drawsurf)
			surface_free(drawsurf)
		state = fadestate
	}
	draw_set_alpha(fadestage > 1 ? 1-(fadestage-1) : fadestage)
	draw_rectangle_colour(0,0,960,540,0,0,0,0,false)
	draw_set_alpha(1)
}
else
	fadestage = -1