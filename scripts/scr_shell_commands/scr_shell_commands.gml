global.shinfo_rooms = []
for (var i = 0; room_exists(i); i++)
    global.shinfo_rooms[i] = room_get_name(i)
global.shinfo_objects = []
for (var i = 0; object_exists(i); i++)
    global.shinfo_objects[i] = object_get_name(i)