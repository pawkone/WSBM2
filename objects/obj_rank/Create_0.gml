x = 0;
y = 0;
depth = 15;


ds_list_clear(global.saveroom);
ds_list_clear(global.escaperoom);
ds_list_clear(global.followers);
canContinue = false;
fadeAlpha = 0;
cutscenePart = 0;
obj_player.state = -4;
global.combo.timer = 0;
showRank = false;
showRankText = false;
rankIndex = 0;
tutorial = global.level == "tutorial";
whitefade = 0;
blackfade = 0;
showWhite = false;
showBlack = false;

with (obj_handlerMusic)
{
	stop_music(true, true)
    if (FMODevent_isplaying(escapeInst))
        fmod_studio_event_instance_stop(escapeInst, FMOD_STUDIO_STOP_MODE.IMMEDIATE);
}

global.escapeActive = false;
music = FMODcreate_event("event:/Music/General/ranks");

var _rankIndex = scr_rankGetIndex()
if (!tutorial)
{
    fmod_studio_event_instance_set_parameter_by_name(music, "state", _rankIndex);
    fmod_studio_event_instance_start(music);
}

var _rankStr = ["D", "C", "B", "A", "S", "P"]
rankspr = asset_get_index($"spr_rank{_rankStr[_rankIndex]}")
ranktextSpr = asset_get_index($"spr_rank{_rankStr[_rankIndex]}_text")

var _col = 7884848
var _col2 = 4729105
gotoBackground = 0
if _rankIndex < 5
	gotoBackground = _rankIndex+1
else
{
	gotoBackground = 0
    rankspr = spr_rankP
    ranktextSpr = -4
}
switch (_rankIndex)
{
    case 0:
        _col = 7884848;
        _col2 = 4729105;
        break;
    
    case 1:
        _col = 4771936;
        _col2 = 28672;
        break;
    
    case 2:
        _col = 16295984;
        _col2 = 11030568;
        break;
    
    case 3:
        _col = 248;
        _col2 = 80;
        break;
    
    case 4:
        _col = 37088;
        _col2 = 10392;
        break;
    
    case 5:
        _col = 10423551;
        _col2 = 5179331;
        break;
}

uniform1 = shader_get_uniform(shd_fullshade, "lightest");
uniform2 = shader_get_uniform(shd_fullshade, "darkest");
rankSurf = -4;
col = [color_get_red(_col) / 255, color_get_green(_col) / 255, color_get_blue(_col) / 255];
col2 = [color_get_red(_col2) / 255, color_get_green(_col2) / 255, color_get_blue(_col2) / 255];
colorAlpha = 0;
ranktimer = tutorial * 120 + 60;
shake = 0;
textPos = 0;
text = [
	[false, $"SCORE: {global.collect}"],
	[false, $"TIME: {timeString(global.level_timer)}"],
	[false, $"DAMAGE: {global.hurtCounter}"],
	[false, $"HIGHEST COMBO: {global.combo.highest}"],
]
toppinPos = 0;
toppins = [
	[false, global.toppins[0], 540, 0],
	[false, global.toppins[1], 540, 1],
	[false, global.toppins[2], 540, 2],
	[false, global.toppins[3], 540, 3],
	[false, global.toppins[4], 540, 4],
]
backgroundX = 0;
backgroundY = 0;
backgroundAlpha = 0;
backgroundIndex = 0;
showBackground = false;

if (!tutorial)
    alarm[3] = 35;

destroy = false;
