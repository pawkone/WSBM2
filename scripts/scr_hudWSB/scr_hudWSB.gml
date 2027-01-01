function scr_hudWSB_init()
{
	hud_alpha = 0
	kettle = {};
	kettle.x = 124;
	kettle.y = 54;
	kettle.kx = kettle.x;
	kettle.ky = kettle.y;
	kettle.rankScale = 0;
	kettle.previousRank = 0;
	kettle.cloudIndex = 0;
	kettle.offset = 0;
	kettle.shake = 0;
	tv = {};
	tv.state = scr_player_normal;
	tv.sprite_index = spr_tv_off;
	tv.image_index = 0;
	tv.image_speed = 0.35;
	tv.x = 960 - 132;
	tv.y = 73;
	tv.expressionSprite = spr_tv_idle;
	tv.expressionTimer = 0;
	tv.switchindex = 0;
	tv.offset = 0;
	combometer = {};
	combometer.x = 811;
	combometer.y = 237;
	combometer.arrowx = combometer.x;
	combometer.vsp = 0;
	combometer.state = -1;
	combometer.lights = [];
	combometer.catx = (combometer.x - 116) + 199;
	combometer.caty = combometer.y - 3;
	combometer.catframe = 0
	combometer.catvsp = 0;
	combometer.vasedestroyed = false;
	combometer.vaseoffset = 0;
	combometer.dropped = 0

	repeat (4)
	{
	    array_push(combometer.lights, 
	    {
	        on: true,
	        sprite: spr_comboLights,
	        x: 0,
	        y: 0,
	        index: 0
	    });
	}

	bar = {}
	bar.x = 960 / 2
	bar.y = 540 - 100
	bar.frame = 0
	bar.textfall = []
	
	sprite_idold = -1
}
function scr_hudWSB_step()
{
	var _visible = !instance_exists(obj_uncleflo) && !(instance_exists(obj_titlecardFadeout) && obj_titlecardFadeout.circleSize < 256) && !roomthing
	hud_alpha = lerp(hud_alpha, _visible, 0.05)
	hud_alpha = approach(hud_alpha, _visible, 0.003)

	with (kettle)
	{
		x = 124
	    kx = lerp(kx, x, 0.2) + irandom_range(shake, -shake);
	    ky = lerp(ky, y, 0.05) + irandom_range(shake, -shake);
	    shake = approach(shake, 0, 1);
	    rankScale = approach(rankScale, 1, 0.2);
	    cloudIndex += 0.15;
	}

	if sprite_idold != obj_player.character
	{
		sprite_idold = obj_player.character
		sprites = global.PlayerCharacters[obj_player.character].sprites.tv
	}
	
	var _sprites = sprites
	var _ui = id
	with (tv)
	{
	    if (other.hud_alpha < 0.8)
	    {
	        state = "off";
	        sprite_index = _sprites.off;
	    }
		else
		{
		    image_index += image_speed;
		    switch (state)
		    {
		        case scr_player_normal:
					if _ui.collectyspr >= 0 && _ui.collectytimer >= 0
					{
						if sprite_index != _ui.collectyspr
						{
					        switchindex = 0
					        expressionSprite = _ui.collectyspr
							state = "move"
						}
						else
							_ui.collectytimer--
					}
					else
					{
						if expressionTimer <= 0
						{
							var _cur = -4
							if obj_player.state == scr_player_mach3
							|| obj_player.state == scr_player_climbwall
							|| obj_player.state == scr_player_buzzsaw
							{
					            if (obj_player.movespeed >= 16)
									_cur = _sprites.crazyrun
								else
									_cur = _sprites.mach
							}
							else
							{
								if (obj_handlerMusic.isSecretStart)
							        _cur = _sprites.secret
							    else if (global.combo.amt >= 15)
							        _cur = _sprites.combo
							    else if (global.escapeActive)
							        _cur = _sprites.escape
								else
									_cur = _sprites.idle
							}
					
							if sprite_index != _cur
							{
					            switchindex = 0
					            expressionSprite = _cur
								state = "move"
							}
						}
						else
							expressionTimer--
					}
		            break;
				case "off":
					if sprite_index != _sprites.turnon
					{
						sprite_index = _sprites.turnon
						image_index = 0
					}
		            else if image_index >= sprite_get_number(sprite_index) - 0.35
		            {
						sprite_index = _sprites.idle
		                state = scr_player_normal
		            }
		            break;
		        case "move":
					var _n = sprite_get_number(_sprites.trans) - 0.35
		            switchindex = approach(switchindex, _n, 0.35)
		            if switchindex >= _n
		            {
		                sprite_index = expressionSprite;
						expressionSprite = -4
		                state = scr_player_normal;
						switchindex = 0
		            }
		            break;
		    }
		}
	}

	if (!ds_list_empty(collectVis))
	{
	    for (var i = 0; i < ds_list_size(collectVis); i++)
	    {
	        var q = ds_list_find_value(collectVis, i);
        
	        with (q)
	        {
	            var targetxx = other.kettle.x;
	            var targetyy = other.kettle.y;
	            var point = point_direction(x, y, targetxx, targetyy);
	            hsp = lengthdir_x(24, point);
	            vsp = lengthdir_y(24, point);
	            x += hsp;
	            y += vsp;
            
	            if (point_distance(x, y, targetxx, targetyy) <= 25)
	            {
	                with (other)
	                {
	                    kettle.shake = 5;
	                    q = undefined;
	                    ds_list_delete(collectVis, i);
	                    i--;
	                }
	            }
	        }
	    }
	}
}
function scr_hudWSB_draw()
{
	var _ha = hud_alpha
	if _ha <= 0 exit

	if global.level != -4
	{
		draw_set_font(global.smallfont)
		draw_set_colour(c_white)
		draw_set_halign(fa_left)
		draw_text((960 - 128) + 16, 540 - 32 + lerp(48, 0, _ha), timeString(global.level_timer))
	}
	if !ds_list_empty(collectVis)
	{
	    for (var i = 0; i < ds_list_size(collectVis); i++)
	    {
	        with ds_list_find_value(collectVis, i)
	            draw_sprite_ext(sprite_index, 4, x, y, _ha, _ha, 0, c_white, 1)
	    }
	}

	with (kettle)
	{
		var _offset2 = lerp(-200, 0, _ha)
	    draw_sprite(get_baconera(spr_kettleScore, obj_player.character), 0, kx, ky - offset + _offset2)
	    draw_set_font(global.fnt_kettle)
	    draw_set_halign(fa_center)
	    draw_text(kx + 16, (ky + 12) - offset + _offset2, global.collect)
	    var rankindex = scr_rankGetIndex()
	    if (previousRank != rankindex)
	    {
	        previousRank = rankindex;
	        rankScale = 2;
	    }
	
	    var rankX = x + (sin(current_time * 0.001) * 2), rankY = (y + (cos(current_time * 0.001) * 2)) - offset
		var h = sprite_get_height(spr_hudRanksFill)
		var top = h - (h * scr_rankGetPrec())
	    draw_sprite_ext(spr_hudRanks, rankindex, rankX + 160, rankY + _offset2, rankScale, rankScale, 0, c_white, 1)
	    if h - top > 0
			draw_sprite_part_ext(spr_hudRanksFill, rankindex, 0, top, sprite_get_width(spr_hudRanksFill), h - top, (rankX + 160) - sprite_get_xoffset(spr_hudRanksFill), (rankY - sprite_get_yoffset(spr_hudRanksFill)) + top + _offset2, rankScale, rankScale, c_white, 1)
		
		offset = approach(offset, (obj_player.x < 295 && obj_player.y < 170) ? 300 : 0, 50);
	}

	with (combometer)
	{
		if obj_player.character == chars.milton
		{
			var _offset2 = lerp(-400, -16, _ha)
		    var _perc = global.combo.timer / 60
		    if state == -1
		    {
		        if global.combo.dropped && !instance_exists(obj_comboM_vaseDropped) && !vasedestroyed
		        {
					scr_soundeffect(sfx_comboM_catMeow, random_range(0.95,1.05))
		            vaseoffset = 330;
		            vasedestroyed = true;
		            with instance_create_depth(x - 100, y - 21, other.depth - 1, obj_comboM_vaseDropped)
						palindex = other.dropped
				}
		        x = 811 + wave(-5, 5, 3, 0)
		        y = approach(y, -96, 5)
				dropped = !global.combo.dropped
		        if global.combo.amt > 0
		        {
		            state = 0
		            vsp = 15
		        }
		    }
		    if state == 0
		    {
				dropped = !global.combo.dropped
		        vasedestroyed = false
		        x = 811 + wave(-5, 5, 3, 0)
		        vsp = max(vsp+0.66, 12)
		        y += vsp
		        if y >= 245
		            state = 1
		    }
		    if state == 1
		    {
		        if (_perc <= 0.5 && _perc > 0.2)
		        {
		            x = 811 + wave(-5, 5, 3, 0) + irandom_range(-2, 2);
		            vsp += 0.3;
		            y += vsp;
            
		            if (y > 237)
		            {
		                y = 237;
		                vsp = -2;
		            }
		        }
		        else if (_perc <= 0.2)
		        {
		            x = 811 + wave(-5, 5, 3, 0) + irandom_range(-5, 5);
		            vsp += 0.3;
		            y += vsp;
            
		            if (y > 237)
		            {
		                y = 237;
		                vsp = -4;
		            }
		        }
		        else
		        {
		            x = 811 + wave(-5, 5, 3, 0);
		            y = lerp(y, 237, 0.1);
		        }
        
		        if global.combo.amt == 0
		            state = -1
		    }
			
			catx = lerp(catx, x - 50 + (158 * _perc), 0.1)
			static catsquash = 0
			
			if state != -1
			{
				var _t = power(1 - _perc, 3)
			    catvsp += lerp(0.2, 1, _t)
			    caty += catvsp
				catframe = approach(catframe, 5, lerp(0.04, 0.1, _t) + max(catvsp,0)/16)
			    if caty > y + 8
			    {
					catsquash = 0.2
					catframe = 0
			        catvsp = lerp(-4, -8, _t) * random_range(0.9,1.1)
					caty = y + 8 + catvsp
			        y -= catvsp*1.5
					scr_soundeffect(sfx_comboM_catBump, 0.2 + _t*0.2 + random_range(0.95,1.05))
			    }
			}
			else
			{
				catframe = approach(catframe, 5, 0.2)
				caty = lerp(caty, y, 0.25)
			}
			
			static followy = array_create(4,0)
			static followyspd = array_create(4,0)
			for (var i = 0; i < array_length(followy); i++)
			{
				followyspd[i] = lerp(followyspd[i], (y - followy[i]) * random_range(0.9,1.05), random_range(0.05,0.35))
				followy[i] += followyspd[i]
			}
			
			pal_swap_set(pal_comboM_vase, dropped, false)
		    draw_sprite(spr_comboM_vase, 0, x - 100 + vaseoffset, followy[1] - 21 + _offset2)
			shader_reset()
			
			draw_sprite(spr_comboM_table, 0, x, y + _offset2)
			draw_sprite(spr_comboM_table, 1, x, followy[0] + _offset2)
			
			static fillbar = 0
			fillbar = lerp(fillbar, _perc*100, 1/3)
			draw_rectangle_colour(-1+x-40,-1+followy[2]+72+_offset2,1+x+110,1+followy[2]+72+2+_offset2,0,0,0,0,false)
			draw_healthbar(x-40,followy[2]+72+_offset2,x+110,followy[2]+72+2+_offset2,fillbar,#3C919F,#A0D900,#A0D900,0,true,false)
			
			static catframelrp = 0
			static catanglespd = 0
			static catangle = 0
			catsquash = lerp(catsquash, catvsp/32, 0.1)
			catframelrp = lerp(catframelrp, catframe, 0.3)
			catanglespd = lerp(catanglespd, ((catvsp*-2) - catangle) * 0.9, 0.3)
			catangle += catanglespd
			draw_sprite_ext(spr_comboM_cat, catframelrp, catx, caty + _offset2, 1+catsquash, 1-catsquash, catangle, c_white, 1)
		    draw_set_font(global.comboFontM)
		    draw_set_halign(fa_right)
		    draw_text(x - 28, followy[3] + 40 + _offset2, global.combo.amt)
			
			if vaseoffset > 0
			{
			    vaseoffset = approach(vaseoffset, 0, 4)
				vaseoffset = lerp(vaseoffset, 0, 0.02)
			}
		}
		else
		{
			var _offset2 = lerp(-400, 0, _ha)
		    var _perc = global.combo.timer / 60;
    
		    if (state == -1)
		    {
		        x = (960 - 149) + wave(-5, 5, 3, 0);
		        y = approach(y, -128, 5);
        
		        if (global.combo.amt > 0)
		        {
		            state = 0;
		            vsp = 15;
		        }
		    }
		    else if (state == 0)
		    {
		        x = (960 - 149) + wave(-5, 5, 3, 0);
		        vsp += 0.5;
		        y += vsp;
        
		        if (y > 234)
		            state = 1;
		    }
		    else if (state == 1)
		    {
		        if (_perc <= 0.5 && _perc > 0.2)
		        {
		            x = (960 - 149) + wave(-5, 5, 3, 0) + irandom_range(-2, 2);
		            vsp += 0.3;
		            y += vsp;
            
		            if (y > 224)
		            {
		                y = 224;
		                vsp = -2;
		            }
		        }
		        else if (_perc <= 0.2)
		        {
		            x = (960 - 149) + wave(-5, 5, 3, 0) + irandom_range(-5, 5);
		            vsp += 0.3;
		            y += vsp;
            
		            if (y > 224)
		            {
		                y = 224;
		                vsp = -4;
		            }
		        }
		        else
		        {
		            x = (960 - 149) + wave(-5, 5, 3, 0);
		            y = lerp(y, 224, 0.1);
		        }
        
		        if (global.combo.amt == 0)
		            state = -1;
		    }
    
		    draw_sprite(spr_combo_meter, 1, x, y + _offset2 - other.tv.offset);
    
		    for (var i = 0; i < array_length(lights); i++)
		    {
		        var q = lights[i];
		        if (arrowx < q.x && q.sprite == spr_comboLights)
		        {
		            q.sprite = spr_comboLightsOff;
            
		            if (state != -1)
		                FMODevent_oneshot("event:/Sfx/UI/Combo/flick", x, y);
		        }
		        else if (arrowx >= q.x && q.sprite == spr_comboLightsOff)
		            q.sprite = spr_comboLights;
		        if (q.sprite == spr_comboLights)
		        {
		            q.x = (x - 72) + (45 * i);
		            q.y = (y - 5) + sin((current_time / 215) - (i * 60.5));
		        }
				else if (q.sprite == spr_comboLightsOff)
		        {
		            q.x = (x - 72) + (45 * i) + irandom_range(-1, 1);
		            q.y = (y - 5) + irandom_range(-1, 1);
		        }
        
		        q.index += 0.1;
		        pal_swap_set(spr_comboPalette, global.combo.dropped, false);
		        draw_sprite(q.sprite, q.index, q.x, q.y + _offset2 - other.tv.offset);
		        shader_reset();
		    }
		
		    var _endPos = lights[0].x - 5;
		    arrowx = lerp(arrowx, _endPos + ((lights[3].x + 15 - _endPos) * ((array_length(lights) * _perc) / array_length(lights))), 0.1);
		    draw_sprite(spr_combo_arrow, 0, arrowx, y + _offset2 - 34 - other.tv.offset);
		    draw_sprite(spr_combo_meter, 0, x, y + _offset2 - other.tv.offset);
		    draw_set_font(global.comboFont);
		    draw_set_halign(fa_right);
		    draw_text(x - 4, (y + _offset2 + 32) - other.tv.offset, global.combo.amt);
		}
	}

	var _sprites = sprites, backindex = tvbg_backindex
	with (tv)
	{
		var _offset2 = lerp(-300, 0, _ha)
		if obj_player.character == chars.preoutman
		{
			pal_swap_set(obj_player.spr_palette, obj_player.palIndex, false)
			draw_sprite(_sprites.idle, current_time, x, y - offset + _offset2)
			shader_reset()
    
		}
		else
		{
			var _p = obj_player.character == chars.milton
			var _heh = (sprite_index != _sprites.turnon && sprite_index != _sprites.off)
		    if _heh
		        draw_sprite_ext(_sprites.bg, 0, x, y - offset + _offset2,1,1,0,backindex,1);
			if !_heh
			{
				if _p > 0
					pal_swap_set(spr_tv_palette, _p, false)
			}
			else
				pal_swap_set(obj_player.spr_palette, obj_player.palIndex, false);
		    draw_sprite(sprite_index, image_index, x, y - offset + _offset2);
		    if _p > 0 || _heh
				shader_reset()
		    pattern_draw(sprite_index, image_index, x, y - offset + _offset2, 1, 1, 0, 16777215, 1);
    
		    if state == "move"
		        draw_sprite(_sprites.trans, switchindex, x, y - offset + _offset2);
	
			if _heh
			{
			    if _p > 0
					pal_swap_set(spr_tv_palette, _p, false)
			    draw_sprite(_sprites.empty, 0, x, y - offset + _offset2)
			    if _p > 0
					shader_reset()
			}
		}
	    offset = approach(offset, (obj_player.x > (room_width - 270) && obj_player.y < 320) ? 400 : 0, 100);
	}

	with (bar)
	{
	    if (global.escapeActive)
	    {
			if global.escapeTimer > 0
			{
				frame = 0
				
			    draw_set_font(global.bigfont);
			    draw_set_halign(fa_center);
			
				var putdown = obj_handlerMusic.isSecretStart || global.escapeTimer <= 0
		        y = approach(y, putdown ? (540 + 100) : (obj_handlerMusic.drawingcaption ? (540 - 32) : (540 - 80)), putdown ? 15 : (obj_handlerMusic.drawingcaption ? 3 : 1));
		        var _realy = lerp(540+100, y, _ha)
				var _width = sprite_get_width(spr_timerBar_base), _height = sprite_get_height(spr_timerBar_base);
		        var _fill = _width * (1 - (global.escapeTimer / global.escapeMaxTimer))
		
		        draw_sprite_part(spr_timerBar_base, 1, 0, 0, _fill, _height, x - (_width / 2) - 42, _realy - (_height / 2));
		        draw_sprite_part(spr_timerBar_base, 0, _fill, 0, _width, _height, ((x - (_width / 2)) + _fill) - 42, _realy - (_height / 2));
		        draw_sprite(spr_timerMoon, current_time/(1000/60)*0.35, x + (_width / 2) + 10, _realy);
		        draw_sprite(spr_timerBar_flame, current_time/(1000/60)*0.35, (x - (_width / 2) - 42) + _fill, _realy);
	        
				var _s = wrap(global.escapeTimer / 60, 0, 59); var _t = _s < 10 ? "0" : ""
				draw_text(x, _realy - 24, $"{wrap(global.escapeTimer / 3600, 0, 59)}:{_t}{_s}")
				
				draw_set_halign(0)
			}
			else
			{
				draw_set_halign(0)
				draw_set_font(global.bigfont)
				
				var _xx = x - 42
				if frame == 0
				{
					//init
					textfall = []
					var _str = "0:00"
					var _xs = round(x - string_width(_str)/2), _strl = string_length(_str)
					for (var i = 1; i <= _strl; i++)
					{
						var _strlet = string_char_at(_str, i)
						array_push(textfall, [_strlet, _xs, y - 24, 0, 0])
						_xs += string_width(_strlet)
					}
				}
				draw_sprite(spr_timerBar_baseEnd, frame, _xx, lerp(540+100, y, _ha))
				for (var i = array_length(textfall)-1; i >= 0; i--)
				{
					var _q = textfall[i]
					if _q[1] < -16 || _q[2] > 540+24
					{
						array_delete(textfall, i, 1)
						continue
					}
					if frame >= 17
					{
						if frame < 20
						{
							_q[3] -= random_range(2, 5)/3
							_q[4] -= random_range(0, 2)/2
						}
						_q[1] += _q[3]
						_q[2] += _q[4]
						_q[4] += 0.25
						draw_text(_q[1]+irandom_range(-3,3), _q[2]+irandom_range(-3,3), _q[0])
					}
					else
						draw_text(_q[1]+irandom_range(-frame/9, frame/9), _q[2]+irandom_range(-frame/9, frame/9), _q[0])
				}
				
				if frame < (sprite_get_number(spr_timerBar_baseEnd)-1)
					frame += 0.35
				else
					y = approach(y, (540 + 100), 1)
			}
	    }
	    else
		{
			frame = 0
	        y = 640
		}
	}
}
function scr_hudWSB_clean()
{
	delete tv
	tv = -4
	delete kettle
	kettle = -4
	for (var i = 0; i < array_length(combometer.lights); i++)
	{
		delete combometer.lights[i]
		combometer.lights[i] = -4
	}
	delete combometer
	combometer = -4
	delete bar
	bar = -4
}