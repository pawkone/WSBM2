draw_clear(c_black)
draw_sprite(spr_m2Menu, 1, 0, 0)

if state == "select"
{
	draw_clear(#D0FF96)
	draw_sprite_ext(spr_m2Menu_yeah, 0, 480, 270, 1.5, 0.8, 0, c_white, 1)
	draw_sprite(spr_m2Menu, 13, 0, 0)
}