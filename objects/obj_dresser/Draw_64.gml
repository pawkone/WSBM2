if alpha > 0
{
	var text = "i hope your father beats you"
	if obj_player.character == chars.milton
		text = "MILTON\nnew cartoon crush unlocked!"
	else if obj_player.character == chars.mildred
		text = "MILDRED\nskatenics male prostitute"
		else if obj_player.character == chars.preoutman
		text = "god\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod\ngod"
	draw_set_colour(c_white)
	draw_set_alpha(alpha)
	draw_set_font(global.creditsfont)
	draw_set_halign(1)
	draw_set_valign(2)
	draw_text(480,500,text)
	draw_set_halign(0)
	draw_set_valign(0)
	draw_set_alpha(1)
}