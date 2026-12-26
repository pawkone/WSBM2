if (ds_list_find_index(global.saveroom, id) == -1)
{
    ds_list_add(global.saveroom, id);
    
	var _s = sprite_get_number(spr_destroyablecrate_debri)-1
    repeat (6)
    {
        create_particleDebri(spr_destroyablecrate_debri, random(_s), (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2, 1, -1);
        create_particleStatic(spr_cratedust, (bbox_left+bbox_right)/2 + irandom_range(16, -16), (bbox_top+bbox_bottom)/2 + irandom_range(16, -16), 1, 10);
    }
    
    FMODevent_oneshot("event:/Sfx/General/Level/breakblock", (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2);
}
