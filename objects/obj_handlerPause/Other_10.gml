var _hudp = hud_postfix
with obj_handlerGameUI
{
	hud_scr_step = asset_get_index($"scr_hud{_hudp}_step")
	if hud_scr_step < 0 hud_scr_step = scr_hudWSB_step
	
	hud_scr_draw = asset_get_index($"scr_hud{_hudp}_draw")
	if hud_scr_draw < 0 hud_scr_draw = scr_hudWSB_draw
	
	hud_scr_clean = asset_get_index($"scr_hud{_hudp}_clean")
	if hud_scr_clean < 0 hud_scr_clean = scr_hudWSB_clean
	
	var _s = asset_get_index($"scr_hud{_hudp}_init")
	if is_callable(_s)
		_s()
	else
		scr_hudWSB_init()
}

pause_scr_draw = asset_get_index($"scr_pause{_hudp}")
if pause_scr_draw < 0 pause_scr_draw = scr_pauseWSB