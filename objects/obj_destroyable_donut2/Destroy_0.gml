if (ds_list_find_index(global.saveroom, id) == -1)
{
    ds_list_add(global.saveroom, id);
    FMODevent_oneshot("event:/Sfx/General/Level/breakblock", (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2);
    var __val = 10;
    global.collect += __val;
    global.combo.timer += 10;
    global.combo.timer = clamp(global.combo.timer, 0, 60);
    create_smalltext(__val);
    ds_list_add(global.saveroom, id);
    instance_destroy();
    FMODevent_oneshot("event:/Sfx/General/Collects/collect", (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2);
    create_particleStatic(spr_destroyabledonut_smallDead, (bbox_left+bbox_right)/2, (bbox_top+bbox_bottom)/2, 1, depth);
}
