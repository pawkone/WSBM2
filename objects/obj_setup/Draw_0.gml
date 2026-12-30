var _t = current_time/30

bgpickseltrans = approach(bgpickseltrans, 0, 1/60)
if bgpickseltrans > 0
{
	var _bgp = bgpick[bgpickselold]
	var _bgpl = array_length(_bgp)
	for (var i = 0; i < _bgpl; i++)
		draw_sprite_tiled(_bgp[i],0,_t*(0.8+i/2),0)
}

var _bgp = bgpick[bgpicksel]
var _bgpl = array_length(_bgp)
for (var i = 0; i < _bgpl; i++)
	draw_sprite_tiled_ext(_bgp[i],0,_t*(0.8+i/2),0,1,1,c_white,1-bgpickseltrans)

draw_set_alpha(1)
draw_rectangle_colour(0,0,960,65,0,0,0,0,0)
draw_rectangle_colour(0,540-49,960,540,0,0,0,0,0)
for (var i = -1; i < 2; i++)
{
	var _x = _t/16
	if _x > 540
		_x = _x mod 540
	draw_sprite(bg_setup,0,_x+(-540*i),-540+64)
	draw_sprite(bg_setup,0,_x+(-540*i),540-48)
}

draw_set_alpha(black)
draw_rectangle_colour(0,0,960,540,0,0,0,0,false)
draw_set_alpha((1-black)*2)

draw_set_halign(0)
draw_set_valign(0)
draw_set_font(global.font_hudNGAB2_credits)
draw_text(16,16,"Welcome to M2")


draw_set_font(font_dialog)
var _t = string_hash_to_newline(string_copy(talkstr, 0, talklen))
draw_text(16,72,_t)
if talkcon && string_length(talkstr) == talklen
	draw_text(current_time mod 1000 > 500 ? 24 : 16,72+16+string_height(_t), ">")
	
draw_set_alpha(1)

draw_self()