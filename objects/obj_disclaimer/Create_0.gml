ver = $"m2_y{string_delete(string(date_get_year(GM_build_date)),0,2)}d{date_get_day_of_year(GM_build_date)}"
if GM_build_type == "run"
	event_user(0)