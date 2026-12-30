function skatenic_is_tornado()
{
	with obj_player
		return character == chars.skatenic && (sprite_index == sprites.dive || sprite_index == spr_skatenic_diveground)
}

function is_transfo_all(_state = state)
{
	if is_transfo_kill(_state) return 1
	
	return array_contains(
		[
			scr_player_coconut_intro, scr_player_coconut_gun, scr_player_coconut_shoot,
		],
	_state)
}
function is_transfo_kill(_state = state)
{
	return array_contains(
		[
			scr_player_skateboard, scr_player_skateboardAim, scr_player_skateboardhitwall,
			scr_player_skateboardIntro, scr_player_skateboardmove, scr_player_skateboardramp,
			scr_player_skateboardwall,
		],
	_state)
}

function hurt_player(arg0 = -4)
{
    with obj_player
    {
        if is_transfo_all() || i_frame > 0
            exit
		sprite_index = sprites.hurt
        FMODevent_oneshot("event:/Sfx/Player/hurt", x, y);
		plrsnds_play(sfx.voice_hurt, x,y)
		var _tv = struct_get(tv_sprites, "hurt")
		if _tv >= 0
			tv_anim(_tv, 90)
		global.hurtCounter++
        global.collect = max(0, global.collect-100)
        global.combo.timer = clamp(global.combo.timer - 25, 0, 60)
        if instance_exists(arg0) && sign(x - arg0.x) == xscale
		{
			sprite_index = sprites.hurtBehind
			xscale *= -1
		}
		i_frame = 100
		flash = true
		hsp = 8 * xscale
		vsp = -12
        state = scr_player_hurt
		var _sn1 = sprite_get_number(spr_baddie_gibs)-1, _sn2 = sprite_get_number(spr_slapstar)-1
        repeat 8
        {
            create_particleDebri(spr_baddie_gibs, irandom(_sn1), x, y, 1, -5)
            create_particleDebri(spr_slapstar, irandom(_sn2), x, y, 1, -5)
        }
        create_particleStatic(spr_hurteffect, x, y, 1)
    }
}

function doBump(arg0, arg1 = 4)
{
	var i = 0
	for (; i < arg0; i++)
	{
		if !scr_solid(x + (xscale * arg1), y - i)
			break
	}
	i++
	if i >= 0 && !scr_solid(x + xscale, y - i)
	{
		y -= i
		x += xscale
		return false
	}
	return true
}

function scr_rankGetIsP()
{
	return global.treasure && scr_rankGetIndex(true) >= 4 && !global.combo.dropped && global.secretCount >= 3 && global.escapeLap >= 2
}
function scr_rankGetIndex(_prankno = false)
{
	if global.collect >= global.Srank
	    return (_prankno ? 0 : scr_rankGetIsP()) + 4
	else if global.collect >= global.Arank
	    return 3
	else if global.collect >= global.Brank
	    return 2
	else if global.collect >= global.Crank
	    return 1
	return 0
}
function scr_rankGetPrec()
{
	var rankindex = scr_rankGetIndex()
	if rankindex >= 1 && rankindex <= 3
	{
		var _str = ["C", "B", "A", "S"]
		var _g = variable_global_get($"{_str[rankindex-1]}rank")
	    return (global.collect - _g) / (variable_global_get($"{_str[rankindex]}rank") - _g)
	}
	if rankindex == 0
		return global.collect / global.Crank
    return rankindex == 5
}

function generalReset()
{
	instance_destroy(obj_goodmourning)
	instance_destroy(obj_lap2visual)
	instance_destroy(obj_comboTitle)
	instance_destroy(obj_hipnatuese)
	instance_destroy(obj_hipnatueseDead)
	instance_destroy(obj_whiteflash)
	
	if !variable_global_exists("saveroom") global.saveroom = ds_list_create()
	else ds_list_clear(global.saveroom)
	if !variable_global_exists("escaperoom") global.escaperoom = ds_list_create()
	else ds_list_clear(global.escaperoom)
	if !variable_global_exists("followers") global.followers = ds_list_create()
	else ds_list_clear(global.followers)
	
	with obj_handlerAudio
		fmod_studio_system_set_parameter_by_name("musicfade", 0, false)
	global.magician = false
	global.collect = 0
	global.secretCount = 0
	global.treasure = false
	global.resetRoom = -4
	global.level_timer = 0
	global.level = -4
	global.key = false
	global.hurtCounter = 0
	with (obj_player)
	{
		door = "A"
		visible = true
		hallway = false
		super = false
		xscaleMulti = 1
		yscaleMulti = 1
		hitstun.is = false
		supertaunt = 0
		canSupertaunt = false
	}
	with obj_handlerGameUI
	{
		if variable_instance_exists(id, "tv") && is_struct(tv)
			tv.sprite_index = spr_tv_off
		if variable_instance_exists(id, "combometer") && is_struct(combometer)
		{
			combometer.y = -128
			combometer.state = -1
		}
	}
	with obj_handlerCamera
		cameraShakeArray = []
	
	global.escapeActive = false
	global.escapeTimer = 7200
	global.escapeMaxTimer = global.escapeTimer
	global.escapeLap = 0

	global.combo = 
	{
		dropped: false,
		amt: 0,
		timer: 60,
		previouscombo: 0,
		savecombo: 0,
		highest: 0
	};
	global.toppins = [0,0,0,0,0]
	if !variable_global_exists("lap3checkpoint")
	{
		global.lap3checkpoint =
		{
			saveroom: ds_list_create(),
			escaperoom: ds_list_create(),
		}
	}
	global.lap3checkpoint.collect = 0
	global.lap3checkpoint.combo_amt = 0
	global.lap3checkpoint.combo_dropped = 0
	global.lap3checkpoint.secret = 0
	global.lap3checkpoint.roomsaved = -4
	global.lap3checkpoint.doorsaved = "fA"
	global.lap3checkpoint.toppins = global.toppins
}

