info = json_parse(loadString("data/misc/m2_credits.json"))
extra = []
icon = []
for (var i = 0; i < array_length(info); i++)
{
    var _q = info[i], _count = 0
    for (var j = 2; j < array_length(_q); j++)
	{
        _q[j] = asset_get_index(_q[j])
		if sprite_exists(_q[j]) _count++
	}
	array_push(extra, $"made {_count} sprite" + (_count > 1 ? "s " : " "))
	
	var _ico = asset_get_index($"spr_m2Credits_{_q[0]}")
	array_push(icon, _ico < 0 ? spr_m2Credits__default : _ico)
}

//its ok you dont have to do it anymore

y = 0

depth = -9998