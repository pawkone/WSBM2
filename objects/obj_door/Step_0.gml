with instance_place(x,y,obj_player)
{
	if pky_up && !is_transfo_all(state) && grounded && state != scr_player_enterdoor && state != scr_player_walkfront
	{
		if !other.keyDoor || global.key || other.unlocked
		{
			other.unlocking = other.keyDoor && !other.unlocked
			if other.unlocking
			{
				ds_list_add(global.saveroom, other.id)
				global.key = false
				other.unlocked = true
			}
			with other
			{
				event_user(0)
				var _ao = [obj_doorA, obj_doorB, obj_doorC, obj_doorD, obj_doorE, obj_doorF, obj_doorG, obj_doorH, obj_doorS], _as = ["A", "B", "C", "D", "E", "F", "G", "H", "S"]
				var _al = array_length(_ao)
				for (var i = 0; i < _al; i++)
				{
					if place_meeting(x, y, _ao[i])
					{
						other.door = _as[i]
						break
					}
				}
			}
			targetRoom = other.targetRoom
		    hallway = 0
		    movespeed = 0
		    vsp = 0
		    hsp = 0
			state = scr_player_enterdoor
			sprite_index = other.unlocking ? sprites.doorunlock : sprites.lookdoor
		    image_index = 0
		}
		else if pky_up2
		{
			other.shake = 8
			FMODevent_oneshot("event:/Sfx/Player/punch", x, y)
		}
	}
	if state == scr_player_enterdoor && x == other.x + other.sprite_width / 2 && (!other.unlocking || (animation_end() && sprite_index == sprites.doorunlock))
	{
		if scr_fadeout()
			FMODevent_oneshot("event:/Sfx/General/Level/Progression/door")
	}
}
if shake > 0
{
	x = xstart + irandom_range(-shake, shake)
	shake = approach(shake, 0, 0.5)
}
else
	x = xstart