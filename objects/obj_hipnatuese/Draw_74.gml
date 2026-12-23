if redAlpha <= 0
	exit
if !(obj_player.character == chars.baconfive)
{
	draw_set_alpha(1)
	gpu_set_blendmode_ext(bm_dest_colour, bm_zero)
	draw_set_colour(merge_colour(c_white, make_colour_hsv(current_time/33 mod 255, 255, 255), redAlpha*0.8))
	draw_rectangle(0,0,960,540,0)
	gpu_set_blendmode(bm_normal)
	draw_set_colour(c_white)
}