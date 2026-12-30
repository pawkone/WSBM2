global.patternUniA = shader_get_sampler_index(shd_pattern, "uni_a")
global.patternUniB = shader_get_uniform(shd_pattern, "uni_b")
global.patternUniC = shader_get_uniform(shd_pattern, "uni_c")
global.patternSurf = -1

function pattern_draw(_spr, _subimg, _x, _y, _xscale, _yscale, _rot, _col, _alpha, _patSpr = global.PlayerCharacters[obj_player.character].patternSpr, _colorSpr = global.PlayerCharacters[obj_player.character].patColors, _palSpr = obj_player.spr_palette, _palIdx = obj_player.palIndex)
{
	exit
}
