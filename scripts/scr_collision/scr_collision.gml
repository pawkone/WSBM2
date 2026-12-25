function scr_collision_init()
{
    vsp = 0
    hsp = 0
    grav = 0
    grounded = false
}
function scr_collision()
{
	if !grounded
		vsp += grav / (place_meeting(x,y,obj_water) ? 3 : 1)
    var o_x = x, o_y = y, finalHsp = round(hsp), finalVsp = round(vsp)
	if !is_real(finalHsp) || is_nan(finalHsp) || is_infinity(finalHsp)
		finalHsp = 0
	if !is_real(finalVsp) || is_nan(finalVsp) || is_infinity(finalVsp)
		finalVsp = 0
	if finalVsp != 0
	{
	    repeat abs(finalVsp)
	    {
	        o_y = y
	        y += sign(finalVsp)
	        if scr_solid(x, y)
	        {
	            y = o_y
	            vsp = 0
	            finalVsp = 0
				break
	        }
	    }
	}
	if finalHsp != 0
	{
		repeat abs(finalHsp)
		{
			o_x = x
			x += sign(finalHsp)
			for (var i = 0; i < 2; i++)
			{
				if !scr_solid(x, y - i)
				{
					var _q = 0
					while scr_solid(x, y) && _q < 4
					{
						y--
						_q++
					}
				}
				if scr_solid(x, y + i + 1) && scr_solid(x - sign(finalHsp), y + i)
				{
					var _q = 0
					while !scr_solid(x, y + 1) && _q < 4
					{
						y++
						_q++
					}
				}
			}
			if scr_solid(x, y)
			{
				x = o_x
				hsp = 0
				finalHsp = 0
				break
			}
		}
	}
	x = round(x)
	y = round(y)
    grounded = scr_solid(x, y + 1)
}
function scr_collision_slopeCheck(arg0, arg1, arg2)
{
	return image_yscale < 0 ? arg2 + arg0.y - arg0.bbox_top < bbox_top + bbox_bottom - (bbox_bottom + (1 - (image_xscale > 0) * 2) * ((arg1 + ((image_xscale > 0 ? arg0.bbox_right : arg0.bbox_left) - arg0.x) - (image_xscale > 0 ? bbox_left : bbox_right)) * ((bbox_bottom - bbox_top) / (bbox_right - bbox_left)))) : arg2 + arg0.bbox_bottom - arg0.y > bbox_bottom + (1 - (image_xscale > 0) * 2) * ((arg1 + ((image_xscale > 0 ? arg0.bbox_right : arg0.bbox_left) - arg0.x) - (image_xscale > 0 ? bbox_left : bbox_right)) * ((bbox_bottom - bbox_top) / (bbox_right - bbox_left)))
}
function scr_slope(arg0, arg1)
{
	if place_meeting(arg0, arg1, obj_slope)
	{
		static _l = ds_list_create()
		ds_list_clear(_l)
		var _n = instance_place_list(arg0, arg1, obj_slope, _l, false)
		for (var i = 0; i < _n; i++)
		{
			with _l[| i]
			{
				if scr_collision_slopeCheck(other, arg0, arg1)
					return true
			}
		}
	}
	return false
}
function scr_solid(arg0, arg1)
{
	if place_meeting(arg0, arg1, obj_solid)
		return 1
    if vsp >= 0 && !(object_index == obj_player && state == scr_player_ladder)
    {
        if place_meeting(arg0, arg1, obj_platform)
        {
            static _l = ds_list_create()
			ds_list_clear(_l)
            var _n = instance_place_list(arg0, arg1, obj_platform, _l, false), _y = bbox_bottom + arg1 - y
            for (var i = 0; i < _n; i++)
            {
                var _q = _l[| i]
                if _y <= _q.bbox_top + 1
                    return 1
            }
        }
    }
    if scr_slope(arg0, arg1)
        return 1
	return 0
}