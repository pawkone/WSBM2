if instance_exists(obj_notepad)
	instance_destroy(obj_notepad)
else
	instance_create(0,0,obj_notepad)