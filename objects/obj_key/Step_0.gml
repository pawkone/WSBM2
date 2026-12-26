x = xstart + sin(current_time/500)*5
y = ystart + cos(current_time/500)*5
if !global.key && place_meeting(x, y, obj_player)
{ 
	scr_transfotip("[wave2]You got the key!")
	global.key = true
	ds_list_add(global.saveroom, id)
	instance_destroy()
}