function doGrab()
{
    var move = pky_right + pky_left;
    
    if (slapBuffer > 0)
    {
		slapBuffer = false
        if (character != chars.milton)
        {
            if pky_up
            {
                FMODevent_oneshot("event:/Sfx/Player/uppercut", x, y);
                
                if (coyote_time)
                    vsp = -17;
                else
                    vsp = -12;
                sprite_index = sprites.uppercut;
                image_index = 0;
				state = scr_player_uppercut;
                create_particleStatic(spr_jumpeffect, x, y, 1, 1);
                squashX = 1.5;
                squashY = 0.6;
            }
			else
			{
                state = scr_player_grab;
                sprite_index = sprites.grab;
                image_index = 0;
                create_particleStatic(spr_grabcloud, x, y, xscale, 1);
                if (movespeed < 8)
                    movespeed = 8;
            }
        }
        else
        {
            if pky_up
			{
	            if (move != 0)
	                xscale = move;
				vsp = -12
				movespeed = hsp/2
				state = scr_player_hammerwirl;
				sprite_index = spr_milton_hammerwirl;
				image_index = 0;
				FMODevent_oneshot("event:/Sfx/Player/uppercut", x, y);
				plrsnds_play(sfx.jump, x, y);
            }
            else
	        {
	            if (move != 0)
	                xscale = move;
                if (movespeed < 10)
                    movespeed = 10;
	            state = scr_player_hammerattack;
	            image_index = 0;
	            sprite_index = spr_milton_hammerspinprep;
			}
        }
    }
}

function slope_momentum(arg0 = 0.1, arg1 = 0)
{
	var _obj = instance_place(x, y + 1, obj_slope)
	if _obj && scr_slope(x, y + 1)
		movespeed += (sign(_obj.image_xscale) != xscale) ? (movespeed < 20) * arg0 : -arg1
}

function doTaunt(_force = false, _supertauntenabled = true)
{
    if (_force || pky_taunt2)
    {
        tauntVars = 
        {
            sprite_index: sprite_index,
            image_index: image_index,
            state: state,
            vsp: vsp,
            hsp: hsp,
            movespeed: movespeed,
            image_speed: image_speed
        };
        tauntTimer = 15;
        var _isSupertaunt = _supertauntenabled && canSupertaunt && pky_up;
        
        if (!_isSupertaunt)
        {
            state = scr_player_taunt;
            image_speed = 0;
            sprite_index = sprites.taunt;
            image_index = irandom_range(0, image_number);
            instance_create(x, y, obj_taunteffect);
            instance_create(x, y, obj_parryhitbox);
			if global.modded_phototaunt && sfx.taunt == "event:/Sfx/Player/taunt"
				plrsnds_play(sfx_tauntold, x, y)
		    else
				plrsnds_play(sfx.taunt, x, y);
        }
        else
        {
            state = scr_player_taunt;
            image_speed = 0.35;
            sprite_index = choose(spr_player_supertaunt1, spr_player_supertaunt2, spr_player_supertaunt3);
            image_index = 0;
            FMODevent_oneshot("event:/Sfx/Player/supertaunt", x, y);
            supertaunt = 0;
            canSupertaunt = false;
            instance_create(x, y, obj_taunteffect);
            
            with (obj_baddie)
            {
                if (in_camera())
                {
                    supertauntKill = true;
                    instance_destroy();
                }
            }
        }
        
        if global.combo.timer > 0 && global.level != "tutorial"
        {
            with instance_place(x, y, obj_exitgate)
            {
				if tauntCount < 10 && openn
				{
	                tauntCount++
	                create_collect(spr_taunteffect, other.x, other.y)
	                global.collect += 25
	                create_smalltext(25, other.x, other.y)
				}
            }
        }
    }
}

