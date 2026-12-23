if obj_player.character != chars.baconfive
{
	locatorAlpha = approach(locatorAlpha, !in_camera(), 0.05)
	if locatorAlpha > 0
		draw_sprite_ext(spr_hipnatueseLocator, current_time/150, clamp(x - camera_get_view_x(view_camera[0]), 100, 960 - 100), clamp(y - camera_get_view_y(view_camera[0]), 100, 540 - 100),1,1,0,c_white,locatorAlpha)
}