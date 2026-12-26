global.shinfo_rooms = []
for (var i = 0; room_exists(i); i++)
    global.shinfo_rooms[i] = room_get_name(i)
global.shinfo_objects = []
for (var i = 0; object_exists(i); i++)
    global.shinfo_objects[i] = object_get_name(i)

function meta_noclip()
{
    return 
    {
        description: "ENABLES noclip"
    };
}

function sh_noclip(arg0)
{
    with (obj_player)
        state = scr_player_noclip;
}

function meta_test_lap3()
{
    return 
    {
        description: "ENABLES noclip"
    };
}

function sh_test_lap3(arg0)
{
    global.escapeActive = 1
	global.escapeTimer = 36
	global.escapeLap = 3
	with obj_player
	{
        sprite_index = sprites.spinout;
        image_speed = 0.35;
		image_index = 0
		door = "S"
		state = -4
		vsp = 0;
        hsp = 0;
        xscaleMulti = approach(xscaleMulti, 0, 0.05);
        yscaleMulti = approach(yscaleMulti, 0, 0.05);
        movespeed = 0;
	}
	room_goto(yard_11)
}

function meta_rank()
{
    return 
    {
        description: "sets a rank of your choice (or shows current rank if not supplied)",
        arguments: ["rank"],
        suggestions: [["D", "C", "B", "A", "S", "P"]]
    }
}
function sh_rank(arg0)
{
	if array_length(arg0) <= 1
	{
		var _r = ["D", "C", "B", "A", "S", "P"]
		return $"rank = {_r[clamp(scr_rankGetIndex(),0,5)]}"
	}
    switch arg0[1]
    {
        default:
            global.collect = 0
            break
        case "C":
            global.collect = global.Crank
            break
        case "B":
            global.collect = global.Brank
            break
        case "A":
            global.collect = global.Arank
            break
        case "S":
            global.collect = global.Srank
            break
        case "P":
            global.collect = global.Srank
            global.escapeLap = 2
            global.combo.dropped = false
            global.treasure = true
            global.secretCount = 3
            break
    }
}

function meta_escape()
{
    return 
    {
        arguments: ["bool", "minutes", "seconds"],
        suggestions: [["true", "false"]],
        description: "toggles escape sequence"
    }
}
function sh_escape(arg0)
{
	arg0[1] = string_lower(arg0[1])
	if arg0[1] == "true" || arg0[1] == "1"
		arg0[1] = true
	else if arg0[1] == "false" || arg0[1] == "0"
		arg0[1] = false
	else
		arg0[1] = !global.escapeActive
	global.escapeTimer = array_length(arg0) <= 3 ? global.escapeMaxTimer : (real(arg0[2]) * 3600 + real(arg0[3]) * 60)
	if arg0[1]
	{
		var _pe = instance_exists(obj_player)
		with instance_create(_pe ? (obj_player.x-(bbox_left+bbox_right)/2) : 0, _pe ? (obj_player.y-(bbox_top+bbox_bottom)/2) : 0, obj_monolithpillar)
			instance_destroy()
	}
	else
		global.escapeActive = false
}

function meta_room()
{
    return 
    {
        arguments: ["room", "door"],
        suggestions: [global.shinfo_rooms, ["a", "b", "c", "d", "e", "f", "g", "h", "s"]],
        description: "teleports player into specified room (or shows current room if not supplied)"
    }
}
function sh_room(arg0)
{
	if array_length(arg0) <= 1
		return $"room = {room_get_name(room)}"
	arg0[1] = asset_get_index(arg0[1])
	if arg0[1] >= 0
	{
	    with obj_player
	    {
		    targetRoom = arg0[1]
		    door = string_upper(arg0[2]) //dont make lowercase door ids, i will end you
		    hallway = false
		    scr_fadeout()
	    }
	}
	else
		return "Room doesn't exist"
}

function meta_instance_create()
{
    return 
    {
        arguments: ["obj", "x", "y"],
        suggestions: [global.shinfo_objects, mouseArgumentType.worldX, mouseArgumentType.worldY],
        description: "spawns an object of your choice."
    }
}
function sh_instance_create(arg0)
{
	var _i = array_length(arg0) <= 3
	instance_create(_i ? mouse_x : real(arg0[2]), _i ? mouse_y : real(arg0[3]), asset_get_index(arg0[1]))
}

function meta_instance_destroy()
{
    return 
    {
        arguments: ["obj"],
        suggestions: [global.shinfo_objects],
        description: "destroys an object of your choice."
    }
}
function sh_instance_destroy(arg0)
{
	instance_destroy(asset_get_index(arg0[1]))
}

function meta_toggle_collisions()
{
    return 
    {
        arguments: ["bool"],
        suggestions: [["true", "false"]],
        description: "toggles collisions"
    }
}
function sh_toggle_collisions(arg0)
{
	var _o = global.showcollisions
	arg0[1] = string_lower(arg0[1])
	if arg0[1] == "true" || arg0[1] == "1"
		global.showcollisions = true
	else if arg0[1] == "false" || arg0[1] == "0"
		global.showcollisions = false
	else
		global.showcollisions = !global.showcollisions
	if _o != global.showcollisions
	{
		with obj_shell
			event_user(1)
	}
}

function meta_toggle_debug()
{
    return 
    {
        arguments: ["bool"],
        suggestions: [["true", "false"]],
        description: "toggles debugging mode"
    }
}
function sh_toggle_debug(arg0)
{
	arg0[1] = string_lower(arg0[1])
	if arg0[1] == "true" || arg0[1] == "1"
		global.debug = true
	else if arg0[1] == "false" || arg0[1] == "0"
		global.debug = false
	else
		global.debug = !global.debug
}

function meta_player_char()
{
	static _arr = []
	if array_length(_arr) < 0
	{
		var _l = array_length(global.PlayerCharacters)
		for (var i = 0; i < _l; i++)
			array_push(_arr, global.PlayerCharacters[i].ms)
	}
    return 
    {
        arguments: ["string"],
        suggestions: [_arr],
        description: "changes your character"
    }
}
function sh_player_char(arg0)
{
	with obj_player
	{
		var _l = array_length(global.PlayerCharacters)
		for (var i = 0; i < _l; i++)
		{
			if arg0[1] == global.PlayerCharacters[i].ms || arg0[1] == i
			{
				character = i
				break
			}
		}
	}
}

function meta_player_pal()
{
    return 
    {
        arguments: ["int"],
        suggestions: ["0"],
        description: "changes your character's palette"
    }
}
function sh_player_pal(arg0)
{
	with obj_player
	{
		arg0 = string_digits(arg0)
		if string_length(arg0) > 0
			palIndex = real(arg0)
	}
}