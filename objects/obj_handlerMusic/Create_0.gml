drawingcaption = false

pitchLrp = 1
music = 
{
    regular: "",
    secret: ""
};
isSecretStart = false
panicStart = false;
monolith = FMODcreate_event("event:/Music/General/monolith");
escapeInst = FMODcreate_event("event:/Music/General/escape");
pillar = 0;
pauseMusic = false;

stop_music = function(externaltoo = true, _instant = false)
{
	with obj_handlerMusic
	{
		if externaltoo
			scr_music(-4, !_instant)
		
	    music = 
	    {
	        regular: "",
	        secret: ""
	    };
	}
};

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