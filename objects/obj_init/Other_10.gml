// -- FONTS (W/ MISC) --
global.fnt_kettle = font_add_sprite_ext(font_kettle, "0123456789", 1, 0)
global.comboFont = font_add_sprite_ext(font_combo, "1234567890", 1, 0);
global.creditsfont = font_add_sprite_ext(spr_creditsfont, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz.,:;!?%()1234567890/", 1, 2);
global.bigfont = font_add_sprite_ext(spr_bigfont, "ABCDEFGHIJKLMNÑOPQRSTUVWXYZ!¡¿?.1234567890:ÁÄÃÀÂÉÈÊËÍÌÎÏÓÖÕÔÒÚÙÛÜÇ+", true, 0);
global.smallfont = font_add_sprite_ext(spr_smallfont, "abcdefghijklmnopqrstuvwxyz1234567890.:!?_()", 1, 0);
global.npcfont = font_add_sprite_ext(spr_npcfont, "ABCDEFGHIJKLMNÑOPQRSTUVWXYZabcdefghijklmnñopqrstuvwxyz!¡,.:0123456789'?¿-áäãàâæéèêëíîïóöõôúùûüÿŸÁÄÃÀÂÉÈÊËÍÎÏÓÖÕÔÚÙÛÜÇç", true, 2);
global.smallnumberfnt = font_add_sprite_ext(spr_smallnumber, "1234567890-+", 1, 0);
global.skatenicfont = font_add_sprite_ext(spr_skatenic_font, "!" + chr(34) + "#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[" + chr(92) + "]^_`abcdefghijklmnopqrstuvwxyz{|}~", true, 0);

global.showcollisions = false
global.saveFile = ""

// -- CHARACTERS --

enum chars
{
	//main
	mildred,
	milton,
	skatenic,
	
	//eras
	bacon_twist,
	bacon_redem,
	bacon_dream,
	bacon_crash,
	
	//misc / joke
	preoutman,
	baconfive, //valenta replacement since im lazy as fuck
}
var _ex = [
	["player", "", 0],
	["milton", "M", 0],
	["skatenic", "S", 0],
	
	["player3", "B3", 1],
	["player2", "B2", 1],
	["player1", "B1", 1],
	["player0", "B0", 1],
	
	["preoutman", "POM", 2],
	["baconfive", "BF", 2]
];

for (var i = 0; i < array_length(_ex); i++)
{
	var _char = _ex[i]
	global.PlayerCharacters[i] = {ps: _char[0], ms: _char[1], ct: _char[2]}
	var _sprites = playerUtil_spr(i)
	global.PlayerCharacters[i].sprites = _sprites
	global.PlayerCharacters[i].patColors = _sprites.player.patcolours
	global.PlayerCharacters[i].patternSpr = _sprites.player.pattern
}

// -- LEVEL SELECT --

global.levels_worldNames = ["Lunch Hour", "Happy Holidays", "Ports And Stuff"]
global.levels_arr = []
array_push(global.levels_arr, [
	[tutorial_1, "tutorial", "Tutorial"],
	[yard_1, "yard", "Waybackyard"],
	[shell_1, "shell", "Shell City"],
	[beach_1, "beach", "Fruitcup Coast"]
])
array_push(global.levels_arr, [
	[castle_1, "castle", "Castle Pumpkinstein"],
	[milkshake_1, "milkshake", "Milkshake Peaks"]
])
array_push(global.levels_arr, [
	[crashoutcity_1, "crashoutcity", "Crashout City"],
	[dreambottom_1, "dreambottom", "Rock Bottom"],
	[twistedbackyard_1, "twistedbackyard", "Outback Workyard"],
])

// -- ONLINE --

// -- misc --
global.secretOriginRoom = -4
generalReset()

// -- load dictionary --
ds_map_clear(global.stringDict)
var _files = [], _fn = file_find_first("data/misc/dict/*.json", fa_none)
while _fn != ""
{
	array_push(_files, $"data/misc/dict/{_fn}")
	_fn = file_find_next()
}
file_find_close()
for (var i = 0; i < array_length(_files); i++)
{
	try
	{
		var _j = json_parse(loadString(_files[i]))
		var _n = variable_struct_get_names(_j)
		for (var j = 0; j < array_length(_n); j++)
		{
			if !ds_map_exists(global.stringDict, _n[j])
				ds_map_add(global.stringDict, _n[j], variable_struct_get(_j, _n[j]))
		}
		delete _j
	}
	catch(e){}
}

// -- create objects --
var _e = function(_obj){if !instance_exists(_obj) instance_create(0,0,_obj)}
_e(obj_handlerAfterimage)
_e(obj_handlerAudio)
_e(obj_handlerCamera)
_e(obj_handlerGameUI)
_e(obj_handlerInput)
_e(obj_handlerMusic)
_e(obj_handlerPause)
_e(obj_player)
instance_create(0,0,obj_disclaimer)