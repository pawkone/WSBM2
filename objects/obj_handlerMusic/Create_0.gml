drawingcaption = false

pitchLrp = 1
musicDetails = ds_map_create();
music = 
{
    regular: "",
    secret: ""
};
musicInst = -4;
secretInst = -4;
isSecretStart = false
isSecret = false;
lock = false;
panicStart = false;
playingSecret = false;
monolith = FMODcreate_event("event:/Music/General/monolith");
escapeInst = FMODcreate_event("event:/Music/General/escape");
pillar = 0;
pauseMusic = false;

stop_music = function(externaltoo = true, _instant = false)
{
	with obj_handlerMusic
	{
	    if (musicInst != -4)
		{
	        fmod_studio_event_instance_stop(musicInst, FMOD_STUDIO_STOP_MODE.ALLOWFADEOUT);
	        fmod_studio_event_instance_release(musicInst);
	    }
	    if (secretInst != -4)
	    {
	        fmod_studio_event_instance_stop(secretInst, FMOD_STUDIO_STOP_MODE.ALLOWFADEOUT);
	        fmod_studio_event_instance_release(secretInst);
	    }
		if externaltoo
			scr_music(-4, !_instant)
	
	    musicInst = -4;
	    secretInst = -4;
	    music = 
	    {
	        regular: "",
	        secret: ""
	    };
	    isSecret = false;
	}
};

add_music = function(arg0, arg1, arg2, arg3 = function()
{
}) constructor
{
    music = arg0;
    secret = arg1;
    func = arg3;
};
ds_map_add(musicDetails, hotel_start, new add_music("event:/Music/W1/hub", -4, -4));
ds_map_add(musicDetails, hotel_1, new add_music("event:/Music/W1/hub", -4, -4));
ds_map_add(musicDetails, tutorial_1, new add_music("event:/Music/W1/tutorial", -4, -4));
ds_map_add(musicDetails, beach_1, new add_music("event:/Music/W1/Berry Beach/shores", "event:/Music/W1/Berry Beach/shoressecret", -4));
ds_map_add(musicDetails, castle_1, new add_music("event:/Music/W2/Castle Pumpkinstein/castle", -4, -4));
ds_map_add(musicDetails, rm_menu_levelSelect, new add_music("event:/Music/Ost/mainmenu", -4, -4));
ds_map_add(musicDetails, rm_menu_mainMenu, new add_music(-4, -4, -4));

captions = {}
captions.file = ""
captions.str = []
captions.timing = []
captions.toggle = 1
captions.vsp = 0
captions.y2 = 0
captions.yy = 0
captions.old = -1
captions.curtime = 0