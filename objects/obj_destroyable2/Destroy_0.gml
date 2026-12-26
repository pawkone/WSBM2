if (ds_list_find_index(global.saveroom, id) == -1)
{
    ds_list_add(global.saveroom, id);
    
    repeat (2)
        create_particleDebri(spr_destroyablecrate_debri, random_range(0, sprite_get_number(spr_destroyablecrate_debri)), (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2, 1, -1);
    
    create_particleStatic(spr_cratedust, (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2, 1, 10);
    FMODevent_oneshot("event:/Sfx/General/Level/breakblock", (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2);
}
