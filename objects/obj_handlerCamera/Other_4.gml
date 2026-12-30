camera.zoom = 1

layers = layer_get_all()
layers_length = array_length(layers)
for (var i = 0; i < layers_length; i++)
    layers_name[i] = layer_get_name(layers[i])

var _rmname = room_get_name(room)
if string_count("_secret", _rmname) > 0
	instance_create(0,0,obj_handlerSecret)

event_user(0)

if !layer_exists("Tiles_1")
{
	with all
	{
		if object_index == obj_solid || object_index == obj_slope || object_index == obj_platform || object_index == obj_ladder
			visible = true
	}
}