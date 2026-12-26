if fadein
{
    image_alpha += accel
    if image_alpha >= 1
    {
		try
		{
			room_goto(obj_player.targetRoom)
		}
		catch(e)
		{
			instance_destroy()
			if instance_exists(obj_message)
				instance_destroy(obj_message)
			with instance_create(0,0,obj_message)
				text = "Room doesn't exist"
		}
        fadein = false
    }
}
else
{
    image_alpha -= accel
    if image_alpha <= 0
        instance_destroy()
}
