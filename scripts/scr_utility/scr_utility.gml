exception_unhandled_handler(function(e)
{
	audio_stop_all()
	try{FMODstopAll()}catch(e){}
	audio_master_gain(0.5)
	audio_play_sound(aud_crash1, 1, 0)
	var _str = ""
	if struct_exists(e, "stacktrace")
	{
		if is_array(e.stacktrace)
		{
			for (var i = 0; i < array_length(e.stacktrace); i++)
				_str += $"{e.stacktrace[i]}\n"
		}
		else
			_str = $"{e.stacktrace}"
	}
	if struct_exists(e, "longMessage") && struct_exists(e, "message")
	{
		var _e = (GM_build_type == "run" ? "- Source ??w?? -" : $"- Build {string_delete(string(date_get_year(GM_build_date)),0,2)}w{date_get_week(GM_build_date)} -") + $"\n\n{e.message}\n\n{_str}\n{e.longMessage}"
		show_message($"CRASH\n\n\n{_e}")
		show_debug_message(_e)
		if show_question($"Would you like to copy the crash information to your clipboard?")
			clipboard_set_text(_e)
	}
	else
	{
		try {show_message($"hard crash: {_e}")}
		catch(e) {show_message("heavy crash, unable to load info")}
	}
	audio_stop_all()
    return 0
})

gml_pragma("UnityBuild", "true")
gml_pragma("forceinline")
gml_release_mode(true)
texturegroup_set_mode(true,false,spr_pixel)
gc_target_frame_time(-100)
ds_set_precision(0.001)
randomize()
globalvar wsbMOmInfo; wsbMOmInfo = {}
wsbMOmInfo.opt = game_save_id + "settings.xda"

wsbMOmInfo.options = [
	"Modded;betterwaybackyard;0",
	"Modded;spammabletaunt;0",
	"Modded;machdoublejump;0",
	"Modded;phototaunt;0",
	"Modded;oldsecreteye;0",
]

xdata_open(wsbMOmInfo.opt)
for (var i = 0; i < array_length(wsbMOmInfo.options); i++)
{
	wsbMOmInfo.options[i] = string_split(wsbMOmInfo.options[i],";",true)
	wsbMOmInfo.options[i][2] = real(wsbMOmInfo.options[i][2])
	var _e = wsbMOmInfo.options[i]
	variable_global_set(string("{0}_{1}", string_lower(_e[0]), _e[1]), xdata_read(_e[0], _e[1], _e[2]))
}

global.username = xdata_read("Online", "Username", string("player{0}",irandom_range(1000,9999)))
global.MasterVolume = xdata_read("General", "Master", 0.5)
global.MusicVolume = xdata_read("General", "Music", 1)
global.SfxVolume = xdata_read("General", "Sfx", 0.8)
global.vsync = xdata_read("General", "Vsync", false)
global.hide_hud = xdata_read("Visual", "showHud", false)
global.unfocus_mute = xdata_read("General", "UnfocusMute", true)
global.dirSuper = xdata_read("General", "dirSuper", true)
global.dirGround = xdata_read("General", "dirGround", true)
global.windowSize = xdata_read("General", "Windowsize", 1)
global.fullscreen = xdata_read("General", "Fullscreen", 0)

window_enable_borderless_fullscreen(true)
window_set_fullscreen(global.fullscreen)
pattern_toggle(xdata_read("General", "patterns", true))
display_reset(0, global.vsync)
var res = [[480, 270], [960, 540], [1024, 576], [1280, 720], [1600, 900], [1920, 1080]]
window_set_size(res[global.windowSize][0], res[global.windowSize][1])
window_center()

xdata_close()

if extension_exists("MultiClient")
{
	var _s = asset_get_index("MultiClientGetID")
	if _s
	{
		var i = 0
		var _xx = 0, _yy = 40
		repeat (4)
		{
			if script_execute(_s) == i
				window_set_rectangle(_xx,_yy,960,480)
			_xx += 960
			if _xx >= 1920
			{
				_xx = 0
				_yy += 510
			}
			i++
		}
	}
}

function animation_end(){return (image_index + (image_speed * sprite_get_speed(sprite_index))) >= image_number;}
function shake_camera(intesteyt, time = -4){if (time == -4) time = intesteyt; array_push(obj_handlerCamera.cameraShakeArray, [time, time, intesteyt])}
function instance_create(obj_x, obj_y, obj, _varstruct = {}){return instance_create_depth(obj_x, obj_y, 0, obj, _varstruct)}
function create_smalltext(arg0, arg1 = x, arg2 = y){instance_create(arg1, arg2, obj_smalltext).text = arg0;}

global.stringDict = ds_map_create()
function string_dict(arg0)
{
	var arg0b = ds_map_find_value(global.stringDict, arg0)
	return is_undefined(arg0b) ? arg0 : arg0b
}