function get_baconera(arg0, arg1, notexists_returnnone = false)
{
	var _result = arg0
	if arg1 > 0
	{
		var _asset = is_string(arg0) ? arg0 : sprite_get_name(arg0)
		var _spr = string_starts_with(_asset, "spr_player") ? asset_get_index(string_replace(_asset, "spr_player", "spr_" + global.PlayerCharacters[arg1].ps)) : asset_get_index(string_concat(_asset, global.PlayerCharacters[arg1].ms))
		_result = sprite_exists(_spr) ? _spr : (notexists_returnnone ? -4 : arg0)
	}
	return is_string(_result) ? -4 : _result
}

function playerUtil_realSpr()
{
	with obj_player
	{
		var sprReal = sprite_index, imgReal = image_index
		if character == chars.preoutman
		{
			if string_starts_with(sprite_get_name(sprite_index), "spr_preoutman_")
				sprReal = sprite_index
			else
			{
				sprReal = round(hsp) != 0 ? (abs(hsp) > 16 ? spr_preoutman_crazyrun : spr_preoutman_move) : spr_preoutman_idle
				
				static frmPOM = 0 //i love static variables. mawh mwah, meow, im a kitty cat, pet me. please, im begging you /j
				frmPOM += image_speed
				if frmPOM > sprite_get_number(sprReal)-1
					frmPOM = 0
				
				imgReal = frmPOM
			}
		}
		return [sprReal, imgReal]
	}
}

function playerUtil_spr(_e)
{
    var st = 
    {
        player: {},
        tv: {}
    }
	st.player.patcolours = get_baconera(spr_playerPatCol, _e)
	st.player.palettepreview = get_baconera(spr_dressermenu_palgrid, _e)
	st.player.palette = get_baconera(spr_playerPal, _e)
	st.player.pattern = get_baconera(spr_playerPat, _e)
	if _e == chars.bacon_redem
	{
		st.player.pattern = [
			-4,
			-4,
			-4,
			-4,
			-4,
			-4,
			-4,
			-4,
			-4,
			-4,
			-4,
			-4,
			spr_player2PatBacon,
			spr_player2PatGutted,
			-4,
		]
	}
	if _e == chars.bacon_twist
	{
		st.player.pattern = [
			spr_player3Pat,
			spr_player3Pat,
			spr_player3Pat,
			spr_player3PatStarry,
			spr_player3Pat,
			spr_player3Pat,
			spr_player3PatThristy,
			spr_player3PatUniversial,
			spr_player3Pat,
		]
	}
	st.player.clothes = get_baconera(spr_playerClothes, _e)
	
	for (var i = 0; sprite_exists(i); i++)
	{
		var _s = sprite_get_name(i)
		if string_starts_with(_s, "spr_player_")
		{
			_s = string_delete(_s, 0, 11)
			struct_set(st.player, _s, get_baconera(i, _e))
		}
	}
	
	// optional animations
	st.player.idleEscape = get_baconera("spr_player_idleEscape", _e, 1)
	st.player.moveEscape = get_baconera("spr_player_moveEscape", _e, 1)
	st.player.idleanim1 = get_baconera(spr_player_idleanim1, _e, 1)
	st.player.idleanim2 = get_baconera(spr_player_idleanim2, _e, 1)
	st.player.idleanim3 = get_baconera(spr_player_idleanim3, _e, 1)
	st.player.idleanim4 = get_baconera(spr_player_idleanim4, _e, 1)
	st.player.idleanim5 = get_baconera(spr_player_idleanim5, _e, 1)
	st.player.finisher1 = get_baconera(spr_player_finisher1, _e)
	st.player.finisher2 = get_baconera(spr_player_finisher2, _e, 1)
	st.player.finisher3 = get_baconera("spr_player_finisher3", _e, 1)
	
	//misc
	st.player.collect1 = get_baconera(spr_collect1, _e)
	st.player.collect2 = get_baconera(spr_collect2, _e)
	st.player.collect3 = get_baconera(spr_collect3, _e)
	st.player.collect4 = get_baconera(spr_collect4, _e)
	st.player.collect5 = get_baconera(spr_collect5, _e)
	
	
	// tv
	st.tv.bg = get_baconera(spr_tv_bg, _e);
    st.tv.off = get_baconera(spr_tv_off, _e);
	st.tv.empty = get_baconera(spr_tv_empty, _e);
	st.tv.turnon = get_baconera(spr_tv_turnon, _e);
	st.tv.trans = get_baconera(spr_tv_trans, _e);
    st.tv.idle = get_baconera(spr_tv_idle, _e);
    st.tv.mach = get_baconera(spr_tv_mach, _e);
	st.tv.combo = get_baconera(spr_tv_combo, _e);
	st.tv.happy = get_baconera(spr_tv_happy, _e);
	st.tv.hurt = get_baconera("spr_tv_hurt", _e, 1);
    st.tv.crazyrun = get_baconera(spr_tv_crazyrun, _e);
	st.tv.escape = get_baconera(spr_tv_escape, _e);
	st.tv.secret = get_baconera(spr_tv_secret, _e);
	
    return st;
}