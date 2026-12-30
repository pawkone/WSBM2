draw_set_halign(0)
draw_set_valign(0)
draw_set_font(global.creditsfont)
draw_set_alpha(image_alpha)
var _l = array_length(files)-1
for (var i = 0; i <= _l; i++)
{
	if filesel[i]
		draw_set_colour(sel == i ? c_yellow : c_orange)
	else
		draw_set_colour(sel == i ? c_white : c_grey)
	draw_text(x, y - 8 + (26 * i), files[i])
}
draw_set_colour(sel == i ? c_white : c_grey)
draw_text(x, y - 8 + (26 * i+2), string_dict("option_apply"))
draw_set_colour(c_white)
draw_set_alpha(1)

draw_set_font(font_dialog)
if sel <= _l
{
	var _desc = "No description provided\nIf you see this message then you have\nsome weird saved stuff in the OM2 (or Miltu legacy) folder"
	if files[sel] == "input.json"
		_desc = "This is an inputs file, this contains your desired inputs from OM2 (or Miltu legacy)"
	else if string_starts_with(files[sel], "settings")
		_desc = "This is a settings file, the global settings that you have in OM2 (or Miltu legacy)\nlike audio, video, modded options, etc."
	else if string_starts_with(files[sel], "sandbox")
		_desc = "This is a sandbox save, it contains normal miltu save data and the\nautomatic mode in OM2 (or Miltu legacy) is sandbox."
	else if string_starts_with(files[sel], "default")
		_desc = "This is a reduntant save, it is generated when you load the game\nwithout a save (aka the debug console, and something like the room command for example).\nDo not transfer unless needed for some reason."
	draw_set_valign(2)
	draw_rectangle_colour(28,540-36-string_height(_desc),32+string_width(_desc)+4,540-28,0,0,0,0,false)
	draw_text(32, 540-32, _desc)
	draw_set_valign(0)
}