function loadString(arg0)
{
    var _buff = buffer_load(arg0)
    if _buff < 0
    {
        show_debug_message($"loadString FAILED: {arg0}")
        return ""
    }
    var _str = buffer_read(_buff, buffer_string)
	if _buff >= 0
		buffer_delete(_buff)
    return _str
}

function scr_fadeout(_accel = 0.1)
{
	if instance_exists(obj_fadeout)
	{
		with obj_fadeout
		{
			if !fadein
			{
				instance_destroy(obj_fadeout)
				with instance_create(0,0,obj_fadeout)
					accel = _accel
				return true
			}
		}
	}
	else
	{
		with instance_create(0,0,obj_fadeout)
			accel = _accel
		return true
	}
	return false
}

function tv_anim(arg0, arg1 = 60)
{
    with obj_handlerGameUI
    {
		collectyspr = arg0
		collectytimer = arg1
    }
}
function scr_cutoff()
{
    for (var _x = 0; _x < abs(sprite_width / 32); _x++)
    {
        with instance_create(x + (_x * 32) + 32, y, obj_cutoff)
			image_angle = 180
        instance_create(x + (_x * 32), y + sprite_height, obj_cutoff);
    }
    
    for (var _y = 0; _y < abs(sprite_height / 32); _y++)
    {
        with instance_create(x + sprite_width, y + (_y * 32) + 32, obj_cutoff)
	        image_angle = 90
        with instance_create(x, y + (_y * 32), obj_cutoff)
			image_angle = -90
    }
}

function in_camera(arg0 = bbox_left, arg1 = bbox_right, arg2 = bbox_bottom, arg3 = bbox_top)
{
    var camx = camera_get_view_x(view_camera[0]), camy = camera_get_view_y(view_camera[0])
    return arg0 < (camx + camera_get_view_width(view_camera[0])) && arg1 > camx && arg3 < (camy + camera_get_view_height(view_camera[0])) && arg2 > camy;
}

function tile_delete(arg0, arg1)
{
	var layers = layer_get_all()
	for (var i = 0; i < array_length(layers); i++)
	{
		var lay = layers[i]
		var layer_name = layer_get_name(lay)
		if layer_name != "Tiles_BG1" && layer_name != "Tiles_BG" && layer_name != "Tiles_BG2" && layer_name != "Tiles_BG3"
		{
			var tilemapID = layer_tilemap_get_id(lay)
			tile_set_empty(tilemap_get_at_pixel(tilemapID, arg0, arg1))
			tilemap_set_at_pixel(tilemapID, 0, arg0, arg1)
		}
	}
}

function escape_background(arg0, arg1)
{
    for (var i = 0; i < array_length(layers_name); i++)
    {
        var BGID = layer_background_get_id(layer_get_id(layers_name[i]))
		if global.escapeActive
		{
	        if layer_background_get_sprite(BGID) == arg0
	            layer_background_sprite(BGID, arg1)
		}
		else if layer_background_get_sprite(BGID) == arg1
			layer_background_sprite(BGID, arg0)
    }
}

function scr_transfotip(arg0)
{
    instance_destroy(obj_transfotip);
    with (instance_create(x, y, obj_transfotip))
	{
        text = arg0;
		return id;
	}
	return -4;
}

function timeString(arg0)
{
    var _ms = array_last(string_split(string_format(arg0, 0, 2), "."))
	
	arg0 = floor(arg0)
	
    var _s = arg0 mod 60
    _s = (_s < 10 ? "0" : "") + string(_s)
	
    var _m = floor(arg0 / 60) mod 60
    _m = (_m < 10 ? "0" : "") + string(_m)
	
    var _h = floor(arg0 / 3600)
    _h = (_h < 10 ? "0" : "") + string(_h)
	
    return $"{_h}:{_m}:{_s}.{_ms}"
}

function key_to_string(_key)
{
	switch _key
	{
		case vk_space: return "Space"
		case vk_enter: return "Enter"
		case vk_backspace: return "Backspace"
		case vk_tab: return "Tab"
		case vk_escape: return "Escape"
		case vk_shift: return "Shift"
		case vk_control: return "Ctrl"
		case vk_alt: return "Alt"
		case vk_left: return "Left Arrow"
		case vk_right: return "Right Arrow"
		case vk_up: return "Up Arrow"
		case vk_down: return "Down Arrow"
		case vk_insert: return "Insert"
		case vk_delete: return "Delete"
		case vk_home: return "Home"
		case vk_end: return "End"
		case vk_pageup: return "Page Up"
		case vk_pagedown: return "Page Down"
		case vk_f1: return "F1"
		case vk_f2: return "F2"
		case vk_f3: return "F3"
		case vk_f4: return "F4"
		case vk_f5: return "F5"
		case vk_f6: return "F6"
		case vk_f7: return "F7"
		case vk_f8: return "F8"
		case vk_f9: return "F9"
		case vk_f10: return "F10"
		case vk_f11: return "F11"
		case vk_f12: return "F12"
		default: return chr(_key)
	}
}