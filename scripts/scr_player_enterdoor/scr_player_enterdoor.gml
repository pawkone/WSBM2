function scr_player_enterdoor()
{
    image_speed = 0.35;
    hsp = 0;
    vsp = 0;
	var _door = -4
	if place_meeting(x, y, obj_floorgate)
		image_speed = 0.3
    else if place_meeting(x, y, obj_door)
        _door = instance_place(x, y, obj_door)
    else if place_meeting(x, y, obj_magicianDoor)
        _door = instance_place(x, y, obj_magicianDoor)
	if _door >= 0
		x = approach(x, _door.x + (_door.sprite_width / 2), 6)
    if animation_end()
    {
        image_index = image_number - 1
        if sprite_index == sprites.pizzaboxDown || sprite_index == sprites.pizzaboxUp
		{
			if scr_fadeout()
				FMODevent_oneshot("event:/Sfx/General/Level/Progression/door");
		}
    }
}