var _m = 0
with obj_hipnatuese
{
	if obj_player.character == chars.baconfive
		_m = 0.4+redAlpha*0.6
}
if _m > 0
{
	shader_set(shd_baconfive)
	shader_set_uniform_f(shader_get_uniform(shd_baconfive, "u_time"), random(1000))
	shader_set_uniform_f(shader_get_uniform(shd_baconfive, "u_mix"), _m)
	draw_surface(application_surface, 0, 0)
	shader_reset()
}