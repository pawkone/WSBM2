with instance_place(x,y,obj_player)
{
	if scr_fadeout()
	{
		with other
		{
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
		hallway = 2
		hallwayDirection = -sign(other.image_yscale)
		with obj_fadeout
			type = (other.hallwayDirection == 1) + 3
		savedspd = vsp
		savedpos = clamp(abs(x - other.x) / other.sprite_width, 0, 1)
		instance_destroy(other)
		FMODevent_oneshot("event:/Sfx/General/Level/Progression/door")
	}
}