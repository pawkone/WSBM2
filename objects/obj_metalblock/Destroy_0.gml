if (ds_list_find_index(global.saveroom, id) == -1)
{
    ds_list_add(global.saveroom, id);
    shake_camera(25);
	
	with obj_tiledestroy
	{
		if place_meeting(x,y,other)
			instance_destroy()
	}
    
	var _s = sprite_get_number(debri)-1
    repeat (8)
        create_particleDebri(debri, random(_s), (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2, 1, -1)
    
    FMODevent_oneshot("event:/Sfx/General/Level/metalbreak", (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2)
    create_particleStatic(spr_bangeffect, (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2, 1, 1)
    create_particleStatic(spr_genericpoofeffect, (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2, 1, 2)
}
