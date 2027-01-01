var _ao = [obj_doorA, obj_doorB, obj_doorC, obj_doorD, obj_doorE, obj_doorF, obj_doorG, obj_doorH, obj_doorS], _as = ["A", "B", "C", "D", "E", "F", "G", "H", "S"]
var _al = array_length(_ao)
for (var i = 0; i < _al; i++)
{
	if place_meeting(x, y, _ao[i])
	{
		targetDoor = _as[i]
		break
	}
}
exiting = targetDoor == obj_player.door