global.patternUniA = shader_get_sampler_index(shd_pattern, "uni_a")
global.patternUniB = shader_get_uniform(shd_pattern, "uni_b")
global.patternUniC = shader_get_uniform(shd_pattern, "uni_c")
global.patternSurf = -1

function pattern_toggle(_val)
{
	global.patterns = _val
	if !_val && surface_exists(global.patternSurf)
		surface_free(global.patternSurf)
}
function pattern_draw(_spr, _subimg, _x, _y, _xscale, _yscale, _rot, _col, _alpha, _patSpr = global.PlayerCharacters[obj_player.character].patternSpr, _colorSpr = global.PlayerCharacters[obj_player.character].patColors, _palSpr = obj_player.spr_palette, _palIdx = obj_player.palIndex)
{
	if !global.patterns exit
	if is_array(_patSpr)
	{
		if _palIdx >= 0 && _palIdx <= array_length(_patSpr)-1
			_patSpr = _patSpr[_palIdx]
		else
			_patSpr = -4
	}                  
	if !sprite_exists(_patSpr) exit
	var _w = sprite_get_width(_spr), _h = sprite_get_height(_spr), _ox = sprite_get_xoffset(_spr), _oy = sprite_get_yoffset(_spr), _a = sprite_get_texture(_colorSpr, 0), _b = sprite_get_uvs(_colorSpr, 0)
	
	
	if !surface_exists(global.patternSurf)
		global.patternSurf = surface_create(_w, _h)
	else if surface_get_width(global.patternSurf) != _w || surface_get_height(global.patternSurf) != _h
		surface_resize(global.patternSurf, _w, _h)
	
	
	surface_set_target(global.patternSurf)
	draw_clear_alpha(c_black, 0)
	
	shader_set(shd_pattern)
	texture_set_stage(global.patternUniA, _a)
	shader_set_uniform_f(global.patternUniB, _b[0], _b[1], _b[2], _b[3])
	shader_set_uniform_f(global.patternUniC, texture_get_texel_height(_a))
	draw_sprite_ext(_spr, _subimg, _ox, _oy, 1, 1, _rot * _xscale, c_white, 1)
	shader_reset()
	
	gpu_set_blendmode_ext(bm_dest_alpha, bm_zero)
	if _palIdx > 0
		pal_swap_set(_palSpr, _palIdx, false)
	var _p = _patSpr == spr_player3PatUniversial ? (current_time/60) : 0
	draw_sprite_tiled(_patSpr, 0, _p, _p)
	if _palIdx > 0
		shader_reset()
	gpu_set_blendmode(bm_normal)
	
	surface_reset_target()
	
	
	draw_surface_part_ext(global.patternSurf, 0, 0, _w, _h, _x - (_ox * _xscale), _y - (_oy * _yscale), _xscale, _yscale, _col, _alpha)
}
