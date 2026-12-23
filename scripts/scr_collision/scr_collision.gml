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
	                while scr_solid(x, y)
	                    y--
	            }
	            if scr_solid(x, y + i + 1) && scr_solid(x - sign(finalHsp), y + i)
	            {
	                while !scr_solid(x, y + 1)
	                    y++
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
	with instance_place(arg0, arg1, obj_slope)
		return scr_collision_slopeCheck(other, arg0, arg1)
	return false
}
function scr_solid(arg0, arg1)
{
	if place_meeting(arg0, arg1, obj_solid) return 1
	with instance_place(arg0, arg1, obj_platform)
	{
		if other.bbox_bottom - 1 <= bbox_top + 1 && other.vsp >= 0 && !(other.object_index == obj_player && other.state == scr_player_ladder)
			return 1
	}
	if place_meeting(arg0, arg1, obj_slope)
	{
		var _list = ds_list_create()
		var _num = instance_place_list(arg0, arg1, obj_slope, _list, false)
		for (var i = 0; i < _num; i++)
		{
			with _list[| i]
			{
				if scr_collision_slopeCheck(other, arg0, arg1)
				{
					ds_list_destroy(_list)
					return 1
				}
			}
		}
		ds_list_destroy(_list)
	}
	return 0
}