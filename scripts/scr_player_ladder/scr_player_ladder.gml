function scr_player_ladder()
{
	image_speed = 0.35
    movespeed = 0
    hsp = 0
	var move = -pky_up + pky_down
    if move != 0
    {
        vsp = approach(vsp, move == 1 ? 10 : -6, move == 1 ? 1.5 : 2)
        sprite_index = move == 1 ? sprites.ladderdown : sprites.laddermove
    }
    else
    {
        vsp = approach(vsp, 0, 3)
        sprite_index = sprites.ladder
    }
    buffers.step--
    if buffers.step <= 0 && move != 0
    {
        buffers.step = 12
        create_particleStatic(spr_cloudeffect, x, y + 42, 1, 1)
    }
    var q = instance_place(x, y, obj_ladder)
    if q >= 0
    {
        x = lerp(x, q.x + (q.sprite_width / 2), 0.25)
		y = lerp(y, clamp(y, q.bbox_top + (vsp < 0 ? -128 : 0), q.bbox_bottom), 0.25)
	}
    if q < 0 || (move == 1 && grounded && !place_meeting(x, y+vsp, obj_platform))
    {
        state = scr_player_normal
        vsp = 0
		exit
    }
    if (jumpBuffer)
    {
        jumpBuffer = false;
        create_particleStatic(spr_jumpeffect, x, y, 1, 1);
        image_index = 0;
        sprite_index = sprites.jump;
        state = scr_player_jump;
        vsp = -12;
        jumpstop = false;
        plrsnds_play(sfx.jump, x, y);
		exit
    }
}
