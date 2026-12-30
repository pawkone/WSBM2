alarm[0] = 1
bgpick = [
	[bg_tutorial1, bg_tutorial2, bg_tutorialFlowers],
	[bg_yardAForestTop3, bg_yardAForestTop2, bg_yardAForestTop1, fg_yardATrees],
	[bg_yardABack, bg_yardABackTrees, bg_yardABushes, fg_yardATrees],
	[bg_yardB3, bg_yardB2, bg_yardB1, bg_yardB4],
	[bg_shellA3, bg_shellA2, bg_shellA1],
	[bg_shellB, bg_shellB_front],
	[bg_shellC_back, bg_shellC_cloudsBack, bg_shellC_buildings, bg_shellC_buildings1, bg_shellC_cloudsFront],
]
bgpicksel = 0
bgpickselold = 0
bgpickseltrans = 0
time = -1000

x = 960*0.85
vsp = 0
state = 0
statetimer = 60
image_anglespd = 0
partt = 0

yy = 540+256
image_anglee = 0
image_yscalee = 1

yf = yy
image_anglef = image_anglee
image_yscalef = image_yscalee

black = 1

y = yy

talkstrs = [
	["Hey there, bud!", 2, -4, 1],
	["And hey hey... I know what you might say.", 3, -4, 1],
	["Please... before you draw your art of you cutting my head off, just so you know..", 4, -4, 1],
	["I'm the ironic mascot! Milly The Wolf!! ..... ('ironic' is an excuse)", 5, -4, 1],
	["Welp, that doesn't matter. I'm here to help you set up#your experience for this crappy game!", 6, function()
	{
		vsp = -10
		scr_soundeffect(sfx_setupMillyJump, random_range(1.1, 1.2))
	}, 1],
	["Please adjust your volume! It will play some audio for you#on each bar to test out your settings!", 7, function()
	{
		instance_create(0,0,obj_setupVolume)
	}, 0],
]
if os_type == os_windows
{
	array_push(talkstrs, ["Alrighty, noted..! Next on the list, hmm...", 9, -4, 1])
	array_push(talkstrs, ["Okay.. Since you're running Windows, would you like to check#if you can migrate your files from an older version of M2?", 6, function(){instance_create(0,0,obj_setupTransferAsk)}, 0])
}
array_push(talkstrs, ["Uhh, what's next...", 9, -4, 1])
array_push(talkstrs, ["Oh.. Well there is nothing else! Welp see you later!", 8, -4, 1])
array_push(talkstrs, ["", 6, function()
{
	var _f = file_text_open_write(game_save_id + $"setupdone_v{global.setupversion}.txt")file_text_write_string(_f, ".")file_text_close(_f)
	with obj_player
		targetRoom = rm_menu_mainMenu
	scr_fadeout()
}, 0])


talknext = 0
talklen = 0
talkbuf = 0
talkstr = talkstrs[talknext][0]
talkcon = talkstrs[talknext][3]

image_index = 0