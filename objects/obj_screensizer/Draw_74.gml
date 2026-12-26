var _m = ouch*1.33
with obj_hipnatuese
{
	if obj_player.character == chars.baconfive
		_m += redAlpha*0.6
}
if _m > 0
{
	shader_set(shd_baconfive)
	shader_set_uniform_f(shader_get_uniform(shd_baconfive, "u_time"), random(1000))
	shader_set_uniform_f(shader_get_uniform(shd_baconfive, "u_mix"), _m)
	draw_surface(application_surface, 0, 0)
	if ouch > 0
	{
		draw_sprite_ext(spr_baconfiveouch, 0, 0, 0, 2, 2, 0, c_white, ouch)
		ouch = lerp(ouch, 0, 0.02)
		ouch = approach(ouch, 0, 0.0015)
	}
	shader_reset()
}