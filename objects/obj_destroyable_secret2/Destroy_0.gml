if (ds_list_find_index(global.saveroom, id) == -1)
{
    ds_list_add(global.saveroom, id);
    FMODevent_oneshot("event:/Sfx/General/Level/breakblock", (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2);
    
	with obj_tiledestroy
	{
		if place_meeting(x,y,other)
			instance_destroy()
	}
	
	var _s = sprite_get_number(debri)-1
    repeat (2)
        create_particleDebri(debri, random(_s), (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2, 1, -1)
}

for (var _y = 0; _y < abs(sprite_height / 32); _y++)
{
    for (var _x = 0; _x < abs(sprite_width / 32); _x++)
        tile_delete(x + (_x * 32), y + (_y * 32));
}

scr_cutoff();
